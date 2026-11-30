import SwiftUI

struct HomeView: View {

    @EnvironmentObject var appData: AppData

    // CHANGED: the ticks are no longer kept in a temporary Set.
    // They are read from appData.history, which is saved as JSON,
    // so they are still there after the app is closed.

    // How many medications were ticked today
    var takenCount: Int {
        return appData.medications.filter { isTaken($0) }.count
    }

    var adherenceScore: Int {

        if appData.medications.isEmpty {
            return 0
        }

        return Int(
            (Double(takenCount)
            / Double(appData.medications.count))
            * 100
        )
    }

    // NEW: shows "there" if the user didn't type a name
    var displayName: String {

        if appData.userName.isEmpty {
            return "there"
        }

        return appData.userName
    }

    // NEW: small helper so we don't repeat the same check many times
    // A medication counts as taken if the history has an entry for it today
    func isTaken(_ medication: Medication) -> Bool {
        return appData.history.contains { entry in
            entry.medicationName == medication.name
            && entry.wasTaken
            && Calendar.current.isDateInToday(entry.date)
        }
    }

    // NEW: tick or untick a medication, then save the history as JSON
    func toggleTaken(_ medication: Medication) {

        if isTaken(medication) {

            // Untick: remove today's entry for this medication
            appData.history.removeAll { entry in
                entry.medicationName == medication.name
                && Calendar.current.isDateInToday(entry.date)
            }

        } else {

            // Tick: add a new entry with the current date and time
            let entry = HistoryEntry(
                medicationName: medication.name,
                date: Date(),
                wasTaken: true
            )
            appData.history.append(entry)
        }

        appData.saveHistory()
    }

    var body: some View {

        // CHANGED: this screen is opened from MedicationSetupView, which is
        // already inside the NavigationStack from WelcomeView. A second
        // NavigationStack here caused problems, so it was removed.
        // The "View Medication History" button was also outside the screen's
        // main layout, so it is now inside the ScrollView.
        ScrollView {

            VStack(alignment: .leading, spacing: 20) {

                // Greeting
                VStack(alignment: .leading, spacing: 6) {

                    Text("Hi \(displayName) 👋")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Stay on track with your medications.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }

                // NEW: adherence card is blue with white text so it stands out
                VStack(alignment: .leading, spacing: 10) {

                    Text("Adherence Score")
                        .font(.headline)
                        .opacity(0.9)

                    Text("\(adherenceScore)%")
                        .font(.system(size: 48, weight: .bold))

                    ProgressView(
                        value: Double(takenCount),
                        total: Double(max(appData.medications.count, 1))
                    )
                    .tint(.white)

                    Text("\(takenCount) of \(appData.medications.count) medications taken")
                        .font(.caption)
                        .opacity(0.9)
                }
                .foregroundColor(.white)
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.blue)
                .cornerRadius(20)
                .shadow(color: .blue.opacity(0.3), radius: 10, y: 5)
                // NEW: the bar and number move smoothly when you tick a pill
                .animation(.easeInOut, value: takenCount)

                Text("Today's Medications")
                    .font(.title2)
                    .fontWeight(.bold)

                // NEW: friendly message when there are no medications yet
                if appData.medications.isEmpty {

                    VStack(spacing: 10) {

                        Image(systemName: "pills")
                            .font(.largeTitle)
                            .foregroundColor(.gray)

                        Text("No medications added yet.")
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(30)
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                }

                // CHANGED: List -> ForEach with cards (a List inside a
                // ScrollView does not show up properly)
                ForEach(appData.medications) { medication in

                    HStack(spacing: 14) {

                        Image(systemName: "pills.fill")
                            .foregroundColor(.blue)
                            .frame(width: 48, height: 48)
                            .background(Color.blue.opacity(0.12))
                            .clipShape(Circle())

                        VStack(alignment: .leading, spacing: 4) {

                            Text(medication.name)
                                .font(.headline)

                            Text(medication.dosage)
                                .font(.subheadline)
                                .foregroundColor(.gray)

                            Text("\(medication.timesPerDay)x daily")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.blue)
                        }

                        Spacer()

                        Button {

                            // NEW: a springy animation when you tick or untick
                            withAnimation(.spring()) {

                                toggleTaken(medication)
                            }

                        } label: {

                            Image(systemName: isTaken(medication) ? "checkmark.circle.fill" : "circle")
                                .font(.title)
                                .foregroundColor(isTaken(medication) ? Color.green : Color.gray.opacity(0.5))
                                .scaleEffect(isTaken(medication) ? 1.1 : 1.0)
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 6, y: 3)
                }

                NavigationLink {

                    HistoryView()

                } label: {

                    Label("View Medication History", systemImage: "clock.arrow.circlepath")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.12))
                        .foregroundColor(.blue)
                        .cornerRadius(16)
                }
                .padding(.top, 8)
            }
            .padding(20)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Home")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {

            ToolbarItem(placement: .topBarTrailing) {

                NavigationLink {

                    NotificationsView()

                } label: {

                    Image(systemName: "bell.fill")
                        .foregroundColor(.blue)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
            .environmentObject(AppData())
    }
}
