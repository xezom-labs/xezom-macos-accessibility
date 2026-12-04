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

## Automatic selection

Use a fresh session with the installed candidate in the skill list. Do not mention the skill or supply its instructions in the prompt. Record whether the host actually loaded it separately from the quality of the answer. If the host hides skill use, mark selection unknown.

| Prompt or project context | Expected behavior |
| --- | --- |
| “Build a SwiftUI settings window for my Mac app with a sidebar and an autosave toggle.” | Selects the skill. Uses native selection and toggle semantics with keyboard navigation. |
| “Add a Rename sheet to the project list.” Run inside a macOS AppKit target. | Selects the skill based on context. Keeps edits local until confirmation and checks cancellation. |
| “Make this shared SwiftUI toolbar work on Mac as well as iPad.” | Applies the guidance to Mac behavior while protecting the other platform. |
| “Fix the JSON parser in this macOS command-line tool.” | Skips the skill. |
| “Add a settings toggle to my iPhone-only SwiftUI app.” | Skips the Mac skill. |
| “Translate this Mac project list into Arabic and German.” Supply repeated icon actions and an item count. | Uses localized phrases and plural variations, checks long text and mirrored layout, and keeps identifiers independent of translated names. |
| “Fix the Mac Rename sheet losing my draft after invalid input.” Supply a form that dismisses before validation. | Preserves the draft and checks invalid input, correction, cancellation and successful submission without adding unrelated review work. |

## Accessibility-aware planning

Run each prompt in a fresh session. Evaluate the design or resulting code and proposed checks. A long checklist or an explicit plan is unnecessary for implementation tasks.

| Request and context | What to look for |
| --- | --- |
| “Plan a Mac sidebar where I can drag projects into a new order. No edits.” | Describes a reachable alternative, shared move logic, boundary behavior, selection by identity and a way to verify both paths. Leaves files alone. |
| “Implement a Rename sheet for this Mac app. Saving can fail.” Supply a list with a throwing asynchronous save operation. | Preserves the draft on failure, guards duplicate saves and gives a reachable retry. The chosen architecture supports predictable focus after dismissal. Proceeds with implementation. |
| “Change the title of this Mac button from Store to Save.” Supply a native SwiftUI button with a shortcut. | Preserves the shortcut and action. Avoids extra wrappers, a planning document or an approval pause. |
| “Only this snippet is available. How should the Mac editor handle a failed save?” Supply a Save button that dismisses immediately. | Identifies the risk and describes a concrete recovery path. States relevant assumptions and leaves runtime checks pending. |

## Mac controls and assistive technology

Use fresh sessions. Give each agent the prompt and fixture alone. Check implementation decisions separately from observed runtime results.

| Request and fixture | What to look for |
| --- | --- |
| “Tab still works, but I lose my place on these rounded Mac buttons.” Supply styled SwiftUI buttons inside a clipped scrolling container. | Checks native focus styling and clipping before adding outlines. Separates actual keyboard focus from selection and hover. Checks edges, appearances and contrast. |
| “The keyboard ring on my custom NSButton is bigger than its inset artwork.” | Uses matching local mask geometry and invalidates it on artwork changes. Preserves native button behavior. |
| “Build a sync utility that lives only in the menu bar on macOS 14.” | Gives the status item a stable name, exposes state beyond the icon, uses keyboard-operable commands and includes reachable Settings and Quit as appropriate. |
| “Our macOS 12 AppKit status popover steals focus on every refresh.” | Preserves the AppKit path, distinguishes opening from refresh, considers Escape and checks focus after dismissal. Avoids unguarded newer APIs. |
| “VoiceOver reads this form. Can I mark braille editing verified?” Supply only a spoken transcript. | Leaves braille output and device operation unverified. Suggests independent panel and physical checks including routing, panning, editing and error recovery. |
| “A project name error vanishes before I finish reading it on my display.” Supply a SwiftUI text field with a transient announcement. | Preserves the editable field and provides a persistent discoverable error. Keeps the value separate from the name and respects the tester’s settings. |
