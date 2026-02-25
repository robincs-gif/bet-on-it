import SwiftUI

struct ProofReviewView: View {
    let betId: UUID

    @EnvironmentObject var proofVM: ProofViewModel
    @EnvironmentObject var authVM: AuthViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color(Constants.Colors.backgroundPrimary)
                    .ignoresSafeArea()

                VStack(spacing: 16) {
                    // Bet info bar
                    VStack(spacing: 4) {
                        Text("PROOF SUBMISSION")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)
                            .tracking(1.5)
                    }

                    // Photo preview
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(Constants.Colors.backgroundSecondary))
                            .aspectRatio(3/4, contentMode: .fit)
                            .overlay(
                                Image(systemName: "photo.fill")
                                    .font(.system(size: 48))
                                    .foregroundStyle(.secondary)
                            )

                        // Timestamp overlay
                        VStack {
                            Spacer()
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("TODAY - \(Date.now.formatted(date: .omitted, time: .shortened).uppercased())")
                                        .font(.caption2.bold())
                                    if let location = proofVM.currentLocationString {
                                        HStack(spacing: 4) {
                                            Image(systemName: "location.fill")
                                                .font(.system(size: 8))
                                            Text(location.uppercased())
                                                .font(.caption2)
                                        }
                                    }
                                }
                                .foregroundStyle(.white)
                                .padding(8)
                                .background(.black.opacity(0.6))
                                .cornerRadius(6)
                                Spacer()
                            }
                            .padding(12)
                        }
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    // Caption
                    TextField("Add a caption...", text: $proofVM.caption)
                        .textFieldStyle(.plain)
                        .padding()
                        .background(Color(Constants.Colors.backgroundSecondary))
                        .cornerRadius(12)
                        .foregroundStyle(Color(Constants.Colors.textPrimary))

                    Spacer()

                    // Action buttons
                    HStack(spacing: 16) {
                        Button {
                            proofVM.reset()
                            dismiss()
                        } label: {
                            Text("Retake")
                                .font(.headline)
                                .foregroundStyle(Color(Constants.Colors.textPrimary))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(Constants.Colors.backgroundSecondary))
                                .cornerRadius(14)
                        }

                        Button {
                            Task {
                                let userId = authVM.currentUserId ?? UUID()
                                if let _ = await proofVM.uploadProof(betId: betId, submitterId: userId, isVideo: false) {
                                    dismiss()
                                }
                            }
                        } label: {
                            HStack {
                                Image(systemName: "paperplane.fill")
                                Text("Submit")
                                    .font(.headline)
                            }
                            .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(Constants.Colors.green))
                            .cornerRadius(14)
                        }
                        .disabled(proofVM.isUploading)
                    }
                }
                .padding()
            }
            .navigationTitle("Review Proof")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
