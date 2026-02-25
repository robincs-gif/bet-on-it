import Foundation

enum BetStatus: String, Codable, CaseIterable {
    case pendingAcceptance = "pending_acceptance"
    case active
    case proofSubmitted = "proof_submitted"
    case won
    case lost
    case cancelled
    case expired
}

struct Bet: Codable, Identifiable {
    let id: UUID
    let creatorId: UUID
    let challengerId: UUID
    let verifierId: UUID
    var description: String
    var amountCents: Int
    var deadline: Date
    var status: BetStatus
    let createdAt: Date
    var acceptedAt: Date?
    var completedAt: Date?

    enum CodingKeys: String, CodingKey {
        case id
        case creatorId = "creator_id"
        case challengerId = "challenger_id"
        case verifierId = "verifier_id"
        case description
        case amountCents = "amount_cents"
        case deadline
        case status
        case createdAt = "created_at"
        case acceptedAt = "accepted_at"
        case completedAt = "completed_at"
    }
}
