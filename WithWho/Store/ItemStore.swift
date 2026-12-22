import Foundation
import Combine

/// Holds every lent item and saves them as JSON in Application Support.
final class ItemStore: ObservableObject {
    @Published private(set) var items: [LentItem] = []

    /// nil for preview stores, so previews never write to disk.
    private let fileURL: URL?

    /// Items still with a borrower. Overdue first, then by return date.
    var activeItems: [LentItem] {
        items.filter { !$0.isReturned }.sorted { lhs, rhs in
            if lhs.isOverdue != rhs.isOverdue { return lhs.isOverdue }
            switch (lhs.returnDate, rhs.returnDate) {
            case let (l?, r?): return l < r
            case (_?, nil): return true
            case (nil, _?): return false
            case (nil, nil): return lhs.lentDate < rhs.lentDate
            }
        }
    }

    /// Returned items, most recently returned first.
    var returnedItems: [LentItem] {
        items.filter { $0.isReturned }.sorted {
            ($0.returnedDate ?? .distantPast) > ($1.returnedDate ?? .distantPast)
        }
    }

    init(fileURL: URL? = ItemStore.defaultFileURL) {
        self.fileURL = fileURL
        load()
    }

    /// Preview-only initializer. Does not touch disk.
    init(previewItems: [LentItem]) {
        self.fileURL = nil
        self.items = previewItems
    }

    static var defaultFileURL: URL? {
        guard let folder = try? FileManager.default.url(
            for: .applicationSupportDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        ) else { return nil }
        return folder.appendingPathComponent("lent-items.json")
    }

    func add(_ item: LentItem) {
        items.append(item)
        persist()
        ReminderScheduler.scheduleReminder(for: item)
    }

    func update(_ item: LentItem) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[index] = item
        persist()
        ReminderScheduler.cancelReminder(for: item.id)
        ReminderScheduler.scheduleReminder(for: item)
    }

    func markReturned(_ item: LentItem) {
        var updated = item
        updated.returnedDate = Date()
        update(updated)
    }

    func delete(_ item: LentItem) {
        items.removeAll { $0.id == item.id }
        persist()
        ReminderScheduler.cancelReminder(for: item.id)
    }

    private func persist() {
        guard let fileURL else { return }
        do {
            let data = try JSONEncoder().encode(items)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("WithWho: failed to save items: \(error)")
        }
    }

    private func load() {
        guard let fileURL, let data = try? Data(contentsOf: fileURL) else { return }
        items = (try? JSONDecoder().decode([LentItem].self, from: data)) ?? []
    }
}
