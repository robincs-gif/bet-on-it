import SwiftUI

struct ChallengerPickerView: View {
    @EnvironmentObject var betsVM: BetsViewModel
    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var friendsVM = FriendsViewModel()

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                StepProgressBar(currentStep: 1, totalSteps: 4)
                    .padding(.top, 8)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Who\u{2019}s on the hook?")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color(Constants.Colors.textPrimary))

                    Text("Pick the friend who\u{2019}ll judge if you followed through.")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                if friendsVM.friends.isEmpty && !friendsVM.isLoading {
                    VStack(spacing: 12) {
                        Image(systemName: "person.2.slash")
                            .font(.system(size: 40))
                            .foregroundStyle(.secondary)
                        Text("No friends yet. Add some first!")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 40)
                    .frame(maxWidth: .infinity)
                } else {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(friendsVM.friends) { friend in
                                Button {
                                    betsVM.newBetChallengerId = friend.id
                                } label: {
                                    HStack(spacing: 12) {
                                        Circle()
                                            .fill(Color(Constants.Colors.gold).opacity(0.2))
                                            .frame(width: 40, height: 40)
                                            .overlay(
                                                Text(friend.initials)
                                                    .font(.system(size: 14, weight: .bold))
                                                    .foregroundStyle(Color(Constants.Colors.gold))
                                            )

                                        VStack(alignment: .leading) {
                                            Text(friend.displayName)
                                                .font(.body.weight(.medium))
                                                .foregroundStyle(Color(Constants.Colors.textPrimary))
                                            Text("@\(friend.username)")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }

                                        Spacer()

                                        if betsVM.newBetChallengerId == friend.id {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundStyle(Color(Constants.Colors.gold))
                                                .font(.title3)
                                        }
                                    }
                                    .padding()
                                    .background(
                                        betsVM.newBetChallengerId == friend.id
                                            ? Color(Constants.Colors.gold).opacity(0.1)
                                            : Color(Constants.Colors.backgroundSecondary)
                                    )
                                    .cornerRadius(12)
                                }
                            }
                        }
                    }
                }

                Spacer()

                NavigationLink(destination: AmountPickerView().environmentObject(betsVM)) {
                    Text("Next")
                        .font(.headline)
                        .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(betsVM.newBetChallengerId == nil ? Color.gray : Color(Constants.Colors.gold))
                        .cornerRadius(14)
                }
                .disabled(betsVM.newBetChallengerId == nil)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .task {
            if let userId = authVM.currentUserId {
                await friendsVM.fetchFriends(userId: userId)
            }
        }
    }
}
