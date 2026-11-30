//
//  History.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI

struct HistoryView: View {

    // NEW: the history now comes from AppData (loaded from the JSON file)
    // instead of being typed in by hand.
    @EnvironmentObject var appData: AppData

    // Entries from today, newest first
    var todayEntries: [HistoryEntry] {
        return appData.history
            .filter { Calendar.current.isDateInToday($0.date) }
            .sorted { $0.date > $1.date }
    }

    // Entries from before today, newest first
    var earlierEntries: [HistoryEntry] {
        return appData.history
            .filter { !Calendar.current.isDateInToday($0.date) }
            .sorted { $0.date > $1.date }
    }

    var body: some View {

        List {

            if appData.history.isEmpty {

                Text("No history yet. Tick a medication on the Home screen and it will show up here.")
                    .foregroundColor(.gray)
            }

            if !todayEntries.isEmpty {

                Section("Today") {

                    ForEach(todayEntries) { entry in
                        historyRow(entry: entry)
                    }
                }
            }

            if !earlierEntries.isEmpty {

                Section("Earlier") {

                    ForEach(earlierEntries) { entry in
                        historyRow(entry: entry)
                    }
                }
            }
        }
        .navigationTitle("History")
    }

    // One row of the history list.
    // The icon is coloured, but the medication name stays easy to read.
    func historyRow(entry: HistoryEntry) -> some View {

        HStack(spacing: 14) {

            Image(systemName: entry.wasTaken ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.title2)
                .foregroundColor(entry.wasTaken ? .green : .red)

            VStack(alignment: .leading, spacing: 2) {

                Text(entry.medicationName)
                    .font(.headline)

                // e.g. "Taken • 30 Nov 2026 at 9:41 AM"
                Text("\(entry.wasTaken ? "Taken" : "Missed") • \(entry.date.formatted(date: .abbreviated, time: .shortened))")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        HistoryView()
            .environmentObject(AppData())
    }
}
