import AppKit

/// Insert the returned stack in the form and keep the field for validation.
/// Pass a localized, visible title such as String(localized: "Project name").
@MainActor
func makeLabeledTextField(title: String) -> (view: NSStackView, field: NSTextField) {
    let label = NSTextField(labelWithString: title)
    let field = NSTextField(string: "")
    field.setAccessibilityTitleUIElement(label)
    label.setAccessibilityServesAsTitleForUIElements([field])
    let stack = NSStackView(views: [label, field])
    stack.orientation = .vertical
    stack.alignment = .leading
    field.widthAnchor.constraint(equalTo: stack.widthAnchor).isActive = true
    return (stack, field)
}
