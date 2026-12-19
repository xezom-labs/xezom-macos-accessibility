---
name: xezom-macos-accessibility
description: Use whenever planning, building or changing native macOS UI in SwiftUI or AppKit, even without an accessibility request. Apply Apple’s guidance to Mac windows, settings, menu bar utilities, forms, tables, custom controls, editors, charts, live updates, visible keyboard focus and VoiceOver braille display support. Also use for Mac UI design and source feedback. Skip non-UI work and other platforms unless a Mac interface is affected.
---

# Build accessible Mac features

Build accessibility in from the first design decision. Infer the Mac target from project context, even for “add a settings toggle.” Limit Mac behavior to macOS in shared views. Preserve existing accessible defaults.

Inspect the framework, minimum macOS version, existing controls and expected result. Distinguish [Apple’s recommendations](https://developer.apple.com/design/human-interface-guidelines/accessibility) from project choices. For design questions describe the intended behavior and stop. For source-only feedback explain the likely effect and suggest a specific change without editing or running anything.

## Plan before choosing the implementation

Identify what a person must be able to do and how they will know it worked. Plan small edits inline.

For new workflows, custom controls and state changes, use [interaction planning](references/interaction-planning.md). Decide how to operate each action without a pointer, who owns the result and where focus and feedback go. Resolve blocked paths before coding. Define observable checks.

For implementation, carry decisions straight into the code and checks. Use [the development guide](references/development.md) for SDK availability, component generation, previews, XCTest, XCUITest and human verification.

## Design the interaction

Load the relevant guide for the feature.

- [Native workflows](references/native-workflows.md) for controls, help and modifiers, tables, sidebars, menus, toolbars, settings, search, drag alternatives, undo and multiple windows.
- [State and input](references/state-and-input.md) for errors, empty states, progress, onboarding, notifications, media, live feeds, games and adaptive input.
- [Custom controls](references/custom-controls.md) for SwiftUI and AppKit bridges, hierarchy, rotors, charts, canvases, editors, custom actions, focus and performance.

Apply these checks to the affected interaction.

- Preserve [visible keyboard focus](references/focus-indicators.md) distinct from hover and selection. Check for clipping.
- For [menu bar utilities](references/menu-bar.md), check discovery, state, operation and dismissal without a pointer or main window.
- Start with native controls and inspect their default semantics before adding overrides. Give editable fields persistent visible labels. Expose the name, role, value, state and actions a person needs. Keep decorative images out of navigation and preserve meaningful children.
- Trace entry, editing, confirmation, cancellation, failure and return where applicable. Preserve edits on failure. Check what Return activates while editing. Keep destructive actions out of the default keyboard path. Provide alternatives to pointer-only gestures.
- Use [Mac appearance guidance](references/appearance.md) for symbol names, non-color cues, larger text and independent motion and transparency preferences.
- Make progress, errors and completion perceivable without moving focus on every update. Keep the outcome available when an animation finishes or is skipped.
- Localize visible text and spoken names together. Use [localization guidance](references/localization.md) for interpolated names, counts, aliases, translated layouts and right-to-left navigation.
- For a SwiftUI sheet with validation and keyboard actions, see [RenameSheet.swift](assets/RenameSheet.swift). For AppKit field labeling see [AccessibleTextField.swift](assets/AccessibleTextField.swift). Adapt examples to the existing view hierarchy and localization strategy.

## Follow the relevant input path

- [Keyboard and focus](references/keyboard-navigation.md) for shortcuts, sheets and AppKit first responder changes.
- [VoiceOver](references/voiceover.md) for reading order, grouping and announcements.
- [Braille displays](references/braille.md) for concise names, persistent status, editable text, cursor routing and panning. Distinguish simulated panel output from physical display operation.
- [Voice Control](references/voice-control.md) for visible names, repeated actions and SwiftUI aliases.
- [Switch Control](references/switch-control.md) for scanning, selection and alternatives to gestures.

## Check the change

Revisit planned outcomes and adjust checks if the interaction changed. Add [focused regression checks](references/regression-testing.md) using the existing test target when available. Keep small changes proportionate.

When runtime work is in scope and available, build and exercise the changed interaction with disposable data. Inspect native roles, names, values, states and focus in Accessibility Inspector or an equivalent native tool. Check the result, including cancellation or recovery when relevant. Follow Apple’s [testing guidance](https://developer.apple.com/documentation/accessibility/performing-accessibility-testing-for-your-app). Ask before changing someone’s accessibility preferences.

If the app cannot run, continue with source-level work and identify the exact runtime step still needed. Never infer spoken output, command recognition, physical braille behavior or switch operation from source or the accessibility tree. Use a [brief developer handoff](references/reporting.md) when communicating checks. Avoid app-wide conformance claims.
