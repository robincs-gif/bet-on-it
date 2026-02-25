import SwiftUI

struct FriendsView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var friendsVM = FriendsViewModel()
    @State private var showAddFriend = false

    // Colors for avatar circles
    private let avatarColors: [Color] = [
        .blue, .purple, .orange, .pink, .teal, .indigo, .mint, .cyan
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(Constants.Colors.backgroundPrimary)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Pending Requests
                        if !friendsVM.pendingRequests.isEmpty {
                            HStack {
                                Text("Pending Requests")
                                    .font(.headline.bold())
                                    .foregroundStyle(Color(Constants.Colors.gold))
                                Text("\(friendsVM.pendingRequests.count)")
                                    .font(.caption.bold())
                                    .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 2)
                                    .background(Color(Constants.Colors.gold))
                                    .clipShape(Capsule())
                                Spacer()
                            }

                            ForEach(friendsVM.pendingRequests) { request in
                                HStack(spacing: 12) {
                                    Circle()
                                        .fill(Color(Constants.Colors.gold).opacity(0.2))
                                        .frame(width: 44, height: 44)
                                        .overlay(
                                            Image(systemName: "person.fill")
                                                .foregroundStyle(Color(Constants.Colors.gold))
                                        )

                                    VStack(alignment: .leading) {
                                        Text("Friend Request")
                                            .font(.body.weight(.medium))
                                            .foregroundStyle(Color(Constants.Colors.textPrimary))
                                        Text("@\(request.requesterId.uuidString.prefix(8))")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()

                                    Button {
                                        Task {
                                            await friendsVM.acceptFriendRequest(request.id, userId: authVM.currentUserId!)
                                        }
                                    } label: {
                                        Text("ACCEPT")
                                            .font(.caption.bold())
                                            .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 8)
                                            .background(Color(Constants.Colors.green))
                                            .cornerRadius(8)
                                    }
                                }
                                .cardStyle()
                            }
                        }

                        // Your Crew
                        Text("Your Crew")
                            .font(.headline.bold())
                            .foregroundStyle(Color(Constants.Colors.textPrimary))

                        if friendsVM.friends.isEmpty && !friendsVM.isLoading {
                            VStack(spacing: 12) {
                                Image(systemName: "person.2.slash")
                                    .font(.system(size: 40))
                                    .foregroundStyle(.secondary)
                                Text("No friends yet. Add someone to get started.")
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 40)
                            .frame(maxWidth: .infinity)
                        } else {
                            ForEach(Array(friendsVM.friends.enumerated()), id: \.element.id) { index, friend in
                                HStack(spacing: 12) {
                                    Circle()
                                        .fill(avatarColors[index % avatarColors.count].opacity(0.3))
                                        .frame(width: 44, height: 44)
                                        .overlay(
                                            Text(friend.initials)
                                                .font(.system(size: 14, weight: .bold))
                                                .foregroundStyle(avatarColors[index % avatarColors.count])
                                        )

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(friend.displayName)
                                            .font(.body.weight(.medium))
                                            .foregroundStyle(Color(Constants.Colors.textPrimary))
                                        Text("W: \(friend.wins) | L: \(friend.losses)")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()

                                    Image(systemName: "chevron.right")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                .cardStyle()
                            }
                        }

                        // Search bar
                        Button {
                            showAddFriend = true
                        } label: {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundStyle(.secondary)
                                Text("Find more friends to crush...")
                                    .foregroundStyle(.secondary)
                                Spacer()
                            }
                            .padding()
                            .background(Color(Constants.Colors.backgroundSecondary))
                            .cornerRadius(12)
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
                            showAddFriend = true
                        } label: {
                            Image(systemName: "person.badge.plus")
                                .font(.title3.bold())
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
                    Text("Friends")
                        .font(.title.bold())
                        .foregroundStyle(Color(Constants.Colors.textPrimary))
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddFriend = true
                    } label: {
                        Image(systemName: "person.badge.plus")
                            .foregroundStyle(Color(Constants.Colors.gold))
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showAddFriend) {
                AddFriendSheet()
                    .environmentObject(friendsVM)
                    .environmentObject(authVM)
            }
            .task {
                if let userId = authVM.currentUserId {
                    await friendsVM.fetchFriends(userId: userId)
                    await friendsVM.fetchPendingRequests(userId: userId)
                }
            }
        }
    }
}

// MARK: - Add Friend Sheet

private struct AddFriendSheet: View {
    @EnvironmentObject var friendsVM: FriendsViewModel
    @EnvironmentObject var authVM: AuthViewModel
    @State private var query = ""
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color(Constants.Colors.backgroundPrimary)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    // Search field
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.secondary)
                        TextField("Search by username", text: $query)
                            .textFieldStyle(.plain)
                            .foregroundStyle(Color(Constants.Colors.textPrimary))
                            .textInputAutocapitalization(.never)
                    }
                    .padding()
                    .background(Color(Constants.Colors.backgroundSecondary))
                    .cornerRadius(12)
                    .padding()
                    .onChange(of: query) { _, newValue in
                        Task { await friendsVM.searchUsers(query: newValue) }
                    }

                    // Results
                    ScrollView {
                        VStack(spacing: 8) {
                            ForEach(friendsVM.searchResults) { user in
                                HStack(spacing: 12) {
                                    Circle()
                                        .fill(Color(Constants.Colors.gold).opacity(0.2))
                                        .frame(width: 40, height: 40)
                                        .overlay(
                                            Text(user.initials)
                                                .font(.system(size: 12, weight: .bold))
                                                .foregroundStyle(Color(Constants.Colors.gold))
                                        )

                                    VStack(alignment: .leading) {
                                        Text(user.displayName)
                                            .foregroundStyle(Color(Constants.Colors.textPrimary))
                                        Text("@\(user.username)")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()

                                    Button {
                                        Task {
                                            if let userId = authVM.currentUserId {
                                                await friendsVM.sendFriendRequest(from: userId, to: user.id)
                                            }
                                        }
                                    } label: {
                                        Text("Add")
                                            .font(.caption.bold())
                                            .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 6)
                                            .background(Color(Constants.Colors.gold))
                                            .cornerRadius(8)
                                    }
                                }
                                .padding(.horizontal)
                                .padding(.vertical, 8)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Add Friend")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                        .foregroundStyle(Color(Constants.Colors.gold))
                }
            }
        }
    }
}
