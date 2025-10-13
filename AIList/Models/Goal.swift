import Foundation
import SwiftData

/// SwiftData model representing a user goal.
/// Contains a title, completion state, and a list of related tasks.

@Model
class Goal {
    var name: String
    var isCompleted: Bool = false
    
    @Relationship(deleteRule: .cascade, inverse: \Tasks.goal)
    var tasks: [Tasks]
    
    init(name: String) {
        self.name = name
        self.tasks = []
    }
    
    static let sampleData = [
        Goal(name: "1.0 in Operations Research"),
        Goal(name: "Marathon laufen"),
        Goal(name: "Batzmann besteigen"),
        Goal(name: "100kg Bankdrücken"),
        Goal(name: "Gesünder leben"),
    ]
    
    private func addTask(task: Tasks) {
        self.tasks.append(task)
    }
}
