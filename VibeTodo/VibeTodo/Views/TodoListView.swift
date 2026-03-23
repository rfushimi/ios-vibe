import SwiftUI

struct TodoListView: View {
    var store: TodoStore
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            Group {
                if store.items.isEmpty {
                    ContentUnavailableView(
                        "No Todos",
                        systemImage: "checklist",
                        description: Text("Tap + to add your first todo")
                    )
                } else {
                    List {
                        ForEach(store.items) { item in
                            HStack {
                                Button {
                                    store.toggle(item)
                                } label: {
                                    Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(item.isCompleted ? .green : .secondary)
                                        .font(.title3)
                                }
                                .buttonStyle(.plain)
                                .accessibilityIdentifier("toggle_\(item.id)")

                                Text(item.title)
                                    .strikethrough(item.isCompleted)
                                    .foregroundStyle(item.isCompleted ? .secondary : .primary)
                            }
                        }
                        .onDelete { offsets in
                            store.delete(at: offsets)
                        }
                    }
                }
            }
            .navigationTitle("VibeTodo")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityIdentifier("addTodoButton")
                }
            }
            .sheet(isPresented: $showingAdd) {
                AddTodoView(store: store)
            }
        }
    }
}
