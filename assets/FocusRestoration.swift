import AppKit

/// Call from the sheet completion handler if normal restoration failed.
/// Pass a surviving keyboard target, such as the field that opened the sheet.
/// A text field uses the window's field editor as its actual first responder.
@MainActor
@discardableResult
func restoreEditingFocus(to field: NSTextField, in window: NSWindow) -> Bool {
    guard field.window === window, window.isKeyWindow, window.attachedSheet == nil,
          !field.isHiddenOrHasHiddenAncestor, field.isEnabled, field.isEditable,
          field.acceptsFirstResponder, window.makeFirstResponder(field) else {
        return false
    }
    if window.firstResponder === field { return true }
    guard let editor = field.currentEditor() else { return false }
    return window.firstResponder === editor
}
