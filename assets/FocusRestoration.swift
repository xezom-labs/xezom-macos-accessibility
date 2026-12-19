import AppKit

/// Call from the sheet completion handler if normal restoration failed.
/// Pass a surviving keyboard target, such as the field that opened the sheet.
/// A text field uses the window's field editor as its actual first responder.
@MainActor
@discardableResult
func restoreEditingFocus(to field: NSTextField, in window: NSWindow) -> Bool {
    guard field.window === window, window.isKeyWindow, window.attachedSheet == nil,
          !field.isHiddenOrHasHiddenAncestor, field.isEnabled, field.isEditable,
          field.acceptsFirstResponder else { return false }

    func isEditingTarget() -> Bool {
        if window.firstResponder === field { return true }
        guard let editor = field.currentEditor() else { return false }
        return window.firstResponder === editor
    }

    if isEditingTarget() { return true }
    // Dismissal may finish after someone has already chosen a new target.
    guard window.firstResponder == nil || window.firstResponder === window else { return false }
    return window.makeFirstResponder(field) && isEditingTarget()
}
