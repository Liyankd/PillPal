import SwiftUI

struct NotificationsView: View {

    var body: some View {

        List {

            Section("Missed Doses") {

                notificationRow(
                    text: "Atenolol was missed",
                    icon: "exclamationmark.triangle.fill",
                    color: .orange
                )
            }

            Section("Upcoming Medications") {

                notificationRow(
                    text: "Vitamin D due in 30 minutes",
                    icon: "bell.fill",
                    color: .blue
                )
            }

            Section("Completed") {

                notificationRow(
                    text: "Metformin taken today",
                    icon: "checkmark.circle.fill",
                    color: .green
                )
            }
        }
        .navigationTitle("Notifications")
    }

    // NEW: one notification row.
    // The icon sits in a soft coloured circle, and the text stays dark so it is easy to read.
    func notificationRow(text: String, icon: String, color: Color) -> some View {

        HStack(spacing: 14) {

            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 38, height: 38)
                .background(color.opacity(0.15))
                .clipShape(Circle())

            Text(text)
                .font(.body)
                .fontWeight(.medium)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        NotificationsView()
    }
}
