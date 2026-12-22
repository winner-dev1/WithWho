import SwiftUI

/// Items that have been marked returned, with the date each came back.
struct HistoryView: View {
    @EnvironmentObject private var store: ItemStore

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()
                if store.returnedItems.isEmpty {
                    EmptyStateView(
                        systemImage: "clock.arrow.circlepath",
                        title: "No returns yet",
                        message: "When something comes back, tap Mark returned and it will appear here with the date."
                    )
                } else {
                    List {
                        ForEach(store.returnedItems) { item in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(item.name)
                                    .font(.title3.weight(.semibold))
                                    .foregroundColor(Theme.textPrimary)
                                Label(item.borrowerName, systemImage: "person.fill")
                                    .font(.body)
                                    .foregroundColor(Theme.textSecondary)
                                if let returnedDate = item.returnedDate {
                                    Label("Returned \(returnedDate.formatted(date: .abbreviated, time: .omitted))", systemImage: "checkmark.circle.fill")
                                        .font(.subheadline)
                                        .foregroundStyle(Theme.returned)
                                }
                            }
                            .padding(.vertical, 6)
                            .listRowBackground(Theme.card)
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive) {
                                    store.delete(item)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("History")
        }
        .navigationViewStyle(.stack)
    }
}

struct HistoryView_Previews: PreviewProvider {
    static var previews: some View {
        HistoryView()
            .environmentObject(ItemStore(previewItems: SampleData.returnedItems))
    }
}
