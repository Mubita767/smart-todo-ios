import SwiftUI

// MARK: - Task Row View
// Individual task row in the list

struct TaskRowView: View {
    let task: Task
    @EnvironmentObject var taskStore: TaskStore

    var body: some View {
        HStack {
            Button(action: { taskStore.toggleTaskCompletion(task) }) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(priorityColor)
                    .font(.title3)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.body)
                    .strikethrough(task.isCompleted)

                HStack {
                    Label(task.priority.rawValue, systemImage: "flag.fill")
                        .font(.caption)
                        .foregroundColor(priorityColor)

                    Text(task.dueDate, style: .date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(task.title), priority \(task.priority.rawValue), due \(task.dueDate.formatted())")
    }

    private var priorityColor: Color {
        switch task.priority {
        case .low: return .green
        case .medium: return .orange
        case .high: return .red
        }
    }
}
