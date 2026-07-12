import Foundation
import Combine

// MARK: - Task Store
// Observable data store for task management

protocol TaskManageable {
    func addTask(_ task: Task)
    func deleteTask(_ task: Task)
    func updateTask(_ task: Task)
    func toggleTaskCompletion(_ task: Task)
    func tasksFiltered(by priority: PriorityLevel?) -> [Task]
}

class TaskStore: ObservableObject, TaskManageable {
    @Published var tasks: [Task] = []
    @Published var filterPriority: PriorityLevel? = nil

    init() {
        loadSampleData()
    }

    func addTask(_ task: Task) {
        tasks.append(task)
        sortTasks()
    }

    func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
    }

    func updateTask(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
        }
    }

    func toggleTaskCompletion(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].toggleComplete()
        }
    }

    func tasksFiltered(by priority: PriorityLevel?) -> [Task] {
        guard let priority = priority else { return tasks }
        return tasks.filter { $0.priority == priority }
    }

    private func sortTasks() {
        tasks.sort { !$0.isCompleted && $1.isCompleted }
    }

    private func loadSampleData() {
        tasks = [
            Task(title: "Complete graduation proposal", dueDate: Date().addingTimeInterval(86400), priority: .high),
            Task(title: "Review ML chapter 4", dueDate: Date().addingTimeInterval(172800), priority: .medium),
            Task(title: "Submit unit assignment", dueDate: Date().addingTimeInterval(259200), priority: .high),
            Task(title: "Schedule advisor meeting", dueDate: Date().addingTimeInterval(432000), priority: .low)
        ]
    }
}
