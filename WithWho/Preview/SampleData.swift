import Foundation

/// Sample items for SwiftUI previews only. These are never loaded into the real store.
enum SampleData {
    private static func day(_ offset: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: offset, to: Date()) ?? Date()
    }

    static var activeItems: [LentItem] {
        [
            LentItem(name: "Power drill", borrowerName: "Sam", notes: "Bring the case back too.", lentDate: day(-10), returnDate: day(-2)),
            LentItem(name: "Cookbook", borrowerName: "Priya", lentDate: day(-3), returnDate: day(0)),
            LentItem(name: "Camping tent", borrowerName: "Jordan", lentDate: day(-5), returnDate: day(6)),
            LentItem(name: "Bike pump", borrowerName: "Alex", lentDate: day(-1))
        ]
    }

    static var returnedItems: [LentItem] {
        [
            LentItem(name: "Garden gloves", borrowerName: "Mia", lentDate: day(-14), returnDate: day(-7), returnedDate: day(-6))
        ]
    }
}
