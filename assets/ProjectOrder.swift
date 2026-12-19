import SwiftUI

/// One window and a fixed collection. For shared documents, keep selection per window.
@MainActor
final class ProjectOrder: ObservableObject {
    struct Project: Identifiable {
        let id: UUID
        let name: String
        let priority: Bool
    }

    enum Direction: Int {
        case up = -1, down = 1
        var inverse: Self { self == .up ? .down : .up }
    }

    @Published private(set) var projects: [Project]
    @Published var selection: UUID?

    init(_ projects: [Project]) {
        self.projects = projects
    }

    func canMove(_ id: UUID?, _ direction: Direction) -> Bool {
        guard let index = projects.firstIndex(where: { $0.id == id }) else { return false }
        return projects.indices.contains(index + direction.rawValue)
    }

    @discardableResult
    func move(_ id: UUID?, _ direction: Direction, undo: UndoManager?) -> Bool {
        guard let id, let index = projects.firstIndex(where: { $0.id == id }),
              canMove(id, direction) else { return false }
        projects.swapAt(index, index + direction.rawValue)
        selection = id
        // Use the window's main-thread undo manager. Older SDKs import the
        // handler without actor isolation. Register redo before undo returns.
        let inverse: @MainActor @Sendable (ProjectOrder) -> Void = { [weak undo] order in
            order.move(id, direction.inverse, undo: undo)
        }
        undo?.registerUndo(withTarget: self) { order in
            MainActor.assumeIsolated { inverse(order) }
        }
        undo?.setActionName(NSLocalizedString("Move Project", comment: "Undo menu item"))
        return true
    }
}

@available(macOS 12.0, *)
struct ProjectOrderView: View {
    @ObservedObject var order: ProjectOrder
    @Environment(\.undoManager) private var undo

    var body: some View {
        VStack(alignment: .leading) {
            Text("Project order").font(.headline)
            List(selection: $order.selection) {
                ForEach(order.projects) { project in
                    row(project).tag(project.id)
                }
            }
            .accessibilityLabel("Project order")
            .accessibilityRotor(Text("Priority projects"),
                                entries: order.projects.filter(\.priority), entryLabel: \.name)
            HStack {
                Button("Move Up") { order.move(order.selection, .up, undo: undo) }
                    .disabled(!order.canMove(order.selection, .up))
                    .accessibilityIdentifier("projects.up")
                Button("Move Down") { order.move(order.selection, .down, undo: undo) }
                    .disabled(!order.canMove(order.selection, .down))
                    .accessibilityIdentifier("projects.down")
            }
            if let index = order.projects.firstIndex(where: { $0.id == order.selection }) {
                Text("\(order.projects[index].name), position \(index + 1) of \(order.projects.count)")
                    .accessibilityIdentifier("projects.position")
            } else {
                Text("Select a project to move it.")
            }
        }
        .padding()
    }

    @ViewBuilder
    private func row(_ project: ProjectOrder.Project) -> some View {
        let title = project.priority ? Text("\(project.name) (priority)") : Text(verbatim: project.name)
        if #available(macOS 13.0, *) {
            title.accessibilityActions {
                if order.projects.first?.id != project.id {
                    Button("Move Up") { order.move(project.id, .up, undo: undo) }
                }
                if order.projects.last?.id != project.id {
                    Button("Move Down") { order.move(project.id, .down, undo: undo) }
                }
            }
        } else {
            // The selection and visible buttons work on macOS 12.
            title
        }
    }
}

#if DEBUG
@available(macOS 12.0, *)
struct ProjectOrderPreviews: PreviewProvider {
    static var previews: some View {
        Group {
            ProjectOrderView(order: sample()).frame(width: 420, height: 280)
            ProjectOrderView(order: sample())
                .environment(\.layoutDirection, .rightToLeft)
                .environment(\.font, .title2)
                .preferredColorScheme(.dark)
                .frame(width: 300, height: 340)
        }
    }

    private static func sample() -> ProjectOrder {
        let model = ProjectOrder([
            .init(id: UUID(), name: "Aurora", priority: false),
            .init(id: UUID(), name: "Borealis research and development", priority: true)
        ])
        model.selection = model.projects.last?.id
        return model
    }
}
#endif
