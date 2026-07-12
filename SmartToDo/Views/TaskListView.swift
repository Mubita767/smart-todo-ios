import SwiftUI

// MARK: - Task List View
// Displays all tasks grouped by completion status

struct TaskListView: View {
    @EnvironmentObject var taskStore: TaskStore

    var activeTasks: [Task] {
        taskStore.tasks.filter { !$0.isCompleted }
    }

    var completedTasks: [Task] {
        taskStore.tasks.filter { $0.isCompleted }
    }

    var body: some View {
        List {
            if !activeTasks.isEmpty {
                Section("Active Tasks") {
                    ForEach(activeTasks) { task in
                        NavigationLink(destination: TaskDetailView(task: task)) {
                            TaskRowView(task: task)
                        }
                    }
                    .onDelete(perform: deleteTasks)
                }
            }

            if !completedTasks.isEmpty {
                Section("Completed") {
                    ForEach(completedTasks) { task in
                        TaskRowView(task: task)
                            .opacity(0.6)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .overlay {
            if taskStore.tasks.isEmpty {
                ContentUnavailableView("No Tasks", systemImage: "checkmark.circle")
            }
        }
    }

    private func deleteTasks(at offsets: IndexSet) {
        for index in offsets {
            let task = activeTasks[index]
            taskStore.deleteTask(task)
        }
    }
}
