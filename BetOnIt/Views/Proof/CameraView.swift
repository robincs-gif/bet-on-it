import SwiftUI
import AVFoundation
import CoreLocation

struct CameraView: View {
    let betId: UUID

    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var proofVM = ProofViewModel()
    @Environment(\.dismiss) private var dismiss
    @State private var showReview = false
    @State private var isVideoMode = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                if proofVM.cameraPermissionGranted {
                    // Camera preview
                    CameraPreviewRepresentable()
                        .ignoresSafeArea()

                    // Timestamp overlay
                    VStack {
                        HStack {
                            Spacer()
                            VStack(alignment: .trailing, spacing: 2) {
                                Text(Date.now.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption.bold())
                                if let location = proofVM.currentLocationString {
                                    HStack(spacing: 4) {
                                        Image(systemName: "location.fill")
                                            .font(.system(size: 8))
                                        Text(location)
                                            .font(.caption2)
                                    }
                                }
                            }
                            .foregroundStyle(.white)
                            .padding(8)
                            .background(.black.opacity(0.5))
                            .cornerRadius(8)
                            .padding(.trailing, 16)
                            .padding(.top, 60)
                        }
                        Spacer()
                    }

                    // Controls
                    VStack {
                        Spacer()

                        // Mode toggle
                        HStack(spacing: 24) {
                            Button {
                                isVideoMode = false
                            } label: {
                                Text("PHOTO")
                                    .font(.caption.bold())
                                    .foregroundStyle(isVideoMode ? .gray : .white)
                            }
                            Button {
                                isVideoMode = true
                            } label: {
                                Text("VIDEO")
                                    .font(.caption.bold())
                                    .foregroundStyle(isVideoMode ? .white : .gray)
                            }
                        }
                        .padding(.bottom, 16)

                        HStack {
                            // Flip camera
                            Button { } label: {
                                Image(systemName: "camera.rotate")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .frame(width: 50, height: 50)
                            }

                            Spacer()

                            // Capture button
                            Button {
                                proofVM.capturedImageData = Data()
                                showReview = true
                            } label: {
                                ZStack {
                                    Circle()
                                        .stroke(Color.white, lineWidth: 4)
                                        .frame(width: 72, height: 72)
                                    Circle()
                                        .fill(isVideoMode ? Color(Constants.Colors.red) : Color.white)
                                        .frame(width: 60, height: 60)
                                }
                            }

                            Spacer()

                            // Placeholder for symmetry
                            Color.clear.frame(width: 50, height: 50)
                        }
                        .padding(.horizontal, 40)
                        .padding(.bottom, 40)
                    }
                } else {
                    VStack(spacing: 16) {
                        Image(systemName: "camera.fill")
                            .font(.system(size: 48))
                            .foregroundStyle(.secondary)
                        Text("Camera access is required to submit proof.")
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                        Button("Open Settings") {
                            if let url = URL(string: UIApplication.openSettingsURLString) {
                                UIApplication.shared.open(url)
                            }
                        }
                        .foregroundStyle(Color(Constants.Colors.gold))
                    }
                    .padding()
                }
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundStyle(.white)
                    }
                }
            }
            .fullScreenCover(isPresented: $showReview) {
                ProofReviewView(betId: betId)
                    .environmentObject(proofVM)
                    .environmentObject(authVM)
            }
            .task {
                await proofVM.requestCameraPermission()
                proofVM.startLocationUpdates()
            }
        }
    }
}

// MARK: - AVFoundation Camera Preview

struct CameraPreviewRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> CameraPreviewController {
        CameraPreviewController()
    }

    func updateUIViewController(_ uiViewController: CameraPreviewController, context: Context) {}
}

class CameraPreviewController: UIViewController {
    private let captureSession = AVCaptureSession()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black

        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
              let input = try? AVCaptureDeviceInput(device: device) else { return }

        if captureSession.canAddInput(input) {
            captureSession.addInput(input)
        }

        let previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
        previewLayer.videoGravity = .resizeAspectFill
        previewLayer.frame = view.bounds
        view.layer.addSublayer(previewLayer)

        DispatchQueue.global(qos: .userInitiated).async { [captureSession] in
            captureSession.startRunning()
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if let layer = view.layer.sublayers?.first(where: { $0 is AVCaptureVideoPreviewLayer }) {
            layer.frame = view.bounds
        }
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        DispatchQueue.global(qos: .userInitiated).async { [captureSession] in
            captureSession.stopRunning()
        }
    }
}
