import SwiftUI

/// The main screen: items currently out, with overdue ones flagged at the top.
struct LentOutView: View {
    @EnvironmentObject private var store: ItemStore
    @State private var showingAddForm = false
    @State private var editingItem: LentItem?

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()
                if store.items.isEmpty {
                    EmptyStateView(
                        systemImage: "shippingbox",
                        title: "Welcome to WithWho",
                        message: "Keep track of what you lend out and who has it. Tap below to add the first item.",
                        actionTitle: "Add your first item",
                        action: { showingAddForm = true },
                        image: Theme.logo
                    )
                } else if store.activeItems.isEmpty {
                    EmptyStateView(
                        systemImage: "checkmark.seal.fill",
                        title: "Everything is back home",
                        message: "Nothing is lent out right now. Returned items are in History."
                    )
                } else {
                    itemList
                }
            }
            .navigationTitle("Lent out")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddForm = true
                    } label: {
                        Label("Add item", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddForm) {
                ItemFormView(existingItem: nil)
                    .environmentObject(store)
            }
            .sheet(item: $editingItem) { item in
                ItemFormView(existingItem: item)
                    .environmentObject(store)
            }
        }
        .navigationViewStyle(.stack)
    }

    private var itemList: some View {
        List {
            Section {
                summaryRow
                    .listRowBackground(Theme.card)
            }

            Section {
                ForEach(store.activeItems) { item in
                    Button {
                        editingItem = item
                    } label: {
                        ItemCardView(item: item)
                    }
                    .buttonStyle(.plain)
                    .listRowBackground(Theme.card)
                    .swipeActions(edge: .leading, allowsFullSwipe: false) {
                        Button {
                            store.markReturned(item)
                        } label: {
                            Label("Mark returned", systemImage: "checkmark.circle.fill")
                        }
                        .tint(Theme.returned)
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            store.delete(item)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
    }

    private var summaryRow: some View {
        let overdueCount = store.activeItems.filter { $0.isOverdue }.count
        return HStack(spacing: 12) {
            SummaryTile(value: store.activeItems.count, title: "Out", color: Theme.accent)
            SummaryTile(value: overdueCount, title: "Overdue", color: overdueCount > 0 ? Theme.overdue : .secondary)
        }
        .padding(.vertical, 4)
    }
}

/// A compact count shown at the top of the Lent out list.
private struct SummaryTile: View {
    let value: Int
    let title: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(color)
            Text(title)
                .font(.subheadline.weight(.medium))
                .foregroundColor(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}

struct LentOutView_Previews: PreviewProvider {
    static var previews: some View {
        LentOutView()
            .environmentObject(ItemStore(previewItems: SampleData.activeItems))
    }
}
