import SwiftUI

/// Present with .sheet from the project list. The caller owns the saved name.
/// This example uses synchronous validation. Dismiss after success for async saves.
@available(macOS 12.0, *)
struct RenameSheet: View {
    @Environment(\.dismiss) private var dismiss
    @FocusState private var editingName: Bool
    @State private var draft: String
    @State private var attemptedRename = false

    private var trimmedName: String {
        draft.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var showError: Bool { attemptedRename && trimmedName.isEmpty }

    let onRename: (String) -> Void

    init(name: String, onRename: @escaping (String) -> Void) {
        _draft = State(initialValue: name)
        self.onRename = onRename
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Rename project").font(.headline).accessibilityAddTraits(.isHeader)
            Form {
                TextField("Project name", text: $draft)
                    .focused($editingName)
                    .accessibilityHint(showError ? Text("Enter a project name.") : Text(""))
            }
            if showError {
                Label("Enter a project name.", systemImage: "exclamationmark.circle")
                    .fixedSize(horizontal: false, vertical: true)
            }
            HStack {
                Spacer()
                Button("Cancel", role: .cancel) { dismiss() }
                    .keyboardShortcut(.cancelAction)
                Button("Rename") {
                    let name = trimmedName
                    guard !name.isEmpty else {
                        attemptedRename = true
                        editingName = true
                        return
                    }
                    onRename(name)
                    dismiss()
                }
                .keyboardShortcut(.defaultAction)
            }
        }
        .padding()
        .frame(minWidth: 320)
        .onAppear { editingName = true }
    }
}
