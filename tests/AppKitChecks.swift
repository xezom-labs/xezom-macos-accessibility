import AppKit

// Exercise the restoration policy without activating a window or changing preferences.
@MainActor
private final class TestWindow: NSWindow {
    var simulateKey = false
    override var isKeyWindow: Bool { simulateKey }
}

@main
enum AppKitChecks {
    @MainActor
    static func main() {
        _ = NSApplication.shared
        let target = makeLabeledTextField(title: "Project name")
        let other = makeLabeledTextField(title: "Description")
        let window = TestWindow(contentRect: NSRect(x: 0, y: 0, width: 360, height: 180),
                                styleMask: .borderless, backing: .buffered, defer: false)
        let form = NSStackView(views: [target.view, other.view])
        form.orientation = .vertical
        window.contentView = form
        window.layoutIfNeeded()
        let field = target.field
        let label = field.accessibilityTitleUIElement() as? NSTextField
        precondition(label?.stringValue == "Project name")
        precondition((label?.accessibilityServesAsTitleForUIElements()?.first as? NSTextField) === field)
        precondition(field.isEditable && field.acceptsFirstResponder)
        precondition(!restoreEditingFocus(to: field, in: window))

        window.simulateKey = true
        field.isEnabled = false
        precondition(!restoreEditingFocus(to: field, in: window))
        field.isEnabled = true
        target.view.isHidden = true
        precondition(!restoreEditingFocus(to: field, in: window))
        target.view.isHidden = false
        precondition(window.makeFirstResponder(nil))
        precondition(restoreEditingFocus(to: field, in: window), "Restore a lost responder")
        precondition(restoreEditingFocus(to: field, in: window), "Preserve an existing editor")
        precondition(window.makeFirstResponder(other.field))
        precondition(!restoreEditingFocus(to: field, in: window), "Leave another editor active")
        precondition(window.firstResponder === other.field.currentEditor() || window.firstResponder === other.field)

        let button = InsetFocusButton(frame: NSRect(x: 0, y: 0, width: 120, height: 40))
        button.artworkInset = 6
        precondition(button.focusRingMaskBounds == button.bounds.insetBy(dx: 6, dy: 6))
        button.artworkInset = -1
        precondition(button.focusRingMaskBounds == button.bounds)
        button.artworkInset = 100
        precondition(button.focusRingMaskBounds == button.bounds)
        print("AppKit title association, simulated focus restoration and mask bounds passed")
    }
}
