import Foundation
import UserNotifications

/// Schedules and cancels the local reminder for an item's return date.
enum ReminderScheduler {
    /// Hour of the day (24-hour clock) when the reminder fires.
    static let reminderHour = 9

    /// Schedules a reminder for an active item with a return date.
    /// Asks for notification permission the first time this is needed.
    static func scheduleReminder(for item: LentItem) {
        guard item.returnDate != nil, !item.isReturned else { return }
        let center = UNUserNotificationCenter.current()
        center.getNotificationSettings { settings in
            switch settings.authorizationStatus {
            case .notDetermined:
                center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
                    if granted {
                        ReminderScheduler.addRequest(for: item)
                    }
                }
            case .authorized, .provisional, .ephemeral:
                ReminderScheduler.addRequest(for: item)
            default:
                break
            }
        }
    }

    static func cancelReminder(for id: UUID) {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [id.uuidString])
    }

    private static func addRequest(for item: LentItem) {
        guard let returnDate = item.returnDate else { return }
        var components = Calendar.current.dateComponents([.year, .month, .day], from: returnDate)
        components.hour = reminderHour
        components.minute = 0
        // Skip reminders whose time has already passed.
        guard let fireDate = Calendar.current.date(from: components), fireDate > Date() else { return }

        let content = UNMutableNotificationContent()
        content.title = "Time to ask for your \(item.name) back"
        content.body = "\(item.borrowerName) has had it since \(item.lentDate.formatted(date: .abbreviated, time: .omitted))."
        content.sound = .default

        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        let request = UNNotificationRequest(identifier: item.id.uuidString, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }
}
