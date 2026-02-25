import Foundation

enum MediaType: String, Codable {
    case photo
    case video
}

struct Proof: Codable, Identifiable {
    let id: UUID
    let betId: UUID
    let submitterId: UUID
    var mediaUrl: String
    var mediaType: MediaType
    var caption: String?
    var latitude: Double?
    var longitude: Double?
    let submittedAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case betId = "bet_id"
        case submitterId = "submitter_id"
        case mediaUrl = "media_url"
        case mediaType = "media_type"
        case caption
        case latitude
        case longitude
        case submittedAt = "submitted_at"
    }
}
