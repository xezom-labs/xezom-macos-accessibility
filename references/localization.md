# Localize the interaction

Use the project’s existing bundle and localization system. In Xcode, check [string catalog extraction and variations](https://developer.apple.com/documentation/xcode/localizing-and-varying-text-with-a-string-catalog) after building. Include strings created through custom wrappers and alternate spoken names. Add missing entries if extraction skips them.

- **Repeated actions.** Keep the whole phrase translatable. In SwiftUI, use `Text("Rename \(projectName)", comment: "Action in a project row")` as the label for an icon-only action. Preserve the user’s project name verbatim. If Rename is visible, keep its translated wording in the accessible name and first input label. Distinguish rows with context.
- **AppKit.** Pass a localized title into the native control, such as `String(localized: "Project name", comment: "Field label in Rename sheet")` on macOS 12 or later. Reuse the visible label through its title relationship. Prefer the project’s existing APIs on older targets.
- **Counts and formats.** Use a complete localized message with plural variations for item counts. Use locale-aware formatting for dates and quantities. Keep stable automation identifiers separate from translated labels.
- **Layout.** Prefer leading and trailing constraints and allow wrapping. Check directional navigation icons in a mirrored interface. Preserve the meaning of fixed-direction content, such as a media timeline.

Use [Xcode’s scheme language and region options](https://developer.apple.com/documentation/xcode/testing-localizations-when-running-your-app) for a long translation and a right-to-left layout. Check clipping, order, focus, and error recovery. Pseudolanguages can reveal layout problems. Verify VoiceOver pronunciation and Voice Control recognition separately in a supported real language.
