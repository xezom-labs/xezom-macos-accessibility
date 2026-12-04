# Visible keyboard focus

When styling a control, ask how someone can tell where the next keystroke will go. Keyboard focus, selection, hover, the VoiceOver cursor and Full Keyboard Access highlighting can differ. A selected sidebar row may stay highlighted while the search field receives typing.

## Preserve native behavior

- Keep a native SwiftUI Button, Toggle or TextField when changing its appearance. Try its standard style first. Remove unnecessary focus suppression, clipping and overlays before adding any decoration. Avoid adding a second focusable wrapper around a control.
- For a genuinely custom SwiftUI target, tie any extra outline to that target’s actual focus state. Use a shape or thickness change as well as color. Keep it inside the visible area or reserve space for the outer edge. A border alone cannot provide keyboard operation, role or actions.
- In AppKit, keep the standard ring for standard geometry. For custom artwork, use the view’s local coordinates for [focusRingMaskBounds](https://developer.apple.com/documentation/appkit/nsview/focusringmaskbounds) and fill the same shape in [drawFocusRingMask](https://developer.apple.com/documentation/appkit/nsview/drawfocusringmask%28%29). AppKit draws the ring. Call [noteFocusRingMaskChanged](https://developer.apple.com/documentation/appkit/nsview/notefocusringmaskchanged%28%29) when the mask changes. Adapt [InsetFocusButton.swift](../assets/InsetFocusButton.swift) to the artwork and retain a ring-enabled focus style.

## Verify the edges

Use [keyboard navigation](keyboard-navigation.md) in both directions. With the pointer elsewhere, follow the ring at the first and last control, along a scroll boundary and after resizing. Confirm the indicated control receives the next action. Move focus away and check for a stale outline. Repeat in light and dark appearances and with Increase Contrast when available. Record the settings used. Inspect the actual rendered outline because a focused property alone cannot show clipping or contrast.
