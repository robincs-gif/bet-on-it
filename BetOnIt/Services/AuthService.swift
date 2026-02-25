import Foundation
import Supabase

final class AuthService: Sendable {
    private let client = SupabaseService.shared.client

    // MARK: - Phone OTP

    func sendOTP(phone: String) async throws {
        try await client.auth.signInWithOTP(phone: phone)
    }

    func verifyOTP(phone: String, token: String) async throws {
        try await client.auth.verifyOTP(phone: phone, token: token, type: .sms)
    }

    // MARK: - Apple Sign In

    func signInWithApple(idToken: String, nonce: String) async throws {
        try await client.auth.signInWithIdToken(
            credentials: .init(provider: .apple, idToken: idToken, nonce: nonce)
        )
    }

    // MARK: - Session

    func currentSession() async throws -> Session {
        try await client.auth.session
    }

    func signOut() async throws {
        try await client.auth.signOut()
    }
}
