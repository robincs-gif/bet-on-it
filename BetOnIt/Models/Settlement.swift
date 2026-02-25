import Foundation

enum PaymentMethod: String, Codable {
    case venmo
    case zelle
    case cashapp
    case other
}

struct Settlement: Codable, Identifiable {
    let id: UUID
    let betId: UUID
    let payerId: UUID
    let payeeId: UUID
    var amountCents: Int
    var paymentMethod: PaymentMethod?
    var payerConfirmed: Bool
    var payeeConfirmed: Bool
    var settledAt: Date?

    enum CodingKeys: String, CodingKey {
        case id
        case betId = "bet_id"
        case payerId = "payer_id"
        case payeeId = "payee_id"
        case amountCents = "amount_cents"
        case paymentMethod = "payment_method"
        case payerConfirmed = "payer_confirmed"
        case payeeConfirmed = "payee_confirmed"
        case settledAt = "settled_at"
    }
}
