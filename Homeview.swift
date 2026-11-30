import SwiftUI

struct HomeView: View {

    @EnvironmentObject var appData: AppData

    @State private var takenMedications: Set<String> = []

    var adherenceScore: Int {

        if appData.medications.isEmpty {
            return 0
        }

        return Int(
            (Double(takenMedications.count)
            / Double(appData.medications.count))
            * 100
        )
    }

    var body: some View {

        NavigationStack {

            VStack(alignment: .leading, spacing: 20) {

                Text("Hi \(appData.userName) 👋")
                    .font(.largeTitle)
                    .bold()

                Text("Stay on track with your medications.")
                    .foregroundColor(.gray)

                VStack(alignment: .leading, spacing: 10) {

                    Text("Adherence Score")
                        .font(.headline)

                    Text("\(adherenceScore)%")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.green)

                    ProgressView(
                        value: Double(takenMedications.count),
                        total: Double(
                            max(appData.medications.count, 1)
                        )
                    )
                    .tint(.green)

                    Text(
                        "\(takenMedications.count) of \(appData.medications.count) medications taken"
                    )
                    .foregroundColor(.gray)
                    .font(.caption)

                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(15)

                Text("Today's Medications")
                    .font(.title2)
                    .bold()

                List {

                    ForEach(appData.medications) { medication in

                        HStack {

                            VStack(alignment: .leading) {

                                Text(medication.name)
                                    .font(.headline)

                                Text(medication.dosage)
                                    .foregroundColor(.gray)

                                Text(
                                    "\(medication.timesPerDay)x daily"
                                )
                                .font(.caption)
                                .foregroundColor(.blue)
                            }

                            Spacer()

                            Button {

                                if takenMedications.contains(
                                    medication.name
                                ) {

                                    takenMedications.remove(
                                        medication.name
                                    )

                                } else {

                                    takenMedications.insert(
                                        medication.name
                                    )
                                }

                            } label: {

                                Image(
                                    systemName:
                                        takenMedications.contains(
                                            medication.name
                                        )
                                        ? "checkmark.circle.fill"
                                        : "circle"
                                )
                                .foregroundColor(
                                    takenMedications.contains(
                                        medication.name
                                    )
                                    ? .green
                                    : .gray
                                )
                            }
                        }
                    }
                }
            }
            .padding()
            .navigationTitle("Home")

            .toolbar {

                ToolbarItem(
                    placement: .topBarTrailing
                ) {

                    NavigationLink {

                        NotificationsView()

                    } label: {

                        Image(systemName: "bell.fill")
                            .foregroundColor(.blue)
                    }
                }
            }
        }
        
        NavigationLink {

            HistoryView()

        } label: {

            Text("View Medication History")
                .frame(maxWidth: .infinity)
                .padding()
                .background(.blue)
                .foregroundColor(.white)
                .cornerRadius(15)
        }
    }
}

#Preview {

    HomeView()
        .environmentObject(AppData())
}
