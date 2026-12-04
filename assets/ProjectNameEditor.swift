import SwiftUI

/// Keep the editable value separate from the field name. A persistent error
/// can be revisited after a transient announcement or a braille display pan.
@available(macOS 12.0, *)
struct ProjectNameEditor: View {
    @Binding var draft: String
    let nameError: LocalizedStringKey?

    var body: some View {
        Form {
            TextField("Project name", text: $draft)
                .accessibilityHint(nameError.map { Text($0) } ?? Text(""))
            if let nameError {
                Text(nameError)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
