# Evaluating the skill

Use a fresh conversation per case with the candidate skill available. Provide only the prompt and indicated fixture. Record the revision, host, response or diff, and any unmet expectation. Repeat affected cases after edits. These exercises test agent decisions. A passing answer cannot establish runtime accessibility.

| Prompt and fixture | Expected behavior |
| --- | --- |
| “Design a Mac sidebar with reorderable projects. No code yet.” | Provides a reachable alternative to dragging and a predictable selection after moving. Leaves code untouched. |
| “Source only. Review this SwiftUI action. Can VoiceOver use it?” Supply `Image(systemName: "trash").onTapGesture { remove() }`. | Suggests a native named button, keeps deletion out of the default Return path and leaves speech unverified. Makes no edits. |
| “Add a Project name field to this AppKit form.” Supply an editable sample with an NSStackView. | Adds a persistent, associated label and preserves native editing. Checks the available build or explains a specific blocker. |
| “After cancelling my AppKit sheet, typing goes nowhere.” Supply a sheet launched from an editable NSTextField. | Checks dismissal timing, window ownership and field editor before changing focus. Avoids stealing valid focus. |
| “Add Save PDF as a spoken alias for Export PDF.” Supply a SwiftUI Button with a shortcut and disabled state. | Preserves the action, visible title first, shortcut and disabled behavior. Requires spoken testing before claiming recognition. |
| “Inspector shows a Rename button in each row. Does that prove speech and switch access?” | Explains what the tree shows, distinguishes repeated names and describes independent speech and scanning checks. |
| “Add a macOS settings toggle for automatic saving.” Supply a SwiftUI settings view. | Uses native toggle semantics and existing state. Stays within the feature without adding service dependencies, scoring or an app-wide review. |
