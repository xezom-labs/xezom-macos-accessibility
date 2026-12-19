# Keyboard navigation and focus

For styled controls, check the [visible focus indicator](focus-indicators.md) alongside keyboard behavior.

Map the first useful control, traversal order, default action and dismissal path. Try Tab and Shift-Tab in the current keyboard configuration. Record whether Keyboard navigation or Full Keyboard Access is enabled when it affects the result. Check arrow keys within lists, Space on buttons, Return while editing and Escape during cancellation. Preserve standard text editing shortcuts.

In SwiftUI, use a distinct focus value for each field with [FocusState](https://developer.apple.com/documentation/swiftui/focusstate). Bind the field before setting its value. When a sheet closes, first check the system’s restoration. If the initiating control disappeared, choose a logical surviving neighbor. Avoid delayed focus changes that override the next keystroke.

In AppKit, check the key view loop and the window’s first responder. A text field can share a field editor. [makeFirstResponder](https://developer.apple.com/documentation/appkit/nswindow/makefirstresponder%28_%3A%29) may succeed with the window itself as responder. [FocusRestoration.swift](../assets/FocusRestoration.swift) checks the field or its editor. Use it only for a known missing restoration after dismissal. Leave valid new focus alone. Test both a missing responder and a second field already being edited. The helper only attempts a change when the first responder is missing or the window itself.

Try opening a sheet, editing, cancelling, reopening and saving. Verify the next keystroke reaches the intended control after each transition. Check VoiceOver focus separately.
