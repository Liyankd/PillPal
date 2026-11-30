import SwiftUI

struct MedicationSetupView: View {

    @State private var medicationName = ""
    @State private var dosage = ""

    @State private var timesPerDay = 1

    // CHANGED: the counter starts at 1 day
    @State private var daysPerWeek = 1

    @State private var reminderDelay = "30 minutes"

    // No days are selected at the start
    @State private var selectedDays: [String] = []

    @EnvironmentObject var appData: AppData

    let days = [
        "Mon",
        "Tue",
        "Wed",
        "Thu",
        "Fri",
        "Sat",
        "Sun"
    ]

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 20) {

                // Header
                VStack(alignment: .leading, spacing: 8) {

                    Text("Add Your Medication")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Let's build your medication schedule.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }

                // CARD 1: name and dosage
                VStack(alignment: .leading, spacing: 12) {

                    Text("Medication Details")
                        .font(.headline)

                    TextField("Medication Name", text: $medicationName)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)

                    TextField("Dosage (e.g. 50mg)", text: $dosage)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.05), radius: 6, y: 3)

                // CARD 2: schedule
                VStack(alignment: .leading, spacing: 18) {

                    Text("How many times a day?")
                        .font(.headline)

                    Picker("", selection: $timesPerDay) {

                        ForEach(1...4, id: \.self) {
                            Text("\($0)")
                        }
                    }
                    .pickerStyle(.segmented)

                    Divider()

                    Text("How many days a week?")
                        .font(.headline)

                    Stepper(
                        "\(daysPerWeek) days",
                        value: $daysPerWeek,
                        in: 1...7
                    )
                    // NEW: runs every time the stepper value changes.
                    // 7 days a week means every day, so we select all days.
                    .onChange(of: daysPerWeek) {
                        if daysPerWeek == 7 {
                            withAnimation {
                                selectedDays = days
                            }
                        }
                    }

                    Divider()

                    Text("Select Days")
                        .font(.headline)

                    HStack {

                        ForEach(days, id: \.self) { day in

                            Button {

                                if selectedDays.contains(day) {

                                    selectedDays.removeAll {
                                        $0 == day
                                    }

                                } else {

                                    selectedDays.append(day)
                                }

                            } label: {

                                // CHANGED: shows "Mon", "Tue"... instead of one letter.
                                // A smaller font keeps all 7 circles on one line.
                                Text(day)
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .frame(width: 40, height: 40)
                                    .background(
                                        selectedDays.contains(day)
                                        ? Color.blue
                                        : Color(.systemGray6)
                                    )
                                    .foregroundColor(
                                        selectedDays.contains(day)
                                        ? .white
                                        : .primary
                                    )
                                    .clipShape(Circle())
                                    // NEW: a selected day grows a little
                                    .scaleEffect(selectedDays.contains(day) ? 1.08 : 1.0)
                            }

                            if day != "Sun" {
                                Spacer()
                            }
                        }
                    }
                    // NEW: animate the colour change when a day is tapped
                    .animation(.easeInOut(duration: 0.2), value: selectedDays)

                    Divider()

                    Text("Send Missed Dose Reminder After")
                        .font(.headline)

                    Picker("", selection: $reminderDelay) {

                        Text("15 min").tag("15 minutes")

                        Text("30 min").tag("30 minutes")

                        Text("1 hour").tag("1 hour")

                        Text("2 hours").tag("2 hours")
                    }
                    .pickerStyle(.segmented)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.05), radius: 6, y: 3)

                // Add button
                Button {

                    let medication = Medication(
                        name: medicationName,
                        dosage: dosage,
                        timesPerDay: timesPerDay,
                        selectedDays: selectedDays,
                        reminderDelay: reminderDelay
                    )

                    // NEW: the new card slides in smoothly
                    withAnimation {
                        appData.medications.append(medication)
                    }

                    medicationName = ""
                    dosage = ""

                } label: {

                    Label("Add Medication", systemImage: "plus.circle.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        // NEW: the button is grey until a name is typed
                        .background(medicationName.isEmpty ? Color.gray.opacity(0.4) : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(16)
                }
                .disabled(medicationName.isEmpty)

                // List of medications added so far
                if !appData.medications.isEmpty {

                    Text("Current Medications")
                        .font(.title3)
                        .fontWeight(.bold)
                        .padding(.top, 8)
                }

                ForEach(appData.medications) { medication in

                    HStack(spacing: 14) {

                        Image(systemName: "pills.fill")
                            .foregroundColor(.blue)
                            .frame(width: 44, height: 44)
                            .background(Color.blue.opacity(0.12))
                            .clipShape(Circle())

                        VStack(alignment: .leading, spacing: 4) {

                            Text(medication.name)
                                .font(.headline)

                            Text("\(medication.dosage) • \(medication.timesPerDay)x daily")
                                .font(.subheadline)
                                .foregroundColor(.gray)

                            if !medication.selectedDays.isEmpty {

                                Text(medication.selectedDays.joined(separator: ", "))
                                    .font(.caption)
                                    .foregroundColor(.blue)
                            }
                        }

                        Spacer()
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 6, y: 3)
                }

                // CHANGED: "Finish Setup" only shows during registration.
                // When this screen is opened from the Medications tab,
                // the user is already signed in, so the button is hidden.
                if !appData.isSignedIn {

                    Button {

                        // Switches the whole app to the tab bar (see PillPalApp.swift)
                        withAnimation {
                            appData.isSignedIn = true
                        }

                    } label: {

                        Text("Finish Setup")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(16)
                            .shadow(color: .green.opacity(0.3), radius: 8, y: 4)
                    }
                    .padding(.top, 8)
                }
            }
            .padding(20)
        }
        // NEW: light grey page background so the white cards stand out
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        MedicationSetupView()
            .environmentObject(AppData())
    }
}
