import SwiftUI

// MARK: - Add Task View
// Modal sheet for creating new tasks

struct AddTaskView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var taskStore: TaskStore

    @State private var title = ""
    @State private var dueDate = Date()
    @State private var priority: PriorityLevel = .medium
    @State private var notes = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Task Info") {
                    TextField("Task title", text: $title)
                    DatePicker("Due Date", selection: $dueDate, displayedComponents: [.date])
                    Picker("Priority", selection: $priority) {
                        ForEach(PriorityLevel.allCases, id: \.self) { level in
                            Text(level.rawValue).tag(level)
                        }
                    }
                }

                Section("Notes") {
                    TextEditor(text: $notes)
                        .frame(minHeight: 80)
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let task = Task(title: title, dueDate: dueDate, priority: priority, notes: notes)
                        taskStore.addTask(task)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}
