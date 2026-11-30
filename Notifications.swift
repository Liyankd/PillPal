import SwiftUI

struct NotificationsView: View {

    var body: some View {

        List {

            Section("Missed Doses") {

                Label(
                    "Atenolol was missed",
                    systemImage: "exclamationmark.triangle.fill"
                )
                .foregroundColor(.orange)
            }

            Section("Upcoming Medications") {

                Label(
                    "Vitamin D due in 30 minutes",
                    systemImage: "bell.fill"
                )
                .foregroundColor(.blue)
            }

            Section("Completed") {

                Label(
                    "Metformin taken today",
                    systemImage: "checkmark.circle.fill"
                )
                .foregroundColor(.green)
            }
        }
        .navigationTitle("Notifications")
    }
}

#Preview {
    NotificationsView()
}
