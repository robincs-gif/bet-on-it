import Foundation
import Supabase

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var needsOnboarding = false
    @Published var currentUserId: UUID?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let authService = AuthService()
    private let client = SupabaseService.shared.client

    func checkSession() async {
        do {
            let session = try await authService.currentSession()
            currentUserId = session.user.id
            isAuthenticated = true

            // Check if profile exists
            let profiles: [Profile] = try await client.from("profiles")
                .select()
                .eq("id", value: session.user.id)
                .limit(1)
                .execute()
                .value
            needsOnboarding = profiles.isEmpty
        } catch {
            isAuthenticated = false
        }
    }

    func sendOTP(phone: String) async {
        isLoading = true
        errorMessage = nil
        do {
            try await authService.sendOTP(phone: phone)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func verifyOTP(phone: String, code: String) async {
        isLoading = true
        errorMessage = nil
        do {
            try await authService.verifyOTP(phone: phone, token: code)
            await checkSession()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func signInWithApple(idToken: String, nonce: String) async {
        isLoading = true
        errorMessage = nil
        do {
            try await authService.signInWithApple(idToken: idToken, nonce: nonce)
            await checkSession()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func completeOnboarding() {
        needsOnboarding = false
    }

    func signOut() async {
        do {
            try await authService.signOut()
            isAuthenticated = false
            currentUserId = nil
            needsOnboarding = false
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
