//
//  AppData.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI

class AppData: ObservableObject {

    @Published var userName = ""

    @Published var age = ""

    @Published var condition = ""

    @Published var email = ""

    @Published var caregiverEmail = ""

    // NEW: false = show the Welcome screen, true = show the tab bar.
    // Set to true by "Finish Setup" (new users) or "Sign In" (existing users).
    @Published var isSignedIn = false

    @Published var medications: [Medication] = []

    // NEW: the medication history. It is saved to a JSON file
    // so it is still there after the app is closed.
    @Published var history: [HistoryEntry] = []

    // NEW: runs once when AppData is created (when the app starts)
    init() {
        loadHistory()
    }

    // NEW: where the JSON file lives on the phone (the app's Documents folder)
    var historyFileURL: URL {
        URL.documentsDirectory.appendingPathComponent("history.json")
    }

    // NEW: [HistoryEntry] -> JSON -> file
    func saveHistory() {

        do {
            let data = try JSONEncoder().encode(history)
            try data.write(to: historyFileURL)
        } catch {
            print("Could not save history: \(error)")
        }
    }

    // NEW: file -> JSON -> [HistoryEntry]
    func loadHistory() {

        do {
            let data = try Data(contentsOf: historyFileURL)
            history = try JSONDecoder().decode([HistoryEntry].self, from: data)
        } catch {
            // The first time the app runs there is no file yet, so this is normal.
            print("No saved history yet")
        }
    }
}
