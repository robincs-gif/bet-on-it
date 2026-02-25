import Foundation
import Supabase

@MainActor
final class FriendsViewModel: ObservableObject {
    @Published var friends: [Profile] = []
    @Published var pendingRequests: [Friendship] = []
    @Published var searchResults: [Profile] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let client = SupabaseService.shared.client

    func fetchFriends(userId: UUID) async {
        isLoading = true
        errorMessage = nil
        do {
            let friendships: [Friendship] = try await client.from("friendships")
                .select()
                .or("requester_id.eq.\(userId),recipient_id.eq.\(userId)")
                .eq("status", value: "accepted")
                .execute()
                .value

            let friendIds = friendships.map { f in
                f.requesterId == userId ? f.recipientId : f.requesterId
            }

            if !friendIds.isEmpty {
                friends = try await client.from("profiles")
                    .select()
                    .in("id", values: friendIds.map(\.uuidString))
                    .execute()
                    .value
            } else {
                friends = []
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func fetchPendingRequests(userId: UUID) async {
        do {
            pendingRequests = try await client.from("friendships")
                .select()
                .eq("recipient_id", value: userId)
                .eq("status", value: "pending")
                .execute()
                .value
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func acceptFriendRequest(_ friendshipId: UUID, userId: UUID) async {
        do {
            try await client.from("friendships")
                .update(["status": "accepted"])
                .eq("id", value: friendshipId)
                .execute()

            // Refresh data
            await fetchPendingRequests(userId: userId)
            await fetchFriends(userId: userId)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func sendFriendRequest(from userId: UUID, to recipientId: UUID) async {
        do {
            try await client.from("friendships")
                .insert([
                    "requester_id": userId.uuidString,
                    "recipient_id": recipientId.uuidString,
                    "status": "pending"
                ])
                .execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func searchUsers(query: String) async {
        guard !query.isEmpty else {
            searchResults = []
            return
        }
        do {
            searchResults = try await client.from("profiles")
                .select()
                .ilike("username", pattern: "%\(query)%")
                .limit(20)
                .execute()
                .value
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
