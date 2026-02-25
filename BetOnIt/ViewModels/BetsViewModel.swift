import Foundation

@MainActor
final class BetsViewModel: ObservableObject {
    @Published var activeBets: [Bet] = []
    @Published var pastBets: [Bet] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    // Bet creation flow state
    @Published var newBetDescription = ""
    @Published var newBetChallengerId: UUID?
    @Published var newBetAmountCents: Int = 2000 // $20 default
    @Published var newBetDeadline: Date = Calendar.current.date(byAdding: .day, value: 7, to: .now)!

    private let betService = BetService()

    func fetchBets(userId: UUID) async {
        isLoading = true
        errorMessage = nil
        do {
            activeBets = try await betService.fetchActiveBets(for: userId)
            pastBets = try await betService.fetchPastBets(for: userId)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func createBet(creatorId: UUID) async {
        guard let challengerId = newBetChallengerId else { return }
        isLoading = true
        errorMessage = nil

        let bet = Bet(
            id: UUID(),
            creatorId: creatorId,
            challengerId: challengerId,
            verifierId: creatorId,
            description: newBetDescription,
            amountCents: newBetAmountCents,
            deadline: newBetDeadline,
            status: .pendingAcceptance,
            createdAt: .now,
            acceptedAt: nil,
            completedAt: nil
        )

        do {
            try await betService.createBet(bet)
            resetCreationFlow()
            await fetchBets(userId: creatorId)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func acceptBet(id: UUID, userId: UUID) async {
        do {
            try await betService.acceptBet(id: id)
            await fetchBets(userId: userId)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func approveProof(betId: UUID, userId: UUID) async {
        do {
            try await betService.approveProof(betId: betId)
            await fetchBets(userId: userId)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func rejectProof(betId: UUID, userId: UUID) async {
        do {
            try await betService.rejectProof(betId: betId)
            await fetchBets(userId: userId)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func resetCreationFlow() {
        newBetDescription = ""
        newBetChallengerId = nil
        newBetAmountCents = 2000
        newBetDeadline = Calendar.current.date(byAdding: .day, value: 7, to: .now)!
    }
}
