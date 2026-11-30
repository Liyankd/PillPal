import SwiftUI

struct MedicationSetupView: View {

    @State private var medicationName = ""
    @State private var dosage = ""

    @State private var timesPerDay = 1

    @State private var daysPerWeek = 7

    @State private var reminderDelay = "30 minutes"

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

            VStack(spacing: 20) {

                Text("Add Your Medication")
                    .font(.largeTitle)
                    .bold()

                Text("Let's build your medication schedule.")
                    .foregroundColor(.gray)

                TextField(
                    "Medication Name",
                    text: $medicationName
                )
                .textFieldStyle(.roundedBorder)

                TextField(
                    "Dosage (e.g. 50mg)",
                    text: $dosage
                )
                .textFieldStyle(.roundedBorder)

                VStack(alignment: .leading) {

                    Text("How many times a day?")
                        .font(.headline)

                    Picker(
                        "",
                        selection: $timesPerDay
                    ) {

                        ForEach(1...4, id: \.self) {
                            Text("\($0)")
                        }
                    }
                    .pickerStyle(.segmented)
                }

                VStack(alignment: .leading) {

                    Text("How many days a week?")
                        .font(.headline)

                    Stepper(
                        "\(daysPerWeek) days",
                        value: $daysPerWeek,
                        in: 1...7
                    )
                }
                .background(Color.white)

                
                
                VStack(alignment: .leading) {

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

                                Text(day.prefix(1))

                                    .fontWeight(.bold)

                                    .frame(
                                        width: 45,
                                        height: 45
                                    )

                                    .background(

                                        selectedDays.contains(day)

                                        ? Color.blue

                                        : Color.gray.opacity(0.2)
                                    )

                                    .foregroundColor(
                                        selectedDays.contains(day)

                                        ? .white

                                        : .black
                                    )

                                    .clipShape(Circle())
                            }
                        }
                    }
                }

                VStack(alignment: .leading) {

                    Text("Send Missed Dose Reminder After")
                        .font(.headline)

                    Picker(
                        "",
                        selection: $reminderDelay
                    ) {

                        Text("15 min")
                            .tag("15 minutes")

                        Text("30 min")
                            .tag("30 minutes")

                        Text("1 hour")
                            .tag("1 hour")

                        Text("2 hours")
                            .tag("2 hours")
                    }
                    .pickerStyle(.segmented)
                }

                Button("Add Medication") {

                    let medication =
                    Medication(
                        name: medicationName,
                        dosage: dosage,
                        timesPerDay: timesPerDay,
                        selectedDays: Array(selectedDays),
                        reminderDelay: reminderDelay
                    )

                    appData.medications.append(medication)

                    medicationName = ""
                    dosage = ""
                }
                .buttonStyle(.borderedProminent)

                Divider()

                Text("Current Medications")
                    .font(.headline)

                ForEach(appData.medications) { medication in

                    VStack(
                        alignment: .leading
                    ) {

                        Text(
                            "💊 \(medication.name)"
                        )
                        .font(.headline)

                        Text(
                            medication.dosage
                        )

                        Text(
                            "\(medication.timesPerDay)x daily"
                        )

                        Text(
                            medication.selectedDays.joined(separator: ", ")
                        )

                    }
                    .frame(
                        maxWidth: .infinity,
                        alignment: .leading
                    )
                    .padding()
                    .background(
                        Color.white
                    )
                    .cornerRadius(15)
                    .shadow(radius: 2)
                }

                NavigationLink {

                    HomeView()

                } label: {

                    Text("Finish Setup")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.green)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }
            }
            .padding()
        }
    }
}

#Preview {

    NavigationStack {

        MedicationSetupView()
    }
}
