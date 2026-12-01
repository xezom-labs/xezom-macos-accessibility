---
name: xezom-macos-accessibility
description: Build or evaluate accessible native macOS workflows in SwiftUI or AppKit apps, including Voice Control naming, keyboard operation, VoiceOver focus, and native accessibility tree verification.
---

Start with a task a developer can finish in the actual Mac app. Trace entry, input, action, progress, result, recovery, and return. An export sheet is a useful starting point: open it, cancel, reopen it, then export a disposable document. Check where focus lands and whether the file is created.

## Implement the interaction

- Prefer native text fields, secure fields, buttons, lists, sheets and system file pickers. Give each editable field a persistent visible label. Name buttons for their action. Match the first Voice Control input label to the visible wording. For repeated rows add a distinguishing name, such as the task and website.
- Keep actions usable with keyboard and Switch Control, including disclosure, cancellation and returning to the initiating control. Add discoverable menu commands or keyboard shortcuts for frequent actions. Avoid a default Return action that could accidentally upload evidence.
- Give sections identifiable headings. Expose progress and result text and announce meaningful transitions once. Place focus where the user can read the new context. Preserve edits on failure and avoid stealing focus on background updates.
- Use system text styles, semantic foregrounds and backgrounds, and indicators with words or shapes. Check wrapping in a smaller window and increased text sizes. Honor Increase Contrast, Reduce Motion and Reduce Transparency as appropriate to the UI. Decorative images can be hidden from accessibility.
- Use the system's accessibility facilities directly; voice operation of ordinary controls typically requires no in-app microphone permission. Apple documents how Voice Control and Full Keyboard Access use input labels. [Apple input labels](https://developer.apple.com/documentation/swiftui/view/accessibilityinputlabels%28_%3A%29)

For a SwiftUI button that benefits from an alternate spoken name, use the [SpokenButton source](assets/SpokenButton.swift). It takes the visible title and optional localized aliases while retaining the native button action, disabled state, and keyboard shortcuts. Choose aliases that distinguish adjacent controls.

## Verify and record

Launch the built app. Inspect its native accessibility tree for control roles, names, values, enabled states and focus. Exercise a representative workflow solely with keys, recording which controls receive focus and whether confirmation and cancellation work. Observe the result in the interface and independently inspect the expected artifact when appropriate.

For spoken-command testing, use Voice Control with the visible labels. For VoiceOver, listen to the reading order, field labels, progress and results. For Switch Control, exercise scanning and selection. Report the specific method used for each observation. Tree inspection establishes the exposed semantics; speech recognition, spoken announcements and physical switch operation require separate observations. Record build, OS, workflow, verified outcome, and any remaining checks. Do not change a person's accessibility preferences without their agreement.
