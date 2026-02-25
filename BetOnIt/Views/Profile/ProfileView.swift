import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var profileVM = ProfileViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color(Constants.Colors.backgroundPrimary)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        // Avatar with camera overlay
                        ZStack(alignment: .bottomTrailing) {
                            Circle()
                                .fill(Color(Constants.Colors.backgroundSecondary))
                                .frame(width: 100, height: 100)
                                .overlay(
                                    Group {
                                        if let profile = profileVM.profile {
                                            Text(profile.initials)
                                                .font(.system(size: 32, weight: .bold))
                                                .foregroundStyle(Color(Constants.Colors.gold))
                                        } else {
                                            Image(systemName: "person.fill")
                                                .font(.system(size: 40))
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                )

                            Circle()
                                .fill(Color(Constants.Colors.gold))
                                .frame(width: 32, height: 32)
                                .overlay(
                                    Image(systemName: "camera.fill")
                                        .font(.system(size: 14))
                                        .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                                )
                        }

                        if let profile = profileVM.profile {
                            // Display name with nickname
                            Text(profile.formattedName)
                                .font(.title2.bold())
                                .foregroundStyle(Color(Constants.Colors.textPrimary))

                            Text("@\(profile.username)")
                                .foregroundStyle(.secondary)
                                .font(.subheadline)

                            // Stats boxes
                            HStack(spacing: 16) {
                                StatBox(
                                    value: profile.wins,
                                    label: "WINS",
                                    color: Color(Constants.Colors.green),
                                    total: max(profile.wins + profile.losses, 1)
                                )
                                StatBox(
                                    value: profile.losses,
                                    label: "LOSSES",
                                    color: Color(Constants.Colors.red),
                                    total: max(profile.wins + profile.losses, 1)
                                )
                            }

                            Divider().background(.gray.opacity(0.3))

                            // Recent Trash Talk
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Recent Trash Talk")
                                    .font(.headline.bold())
                                    .foregroundStyle(Color(Constants.Colors.textPrimary))

                                // Placeholder activity feed
                                TrashTalkRow(icon: "trophy.fill", iconColor: Color(Constants.Colors.gold), text: "Won a bet!", time: "2h ago")
                                TrashTalkRow(icon: "dollarsign.circle.fill", iconColor: Color(Constants.Colors.green), text: "Payment received", time: "1d ago")
                                TrashTalkRow(icon: "trophy.fill", iconColor: Color(Constants.Colors.gold), text: "Won another bet!", time: "3d ago")
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)

                            Divider().background(.gray.opacity(0.3))
                        }

                        // Settings section
                        VStack(spacing: 0) {
                            SettingsRow(icon: "creditcard", title: "Payout Methods")
                            SettingsRow(icon: "bell", title: "Notifications")
                            SettingsRow(icon: "lock.shield", title: "Security & Privacy")
                        }
                        .background(Color(Constants.Colors.backgroundSecondary))
                        .cornerRadius(16)

                        // Sign out
                        Button {
                            Task { await authVM.signOut() }
                        } label: {
                            Text("SIGN OUT")
                                .font(.headline)
                                .foregroundStyle(Color(Constants.Colors.red))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(Constants.Colors.red).opacity(0.1))
                                .cornerRadius(14)
                        }

                        // Version
                        Text("BET ON IT v1.0.0")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .tracking(1)

                        Spacer(minLength: 20)
                    }
                    .padding()
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Text("Profile")
                        .font(.title.bold())
                        .foregroundStyle(Color(Constants.Colors.textPrimary))
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .task {
                if let userId = authVM.currentUserId {
                    await profileVM.fetchProfile(userId: userId)
                }
            }
        }
    }
}

// MARK: - Stat Box

private struct StatBox: View {
    let value: Int
    let label: String
    let color: Color
    let total: Int

    var body: some View {
        VStack(spacing: 8) {
            Text("\(value)")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(color)
            Text(label)
                .font(.caption.bold())
                .foregroundStyle(.secondary)
                .tracking(1)

            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(color.opacity(0.2))
                        .frame(height: 4)
                    Capsule()
                        .fill(color)
                        .frame(width: geo.size.width * CGFloat(value) / CGFloat(total), height: 4)
                }
            }
            .frame(height: 4)
        }
        .padding()
        .background(Color(Constants.Colors.backgroundSecondary))
        .cornerRadius(16)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Trash Talk Row

private struct TrashTalkRow: View {
    let icon: String
    let iconColor: Color
    let text: String
    let time: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(iconColor)
                .frame(width: 24)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(Color(Constants.Colors.textPrimary))
            Spacer()
            Text(time)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Settings Row

private struct SettingsRow: View {
    let icon: String
    let title: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(Color(Constants.Colors.gold))
                .frame(width: 24)
            Text(title)
                .foregroundStyle(Color(Constants.Colors.textPrimary))
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
