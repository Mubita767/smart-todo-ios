import SwiftUI

// MARK: - Task Detail View
// Shows full task details with edit capability

struct TaskDetailView: View {
    @State var task: Task
    @EnvironmentObject var taskStore: TaskStore
    @State private var isEditing = false

    var body: some View {
        Form {
            Section("Task Details") {
                TextField("Title", text: $task.title)
                    .font(.headline)

                DatePicker("Due Date", selection: $task.dueDate, displayedComponents: [.date])

                Picker("Priority", selection: $task.priority) {
                    ForEach(PriorityLevel.allCases, id: \.self) { level in
                        Text(level.rawValue).tag(level)
                    }
                }
            }

            Section("Notes") {
                TextEditor(text: $task.notes)
                    .frame(minHeight: 100)
            }

            Section {
                Toggle("Completed", isOn: $task.isCompleted)
            }
        }
        .navigationTitle("Edit Task")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    taskStore.updateTask(task)
                }
            }
        }
    }
}
