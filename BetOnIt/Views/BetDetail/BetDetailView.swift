import SwiftUI

struct BetDetailView: View {
    let betId: UUID

    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var betsVM = BetsViewModel()
    @State private var showCamera = false

    private var bet: Bet? {
        betsVM.activeBets.first(where: { $0.id == betId })
            ?? betsVM.pastBets.first(where: { $0.id == betId })
    }

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            if let bet {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Status badge
                        StatusBadge(status: bet.status)

                        // Bet title
                        Text(bet.description)
                            .font(.title2.bold())
                            .foregroundStyle(Color(Constants.Colors.textPrimary))

                        // Stake card
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("CURRENT STAKE")
                                    .font(.caption.bold())
                                    .foregroundStyle(.secondary)
                                    .tracking(1)
                                Text(bet.amountCents.dollarsFormatted)
                                    .font(.system(size: 36, weight: .bold))
                                    .foregroundStyle(Color(Constants.Colors.gold))
                            }
                            Spacer()
                            VStack(alignment: .trailing, spacing: 4) {
                                Text("TIME LEFT")
                                    .font(.caption.bold())
                                    .foregroundStyle(.secondary)
                                    .tracking(1)
                                Text(bet.deadline.countdownString)
                                    .font(.title3.bold())
                                    .foregroundStyle(Color(Constants.Colors.textPrimary))
                            }
                        }
                        .padding()
                        .background(Color(Constants.Colors.backgroundSecondary))
                        .cornerRadius(16)

                        // Players section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("THE PLAYERS")
                                .font(.caption.bold())
                                .foregroundStyle(.secondary)
                                .tracking(1.5)

                            HStack(spacing: 0) {
                                // Challenger
                                PlayerCard(
                                    initials: "CH",
                                    name: "Challenger",
                                    role: "Challenger",
                                    badge: "ON THE HOOK",
                                    badgeColor: Color(Constants.Colors.gold),
                                    isCurrentUser: bet.challengerId == authVM.currentUserId
                                )

                                // VS divider
                                Text("vs")
                                    .font(.caption.bold())
                                    .foregroundStyle(.secondary)
                                    .padding(.horizontal, 8)

                                // Verifier
                                PlayerCard(
                                    initials: "VR",
                                    name: "Verifier",
                                    role: "Verifier",
                                    badge: "WATCHING",
                                    badgeColor: .secondary,
                                    isCurrentUser: bet.verifierId == authVM.currentUserId
                                )
                            }
                        }

                        // Proof requirement
                        HStack(spacing: 12) {
                            Image(systemName: "info.circle.fill")
                                .foregroundStyle(Color(Constants.Colors.gold))
                            Text("Photo or video proof required to complete this bet.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .background(Color(Constants.Colors.gold).opacity(0.1))
                        .cornerRadius(12)

                        Spacer(minLength: 20)

                        // Action buttons based on status
                        actionButtons(for: bet)
                    }
                    .padding()
                }
            } else {
                ProgressView()
                    .tint(Color(Constants.Colors.gold))
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("The Arena")
                    .font(.headline)
                    .foregroundStyle(Color(Constants.Colors.textPrimary))
            }
        }
        .fullScreenCover(isPresented: $showCamera) {
            CameraView(betId: betId)
                .environmentObject(authVM)
        }
        .task {
            if let userId = authVM.currentUserId {
                await betsVM.fetchBets(userId: userId)
            }
        }
    }

    @ViewBuilder
    private func actionButtons(for bet: Bet) -> some View {
        switch bet.status {
        case .active:
            if bet.challengerId == authVM.currentUserId {
                Button {
                    showCamera = true
                } label: {
                    HStack {
                        Image(systemName: "camera.fill")
                        Text("I\u{2019}M DONE \u{2014} SUBMIT PROOF")
                            .font(.headline)
                    }
                    .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(Constants.Colors.green))
                    .cornerRadius(14)
                }
            }

        case .proofSubmitted:
            if bet.verifierId == authVM.currentUserId {
                HStack(spacing: 16) {
                    Button {
                        Task {
                            await betsVM.rejectProof(betId: bet.id, userId: authVM.currentUserId!)
                        }
                    } label: {
                        Text("REJECT")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(Constants.Colors.red))
                            .cornerRadius(14)
                    }

                    Button {
                        Task {
                            await betsVM.approveProof(betId: bet.id, userId: authVM.currentUserId!)
                        }
                    } label: {
                        Text("APPROVE")
                            .font(.headline)
                            .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(Constants.Colors.green))
                            .cornerRadius(14)
                    }
                }
            }

        case .won, .lost:
            NavigationLink(destination: SettlementView(bet: bet)) {
                Text("Settlement Details")
                    .font(.headline)
                    .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(Constants.Colors.gold))
                    .cornerRadius(14)
            }

        default:
            EmptyView()
        }
    }
}

// MARK: - Player Card

private struct PlayerCard: View {
    let initials: String
    let name: String
    let role: String
    let badge: String
    let badgeColor: Color
    let isCurrentUser: Bool

    var body: some View {
        VStack(spacing: 8) {
            Circle()
                .fill(badgeColor.opacity(0.2))
                .frame(width: 48, height: 48)
                .overlay(
                    Text(initials)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(badgeColor)
                )

            VStack(spacing: 2) {
                Text(name + (isCurrentUser ? " (You)" : ""))
                    .font(.caption.bold())
                    .foregroundStyle(Color(Constants.Colors.textPrimary))
                Text(role)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }

            Text(badge)
                .font(.system(size: 8, weight: .bold))
                .tracking(1)
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(badgeColor.opacity(0.2))
                .foregroundStyle(badgeColor)
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color(Constants.Colors.backgroundSecondary))
        .cornerRadius(12)
    }
}
