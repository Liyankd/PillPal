import SwiftUI

// NEW: the bar at the bottom of the screen with the app's main pages.
// Each tab has its own NavigationStack so it can show a title and open other screens.
struct MainTabView: View {

    var body: some View {

        TabView {

            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }

            NavigationStack {
                MedicationSetupView()
            }
            .tabItem {
                Label("Medications", systemImage: "pills.fill")
            }

            NavigationStack {
                HistoryView()
            }
            .tabItem {
                Label("History", systemImage: "clock.fill")
            }

            NavigationStack {
                NotificationsView()
            }
            .tabItem {
                Label("Notifications", systemImage: "bell.fill")
            }
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(AppData())
}
