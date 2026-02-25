import SwiftUI

@main
struct BetOnItApp: App {
    @StateObject private var authVM = AuthViewModel()

    var body: some Scene {
        WindowGroup {
            Group {
                if authVM.isAuthenticated {
                    if authVM.needsOnboarding {
                        OnboardingView()
                    } else {
                        TabView {
                            ArenaView()
                                .tabItem {
                                    Label("Arena", systemImage: "house.fill")
                                }

                            FriendsView()
                                .tabItem {
                                    Label("Friends", systemImage: "person.2.fill")
                                }

                            ProfileView()
                                .tabItem {
                                    Label("Profile", systemImage: "person.crop.circle.fill")
                                }
                        }
                        .tint(Color(Constants.Colors.gold))
                    }
                } else {
                    LoginView()
                }
            }
            .environmentObject(authVM)
            .preferredColorScheme(.dark)
            .task {
                #if DEBUG
                authVM.isAuthenticated = true
                authVM.currentUserId = UUID(uuidString: "00000000-0000-0000-0000-000000000001")!
                #else
                await authVM.checkSession()
                #endif
            }
        }
    }
}
