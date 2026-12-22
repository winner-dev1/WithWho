import SwiftUI

/// Form for adding a new lent item or editing an existing one.
struct ItemFormView: View {
    let existingItem: LentItem?

    @EnvironmentObject private var store: ItemStore
    @Environment(\.dismiss) private var dismiss

    @State private var name: String
    @State private var borrowerName: String
    @State private var notes: String
    @State private var hasReturnDate: Bool
    @State private var returnDate: Date
    @State private var showingDeleteConfirmation = false

    init(existingItem: LentItem?) {
        self.existingItem = existingItem
        _name = State(initialValue: existingItem?.name ?? "")
        _borrowerName = State(initialValue: existingItem?.borrowerName ?? "")
        _notes = State(initialValue: existingItem?.notes ?? "")
        _hasReturnDate = State(initialValue: existingItem?.returnDate != nil)
        _returnDate = State(initialValue: existingItem?.returnDate ?? ItemFormView.defaultReturnDate)
    }

    /// One week from today, used as the starting point for the date picker.
    private static var defaultReturnDate: Date {
        let today = Calendar.current.startOfDay(for: Date())
        return Calendar.current.date(byAdding: .day, value: 7, to: today) ?? today
    }

    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !borrowerName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationView {
            Form {
                Section("Item") {
                    TextField("e.g. Power drill", text: $name)
                        .font(.title3)
                }

                Section("Borrowed by") {
                    TextField("e.g. Sam", text: $borrowerName)
                        .font(.title3)
                }

                Section {
                    Toggle("Set a return date", isOn: $hasReturnDate)
                    if hasReturnDate {
                        DatePicker("Return by", selection: $returnDate, displayedComponents: .date)
                    }
                } footer: {
                    Text("If you set a date, WithWho will remind you on that day.")
                }

                Section("Notes (optional)") {
                    TextEditor(text: $notes)
                        .frame(minHeight: 100)
                }

                if let existingItem {
                    Section {
                        if !existingItem.isReturned {
                            Button {
                                store.markReturned(existingItem)
                                dismiss()
                            } label: {
                                Label("Mark returned", systemImage: "checkmark.circle.fill")
                                    .font(.headline)
                                    .foregroundStyle(Theme.returned)
                            }
                        }
                        Button(role: .destructive) {
                            showingDeleteConfirmation = true
                        } label: {
                            Label("Delete item", systemImage: "trash")
                        }
                    }
                }
            }
            .navigationTitle(existingItem == nil ? "Add item" : "Edit item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        save()
                    }
                    .font(.body.weight(.semibold))
                    .disabled(!canSave)
                }
            }
            .alert("Delete this item?", isPresented: $showingDeleteConfirmation) {
                Button("Delete", role: .destructive) {
                    if let existingItem {
                        store.delete(existingItem)
                    }
                    dismiss()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("It will be removed from your lists. This can't be undone.")
            }
        }
        .navigationViewStyle(.stack)
    }

    private func save() {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedBorrower = borrowerName.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedNotes = notes.trimmingCharacters(in: .whitespacesAndNewlines)
        let savedReturnDate = hasReturnDate ? Calendar.current.startOfDay(for: returnDate) : nil

        if var item = existingItem {
            item.name = trimmedName
            item.borrowerName = trimmedBorrower
            item.notes = trimmedNotes
            item.returnDate = savedReturnDate
            store.update(item)
        } else {
            let item = LentItem(
                name: trimmedName,
                borrowerName: trimmedBorrower,
                notes: trimmedNotes,
                returnDate: savedReturnDate
            )
            store.add(item)
        }
        dismiss()
    }
}

struct ItemFormView_Previews: PreviewProvider {
    static var previews: some View {
        ItemFormView(existingItem: SampleData.activeItems[0])
            .environmentObject(ItemStore(previewItems: SampleData.activeItems))
    }
}
