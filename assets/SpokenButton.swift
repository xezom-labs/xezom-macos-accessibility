import SwiftUI

/// A native button whose visible title is also its first spoken input label.
/// Supply localized alternatives when people use another name for the same action.
struct SpokenButton: View {
    let title: LocalizedStringKey
    let alternatives: [LocalizedStringKey]
    let action: () -> Void

    init(_ title: LocalizedStringKey, alternatives: [LocalizedStringKey] = [],
         action: @escaping () -> Void) {
        self.title = title
        self.alternatives = alternatives
        self.action = action
    }

    var body: some View {
        Button(title, action: action)
            .accessibilityInputLabels([title] + alternatives)
    }
}
