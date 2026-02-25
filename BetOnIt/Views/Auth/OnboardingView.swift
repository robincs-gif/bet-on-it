import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @State private var username = ""
    @State private var displayName = ""
    @State private var errorMessage: String?

    private let client = SupabaseService.shared.client

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Text("Set up your profile")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color(Constants.Colors.textPrimary))

                Text("Pick a username your friends will recognize.")
                    .foregroundStyle(.secondary)

                VStack(spacing: 16) {
                    TextField("Display name", text: $displayName)
                        .textFieldStyle(.plain)
                        .padding()
                        .background(Color(Constants.Colors.backgroundSecondary))
                        .cornerRadius(12)
                        .foregroundStyle(Color(Constants.Colors.textPrimary))

                    TextField("Username", text: $username)
                        .textFieldStyle(.plain)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color(Constants.Colors.backgroundSecondary))
                        .cornerRadius(12)
                        .foregroundStyle(Color(Constants.Colors.textPrimary))
                }
                .padding(.horizontal)

                if let errorMessage {
                    Text(errorMessage)
                        .font(.caption)
                        .foregroundStyle(Color(Constants.Colors.red))
                        .padding(.horizontal)
                }

                Spacer()

                Button {
                    Task { await createProfile() }
                } label: {
                    Text("Let\u{2019}s Go")
                        .font(.headline)
                        .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            (username.isEmpty || displayName.isEmpty)
                                ? Color.gray
                                : Color(Constants.Colors.gold)
                        )
                        .cornerRadius(14)
                }
                .disabled(username.isEmpty || displayName.isEmpty)
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
    }

    private func createProfile() async {
        guard let userId = authVM.currentUserId else { return }
        errorMessage = nil
        do {
            try await client.from("profiles")
                .insert([
                    "id": userId.uuidString,
                    "username": username.lowercased(),
                    "display_name": displayName
                ])
                .execute()
            authVM.completeOnboarding()
        } catch {
            errorMessage = "Username may already be taken. Try another."
        }
    }
}
