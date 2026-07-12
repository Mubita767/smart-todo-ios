import Foundation

// MARK: - Task Model
// Defines the core data structure for todo items

enum PriorityLevel: String, CaseIterable, Comparable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"

    var color: String {
        switch self {
        case .low: return "green"
        case .medium: return "orange"
        case .high: return "red"
        }
    }

    static func < (lhs: PriorityLevel, rhs: PriorityLevel) -> Bool {
        let order: [PriorityLevel] = [.low, .medium, .high]
        guard let lhsIndex = order.firstIndex(of: lhs),
              let rhsIndex = order.firstIndex(of: rhs) else { return false }
        return lhsIndex < rhsIndex
    }
}

struct Task: Identifiable, Codable {
    let id: UUID
    var title: String
    var dueDate: Date
    var priority: PriorityLevel
    var isCompleted: Bool
    var notes: String

    init(id: UUID = UUID(), title: String, dueDate: Date, priority: PriorityLevel, isCompleted: Bool = false, notes: String = "") {
        self.id = id
        self.title = title
        self.dueDate = dueDate
        self.priority = priority
        self.isCompleted = isCompleted
        self.notes = notes
    }

    mutating func toggleComplete() {
        isCompleted.toggle()
    }
}
