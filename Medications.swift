import Foundation

struct Medication: Identifiable {

    let id = UUID()

    var name: String

    var dosage: String

    var timesPerDay: Int

    var selectedDays: [String]

    var reminderDelay: String
}
