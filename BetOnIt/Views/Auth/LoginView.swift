import SwiftUI
import AuthenticationServices
import CryptoKit

struct LoginView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @State private var phoneNumber = ""
    @State private var otpCode = ""
    @State private var showOTPField = false
    @State private var currentNonce = ""

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                // Logo area
                Text("BET ON IT")
                    .font(.system(size: 40, weight: .black))
                    .foregroundStyle(Color(Constants.Colors.gold))

                Text("\u{201C}I bet you $100 I\u{2019}m going to start this week.\u{201D}")
                    .font(.body.italic())
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)

                Spacer()

                // Phone login
                VStack(spacing: 16) {
                    TextField("Phone number", text: $phoneNumber)
                        .textFieldStyle(.plain)
                        .keyboardType(.phonePad)
                        .padding()
                        .background(Color(Constants.Colors.backgroundSecondary))
                        .cornerRadius(12)
                        .foregroundStyle(Color(Constants.Colors.textPrimary))

                    if showOTPField {
                        TextField("Enter code", text: $otpCode)
                            .textFieldStyle(.plain)
                            .keyboardType(.numberPad)
                            .padding()
                            .background(Color(Constants.Colors.backgroundSecondary))
                            .cornerRadius(12)
                            .foregroundStyle(Color(Constants.Colors.textPrimary))

                        Button {
                            Task { await authVM.verifyOTP(phone: phoneNumber, code: otpCode) }
                        } label: {
                            Text("Verify")
                                .font(.headline)
                                .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(Constants.Colors.gold))
                                .cornerRadius(14)
                        }
                        .disabled(authVM.isLoading)
                    } else {
                        Button {
                            Task {
                                await authVM.sendOTP(phone: phoneNumber)
                                showOTPField = true
                            }
                        } label: {
                            Text("Send Code")
                                .font(.headline)
                                .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(phoneNumber.isEmpty ? Color.gray : Color(Constants.Colors.gold))
                                .cornerRadius(14)
                        }
                        .disabled(phoneNumber.isEmpty || authVM.isLoading)
                    }
                }
                .padding(.horizontal)

                // Divider
                HStack {
                    Rectangle().frame(height: 1).foregroundStyle(.gray.opacity(0.3))
                    Text("or").foregroundStyle(.secondary).font(.caption)
                    Rectangle().frame(height: 1).foregroundStyle(.gray.opacity(0.3))
                }
                .padding(.horizontal)

                // Apple Sign In
                SignInWithAppleButton(.signIn) { request in
                    let nonce = randomNonceString()
                    currentNonce = nonce
                    request.requestedScopes = [.fullName, .email]
                    request.nonce = sha256(nonce)
                } onCompletion: { result in
                    switch result {
                    case .success(let auth):
                        guard let credential = auth.credential as? ASAuthorizationAppleIDCredential,
                              let tokenData = credential.identityToken,
                              let idToken = String(data: tokenData, encoding: .utf8) else {
                            return
                        }
                        Task {
                            await authVM.signInWithApple(idToken: idToken, nonce: currentNonce)
                        }
                    case .failure(let error):
                        authVM.errorMessage = error.localizedDescription
                    }
                }
                .signInWithAppleButtonStyle(.white)
                .frame(height: 50)
                .cornerRadius(14)
                .padding(.horizontal)

                if let error = authVM.errorMessage {
                    Text(error)
                        .font(.caption)
                        .foregroundStyle(Color(Constants.Colors.red))
                        .padding(.horizontal)
                }

                Spacer()

                // Terms of Service
                Text("By continuing, you agree to our Terms of Service. You must be 18+ to bet real money. High stakes, high rewards.")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                    .padding(.bottom, 16)
            }
        }
    }

    // MARK: - Apple Sign In Helpers

    private func randomNonceString(length: Int = 32) -> String {
        let charset: [Character] = Array("0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._")
        var result = ""
        var remainingLength = length
        while remainingLength > 0 {
            let randoms: [UInt8] = (0..<16).map { _ in
                var random: UInt8 = 0
                let errorCode = SecRandomCopyBytes(kSecRandomDefault, 1, &random)
                if errorCode != errSecSuccess { fatalError("Unable to generate nonce.") }
                return random
            }
            randoms.forEach { random in
                if remainingLength == 0 { return }
                if random < charset.count {
                    result.append(charset[Int(random)])
                    remainingLength -= 1
                }
            }
        }
        return result
    }

    private func sha256(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashedData = SHA256.hash(data: inputData)
        return hashedData.compactMap { String(format: "%02x", $0) }.joined()
    }
}
