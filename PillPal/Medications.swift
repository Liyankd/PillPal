import Foundation

// Codable = this struct can be turned into JSON (Encodable)
// and created back from JSON (Decodable).
struct Medication: Identifiable, Codable {

    // CHANGED: "let" -> "var" so the id can be read back from JSON too
    var id = UUID()

    var name: String

    var dosage: String

    var timesPerDay: Int

    var selectedDays: [String]

    var reminderDelay: String
}

// NEW: one line in the medication history.
// Every time a dose is ticked on the Home screen, one of these is saved.
struct HistoryEntry: Identifiable, Codable {

    var id = UUID()

    var medicationName: String

    var date: Date

    var wasTaken: Bool
}
