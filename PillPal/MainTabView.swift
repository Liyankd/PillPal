import SwiftUI

// NEW: the bar at the bottom of the screen with the app's 3 main pages.
// Notifications is opened from the bell button on the Home screen.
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
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(AppData())
}
