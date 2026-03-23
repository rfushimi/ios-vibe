import SwiftUI

@main
struct VibeTodoApp: App {
    @State private var store = TodoStore()

    var body: some Scene {
        WindowGroup {
            TodoListView(store: store)
        }
    }
}
