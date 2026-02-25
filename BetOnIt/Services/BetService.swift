import Foundation
import Supabase

final class BetService: Sendable {
    private let client = SupabaseService.shared.client

    func fetchActiveBets(for userId: UUID) async throws -> [Bet] {
        try await client.from("bets")
            .select()
            .or("creator_id.eq.\(userId),challenger_id.eq.\(userId),verifier_id.eq.\(userId)")
            .in("status", values: ["pending_acceptance", "active", "proof_submitted"])
            .order("created_at", ascending: false)
            .execute()
            .value
    }

    func fetchPastBets(for userId: UUID) async throws -> [Bet] {
        try await client.from("bets")
            .select()
            .or("creator_id.eq.\(userId),challenger_id.eq.\(userId),verifier_id.eq.\(userId)")
            .in("status", values: ["won", "lost", "cancelled", "expired"])
            .order("completed_at", ascending: false)
            .execute()
            .value
    }

    func createBet(_ bet: Bet) async throws {
        try await client.from("bets")
            .insert(bet)
            .execute()
    }

    func acceptBet(id: UUID) async throws {
        try await client.from("bets")
            .update(["status": "active", "accepted_at": ISO8601DateFormatter().string(from: .now)])
            .eq("id", value: id)
            .execute()
    }

    func updateStatus(betId: UUID, status: BetStatus) async throws {
        try await client.from("bets")
            .update(["status": status.rawValue])
            .eq("id", value: betId)
            .execute()
    }

    func submitProof(betId: UUID) async throws {
        try await client.from("bets")
            .update(["status": "proof_submitted"])
            .eq("id", value: betId)
            .execute()
    }

    func approveProof(betId: UUID) async throws {
        try await client.from("bets")
            .update(["status": "won", "completed_at": ISO8601DateFormatter().string(from: .now)])
            .eq("id", value: betId)
            .execute()
    }

    func rejectProof(betId: UUID) async throws {
        try await client.from("bets")
            .update(["status": "active"])
            .eq("id", value: betId)
            .execute()
    }

    func createSettlement(_ settlement: Settlement) async throws {
        try await client.from("settlements")
            .insert(settlement)
            .execute()
    }

    func confirmPayment(settlementId: UUID, asPayer: Bool) async throws {
        struct PaymentConfirmation: Encodable {
            let payerConfirmed: Bool?
            let payeeConfirmed: Bool?
            let settledAt: String

            enum CodingKeys: String, CodingKey {
                case payerConfirmed = "payer_confirmed"
                case payeeConfirmed = "payee_confirmed"
                case settledAt = "settled_at"
            }
        }

        let confirmation = PaymentConfirmation(
            payerConfirmed: asPayer ? true : nil,
            payeeConfirmed: asPayer ? nil : true,
            settledAt: ISO8601DateFormatter().string(from: .now)
        )

        try await client.from("settlements")
            .update(confirmation)
            .eq("id", value: settlementId)
            .execute()
    }

    func fetchProofs(for betId: UUID) async throws -> [Proof] {
        try await client.from("proofs")
            .select()
            .eq("bet_id", value: betId)
            .order("submitted_at", ascending: false)
            .execute()
            .value
    }

    func createProof(_ proof: Proof) async throws {
        try await client.from("proofs")
            .insert(proof)
            .execute()
    }
}
