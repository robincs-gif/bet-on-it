import Foundation

enum FriendshipStatus: String, Codable {
    case pending
    case accepted
    case declined
}

struct Friendship: Codable, Identifiable {
    let id: UUID
    let requesterId: UUID
    let recipientId: UUID
    var status: FriendshipStatus
    let createdAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case requesterId = "requester_id"
        case recipientId = "recipient_id"
        case status
        case createdAt = "created_at"
    }
}
