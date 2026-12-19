import Foundation

@main
enum ProjectOrderChecks {
    @MainActor
    static func main() {
        let a = UUID(), b = UUID(), c = UUID()
        let model = ProjectOrder([
            .init(id: a, name: "Same", priority: false),
            .init(id: b, name: "Same", priority: true),
            .init(id: c, name: "Last", priority: false)
        ])
        let undo = UndoManager()
        undo.groupsByEvent = false
        precondition(!model.move(nil, .up, undo: undo))
        precondition(!model.move(UUID(), .up, undo: undo))
        precondition(!model.move(a, .up, undo: undo))
        precondition(!model.move(c, .down, undo: undo))
        precondition(!undo.canUndo && model.selection == nil)
        undo.beginUndoGrouping()
        precondition(model.move(b, .up, undo: undo))
        undo.endUndoGrouping()
        precondition(model.projects.map(\.id) == [b, a, c] && model.selection == b)
        precondition(!model.canMove(b, .up) && model.canMove(b, .down))
        model.selection = c
        undo.undo()
        precondition(model.projects.map(\.id) == [a, b, c] && model.selection == b)
        precondition(undo.canRedo)
        undo.redo()
        precondition(model.projects.map(\.id) == [b, a, c] && model.selection == b)
        precondition(model.projects.first?.priority == true)
        precondition(undo.canUndo && !undo.canRedo)
        undo.undo()
        precondition(model.projects.map(\.id) == [a, b, c] && model.selection == b)
        undo.redo()
        precondition(model.projects.map(\.id) == [b, a, c] && model.selection == b)
        precondition(model.move(a, .down, undo: nil))
        precondition(model.projects.map(\.id) == [b, c, a] && model.selection == a)
        print("Project order, selection, boundaries, undo and redo passed")
    }
}
