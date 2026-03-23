import SwiftUI

struct AddTodoView: View {
    @Environment(\.dismiss) private var dismiss
    var store: TodoStore
    @State private var title = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("What needs to be done?", text: $title)
                    .accessibilityIdentifier("newTodoField")
            }
            .navigationTitle("New Todo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .accessibilityIdentifier("cancelButton")
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !trimmed.isEmpty else { return }
                        store.add(trimmed)
                        dismiss()
                    }
                    .accessibilityIdentifier("addButton")
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}
