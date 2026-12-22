import Foundation

/// An item the user has lent out to someone.
struct LentItem: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var borrowerName: String
    var notes: String
    var lentDate: Date
    var returnDate: Date?
    var returnedDate: Date?

    init(
        id: UUID = UUID(),
        name: String,
        borrowerName: String,
        notes: String = "",
        lentDate: Date = Date(),
        returnDate: Date? = nil,
        returnedDate: Date? = nil
    ) {
        self.id = id
        self.name = name
        self.borrowerName = borrowerName
        self.notes = notes
        self.lentDate = lentDate
        self.returnDate = returnDate
        self.returnedDate = returnedDate
    }

    var isReturned: Bool {
        returnedDate != nil
    }

    /// True when the return date has passed and the item is still out.
    var isOverdue: Bool {
        guard !isReturned, let returnDate else { return false }
        return returnDate < Calendar.current.startOfDay(for: Date())
    }

    /// True when the return date is today and the item is still out.
    var isDueToday: Bool {
        guard !isReturned, let returnDate else { return false }
        return Calendar.current.isDateInToday(returnDate)
    }
}
