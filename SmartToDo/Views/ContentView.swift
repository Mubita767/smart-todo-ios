import SwiftUI

// MARK: - Content View
// Main task list view with navigation

struct ContentView: View {
    @EnvironmentObject var taskStore: TaskStore
    @State private var showingAddTask = false

    var body: some View {
        NavigationStack {
            TaskListView()
                .navigationTitle("My Tasks")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: { showingAddTask = true }) {
                            Image(systemName: "plus")
                        }
                    }
                }
                .sheet(isPresented: $showingAddTask) {
                    AddTaskView()
                }
        }
    }
}
