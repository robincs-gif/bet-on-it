import SwiftUI

struct ArenaView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var betsVM = BetsViewModel()
    @State private var showCreateBet = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color(Constants.Colors.backgroundPrimary)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Active Bets section
                        HStack {
                            Text("Active Bets")
                                .font(.title2.bold())
                                .foregroundStyle(Color(Constants.Colors.textPrimary))
                            Spacer()
                            Text("\(betsVM.activeBets.count) Total")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        if betsVM.activeBets.isEmpty {
                            Text("No active bets. Time to put your money where your mouth is.")
                                .foregroundStyle(.secondary)
                                .padding(.vertical, 40)
                                .frame(maxWidth: .infinity)
                        } else {
                            ForEach(betsVM.activeBets) { bet in
                                NavigationLink(value: bet.id) {
                                    BetCardView(bet: bet)
                                }
                                .buttonStyle(.plain)
                            }
                        }

                        // Recent Results section
                        if !betsVM.pastBets.isEmpty {
                            HStack {
                                Text("Recent Results")
                                    .font(.title2.bold())
                                    .foregroundStyle(Color(Constants.Colors.textPrimary))
                                Spacer()
                            }

                            ForEach(betsVM.pastBets) { bet in
                                NavigationLink(value: bet.id) {
                                    BetCardView(bet: bet)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding()
                    .padding(.bottom, 80)
                }

                // FAB
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            showCreateBet = true
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "plus")
                                    .font(.title3.bold())
                            }
                            .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                            .frame(width: 60, height: 60)
                            .background(Color(Constants.Colors.gold))
                            .clipShape(Circle())
                            .shadow(color: Color(Constants.Colors.gold).opacity(0.3), radius: 8, y: 4)
                        }
                        .padding(.trailing, 20)
                        .padding(.bottom, 16)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Text("The Arena")
                        .font(.title.bold())
                        .foregroundStyle(Color(Constants.Colors.gold))
                }
                ToolbarItem(placement: .topBarTrailing) {
                    HStack(spacing: 16) {
                        Button { } label: {
                            Image(systemName: "clock.arrow.circlepath")
                                .foregroundStyle(Color(Constants.Colors.textPrimary))
                        }
                        Button { } label: {
                            Image(systemName: "bell")
                                .foregroundStyle(Color(Constants.Colors.textPrimary))
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: UUID.self) { betId in
                BetDetailView(betId: betId)
            }
            .fullScreenCover(isPresented: $showCreateBet) {
                NavigationStack {
                    BetDescriptionView()
                        .environmentObject(betsVM)
                        .environmentObject(authVM)
                }
            }
            .task {
                if let userId = authVM.currentUserId {
                    await betsVM.fetchBets(userId: userId)
                }
            }
        }
    }
}
