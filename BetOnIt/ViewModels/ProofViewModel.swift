import Foundation
import AVFoundation
import CoreLocation

@MainActor
final class ProofViewModel: ObservableObject {
    @Published var cameraPermissionGranted = false
    @Published var capturedImageData: Data?
    @Published var capturedVideoURL: URL?
    @Published var caption = ""
    @Published var isUploading = false
    @Published var errorMessage: String?
    @Published var currentLatitude: Double?
    @Published var currentLongitude: Double?
    @Published var currentLocationString: String?

    private let storageService = StorageService()
    private let betService = BetService()
    private let locationManager = LocationHelper()

    func requestCameraPermission() async {
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        switch status {
        case .authorized:
            cameraPermissionGranted = true
        case .notDetermined:
            cameraPermissionGranted = await AVCaptureDevice.requestAccess(for: .video)
        default:
            cameraPermissionGranted = false
        }
    }

    func startLocationUpdates() {
        locationManager.onLocationUpdate = { @Sendable [weak self] location, placeName in
            Task { @MainActor [weak self] in
                self?.currentLatitude = location.coordinate.latitude
                self?.currentLongitude = location.coordinate.longitude
                self?.currentLocationString = placeName
            }
        }
        locationManager.requestLocation()
    }

    func uploadProof(betId: UUID, submitterId: UUID, isVideo: Bool) async -> Proof? {
        guard let data = isVideo ? try? Data(contentsOf: capturedVideoURL!) : capturedImageData else {
            errorMessage = "No media captured"
            return nil
        }

        isUploading = true
        errorMessage = nil
        let proofId = UUID()

        do {
            let url = try await storageService.uploadProofMedia(
                betId: betId,
                proofId: proofId,
                data: data,
                isVideo: isVideo
            )

            let proof = Proof(
                id: proofId,
                betId: betId,
                submitterId: submitterId,
                mediaUrl: url,
                mediaType: isVideo ? .video : .photo,
                caption: caption.isEmpty ? nil : caption,
                latitude: currentLatitude,
                longitude: currentLongitude,
                submittedAt: .now
            )

            try await betService.createProof(proof)
            try await betService.submitProof(betId: betId)

            isUploading = false
            return proof
        } catch {
            errorMessage = error.localizedDescription
            isUploading = false
            return nil
        }
    }

    func reset() {
        capturedImageData = nil
        capturedVideoURL = nil
        caption = ""
    }
}

// MARK: - Location Helper

final class LocationHelper: NSObject, CLLocationManagerDelegate, @unchecked Sendable {
    private let manager = CLLocationManager()
    var onLocationUpdate: (@Sendable (CLLocation, String?) -> Void)?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }

    func requestLocation() {
        let status = manager.authorizationStatus
        if status == .notDetermined {
            manager.requestWhenInUseAuthorization()
        } else if status == .authorizedWhenInUse || status == .authorizedAlways {
            manager.requestLocation()
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        let geocoder = CLGeocoder()
        geocoder.reverseGeocodeLocation(location) { [weak self] placemarks, _ in
            let name = placemarks?.first?.locality ?? placemarks?.first?.name
            self?.onLocationUpdate?(location, name)
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        // Location not critical — silently fail
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        if manager.authorizationStatus == .authorizedWhenInUse || manager.authorizationStatus == .authorizedAlways {
            manager.requestLocation()
        }
    }
}
