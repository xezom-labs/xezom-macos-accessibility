# VoiceOver

For refreshable displays, follow the [braille reading and editing guide](braille.md).

Inspect a control before overriding its native label. A name identifies the control, a value conveys current content, and a hint can explain a surprising outcome. Avoid adding the role to the name when the system already supplies it. For an AppKit form, connect the visible label to the field as in [AccessibleTextField.swift](../assets/AccessibleTextField.swift). Check the name with both an empty and a populated field.

Group related static text when that makes a row easier to understand. Keep independently actionable children reachable. For a row containing a title, status and Rename button, navigate to Rename and verify which item it affects.

Keyboard focus and the VoiceOver cursor can differ. Use [AccessibilityFocusState](https://developer.apple.com/documentation/swiftui/accessibilityfocusstate) only when a meaningful context change requires an explicit move. Check availability against the deployment target. Prefer native announcements before adding custom notifications.

With VoiceOver running, listen through entry, validation failure, correction and completion. Confirm the error is connected to its field, the edit survives and completion is spoken once. Record any unobserved speech as pending.
