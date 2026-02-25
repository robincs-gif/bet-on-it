import Foundation

struct Profile: Codable, Identifiable {
    let id: UUID
    var username: String
    var displayName: String
    var nickname: String?
    var phoneNumber: String?
    var avatarUrl: String?
    var wins: Int
    var losses: Int
    let createdAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case username
        case displayName = "display_name"
        case nickname
        case phoneNumber = "phone_number"
        case avatarUrl = "avatar_url"
        case wins
        case losses
        case createdAt = "created_at"
    }

    var formattedName: String {
        if let nickname, !nickname.isEmpty {
            return "\(displayName) \"\(nickname)\""
        }
        return displayName
    }

    var initials: String {
        let parts = displayName.split(separator: " ")
        if parts.count >= 2 {
            return "\(parts[0].prefix(1))\(parts[1].prefix(1))".uppercased()
        }
        return String(displayName.prefix(2)).uppercased()
    }
}
