import SwiftUI

// Smart ToDo List App
// Author: Mupo Mubita <mubitamupo@outlook.com>
// GitHub: https://github.com/Mubita767

@main
struct SmartToDoApp: App {
    @StateObject private var taskStore = TaskStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(taskStore)
        }
    }
}
