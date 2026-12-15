---
name: xezom-macos-accessibility
description: Use whenever planning, building or changing native macOS UI in SwiftUI or AppKit, even without an accessibility request. Apply Apple’s guidance to Mac windows, settings, menu bar utilities, forms, lists, visible keyboard focus and VoiceOver braille display support. Also use for Mac UI design and source feedback. Skip non-UI work and other platforms unless a Mac interface is affected.
---

# Build accessible Mac features

Treat accessibility as part of the requested feature from the first design decision. Use the project context to recognize a Mac target even when the prompt just says “add a settings toggle.” For shared views, scope Mac-specific behavior to macOS. Preserve existing accessible defaults and avoid adding unrelated work.

Start with the person’s task and the requested change. Identify the framework, minimum macOS version, existing controls and expected result. Use Apple’s [Accessibility guidance](https://developer.apple.com/design/human-interface-guidelines/accessibility) and the API documentation for the target SDK. Distinguish Apple’s recommendations from project choices.

When building a feature, implement accessibility alongside the interaction. For a design question, describe the intended behavior. For a source-only request, inspect the supplied code, explain the likely effect and suggest a specific change. Leave files and runtime settings alone in review-only work. Stay within the feature the developer asked about.

## Plan before choosing the implementation

Before choosing a view hierarchy, state model or input handlers, identify what the person must be able to do and how they will know it worked. Inspect the existing feature first when available. For a small edit, apply this reasoning inline and preserve working behavior.

For new workflows, custom controls or changes involving multiple states, follow the [interaction planning guide](references/interaction-planning.md). Decide how people reach and operate each action without a pointer, which state owns the result, and where focus and feedback belong after transitions. If the proposed design blocks a path, change the design before coding. Turn the important decisions into observable checks.

For a planning-only request, explain the relevant decisions and stop before editing. For implementation requests, carry the decisions into the code and checks without an extra approval step or a separate planning document.

## Design the interaction

- Preserve a [visible keyboard focus indicator](references/focus-indicators.md) when styling controls. Check its edges for clipping. Selection and hover alone cannot tell someone where the next keystroke goes.
- For [menu bar utilities](references/menu-bar.md), plan how someone finds the status item, reads its state, operates its menu or panel and dismisses it without a pointer, even when there is no main window.
- Start with native controls and inspect their default semantics before adding overrides. Give editable fields persistent visible labels. Expose the name, role, value, state and actions a person needs. Keep decorative images out of navigation and preserve meaningful children.
- Trace entry, editing, confirmation, cancellation, failure and return where applicable. Preserve edits on failure. Check what Return activates while editing. Keep destructive actions out of the default keyboard path. Provide alternatives to pointer-only gestures.
- For icons, status, typography, animation or materials, use the [Mac appearance guide](references/appearance.md). Give meaningful symbols a name, pair color with another cue, and make room for larger text. Adapt movement and translucent backgrounds independently to the person’s settings.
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

Revisit the outcomes chosen during planning. If the implementation changed the interaction, update the checks to match the intended user outcome. For behavior changes, use [focused regression checks](references/regression-testing.md). Reuse the project’s test target where available. For a small change, check the affected behavior without introducing a new testing framework.

When runtime work is in scope and available, build and exercise the changed interaction with disposable data. Inspect native roles, names, values, states and focus in Accessibility Inspector or an equivalent native tool. Check the result, including cancellation or recovery when relevant. Follow Apple’s [testing guidance](https://developer.apple.com/documentation/accessibility/performing-accessibility-testing-for-your-app). Ask before changing someone’s accessibility preferences.

If the app cannot run, continue with source-level work and identify the exact runtime step still needed. Never infer spoken output, command recognition, physical braille behavior or switch operation from source or the accessibility tree. Use a [brief developer handoff](references/reporting.md) when communicating checks. Avoid app-wide conformance claims.
