import Foundation
import Supabase

@MainActor
final class ProfileViewModel: ObservableObject {
    @Published var profile: Profile?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let client = SupabaseService.shared.client
    private let storageService = StorageService()

    func fetchProfile(userId: UUID) async {
        isLoading = true
        errorMessage = nil
        do {
            let profiles: [Profile] = try await client.from("profiles")
                .select()
                .eq("id", value: userId)
                .limit(1)
                .execute()
                .value
            profile = profiles.first
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func updateDisplayName(_ name: String, userId: UUID) async {
        do {
            try await client.from("profiles")
                .update(["display_name": name])
                .eq("id", value: userId)
                .execute()
            profile?.displayName = name
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func uploadAvatar(data: Data, userId: UUID) async {
        do {
            let url = try await storageService.uploadAvatar(userId: userId, data: data)
            try await client.from("profiles")
                .update(["avatar_url": url])
                .eq("id", value: userId)
                .execute()
            profile?.avatarUrl = url
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
