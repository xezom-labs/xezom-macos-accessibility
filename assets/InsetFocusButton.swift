import AppKit

/// For a custom NSButton whose artwork is inset from its bounds.
/// Keep the standard button behavior and AppKit's keyboard focus drawing.
final class InsetFocusButton: NSButton {
    var artworkInset: CGFloat = 4 {
        didSet {
            if artworkInset != oldValue { noteFocusRingMaskChanged() }
        }
    }

    override var focusRingMaskBounds: NSRect {
        let inset = max(0, min(artworkInset, min(bounds.width, bounds.height) / 2))
        let rect = bounds.insetBy(dx: inset, dy: inset)
        return rect.isEmpty ? bounds : rect
    }

    override func drawFocusRingMask() {
        let rect = focusRingMaskBounds
        guard !rect.isEmpty else { return }
        NSBezierPath(roundedRect: rect, xRadius: 6, yRadius: 6).fill()
    }
}
