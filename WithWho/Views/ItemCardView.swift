import SwiftUI

/// One row in the Lent out list: name, borrower, return date, and an overdue badge.
struct ItemCardView: View {
    let item: LentItem

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                Text(item.name)
                    .font(.title3.weight(.semibold))
                    .foregroundColor(Theme.textPrimary)
                Spacer()
                statusBadge
            }

            Label(item.borrowerName, systemImage: "person.fill")
                .font(.body)
                .foregroundColor(Theme.textSecondary)

            if let returnDate = item.returnDate {
                Label(returnText(for: returnDate), systemImage: item.isOverdue ? "exclamationmark.circle.fill" : "calendar")
                    .font(.subheadline)
                    .foregroundStyle(item.isOverdue ? Theme.overdue : Color.secondary)
            } else {
                Label("No return date set", systemImage: "calendar.badge.minus")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 6)
    }

    @ViewBuilder
    private var statusBadge: some View {
        if item.isOverdue {
            badge("Overdue", color: Theme.overdue)
        } else if item.isDueToday {
            badge("Due today", color: Theme.dueSoon)
        }
    }

    private func badge(_ text: String, color: Color) -> some View {
        Text(text)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(color.opacity(0.15))
            .foregroundStyle(color)
            .clipShape(Capsule())
    }

    private func returnText(for date: Date) -> String {
        let formatted = date.formatted(date: .abbreviated, time: .omitted)
        return item.isOverdue ? "Was due \(formatted)" : "Return by \(formatted)"
    }
}

struct ItemCardView_Previews: PreviewProvider {
    static var previews: some View {
        List {
            ForEach(SampleData.activeItems) { ItemCardView(item: $0) }
        }
    }
}
