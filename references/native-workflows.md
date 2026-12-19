# Build a native Mac workflow

Follow one task from entry through the next action. Inspect the existing view, command routing and [keyboard conventions](https://developer.apple.com/design/human-interface-guidelines/keyboards). Preserve a working system control when styling it. Start with the smallest change that exposes the intended behavior.

## Choose the control and its semantics

| User intent | SwiftUI | AppKit |
| --- | --- | --- |
| Perform an action | Button | NSButton |
| Persist an independent choice | Toggle | NSButton configured as a checkbox or NSSwitch |
| Choose one option | Picker with a visible title | NSPopUpButton |
| Edit an amount | Slider or Stepper and an exact field | NSSlider or NSStepper with NSTextField |
| Navigate records | List, OutlineGroup or Table | NSTableView or NSOutlineView |
| Run an occasional command | Menu or Commands | NSMenuItem with a working target |

Read the generated hierarchy first. Replace a tap handler on styled text with a Button. Replace a checkmark glyph and hidden Boolean with a Toggle. Keep a disabled command genuinely disabled. Adding a trait alone cannot implement activation, selection or keyboard support.

- Use the visible title as the name. For an icon-only action supply a localized label such as “Show inspector”. Keep state in the control’s binding. Use an accessibility value only for missing data such as “3 of 8”. Avoid repeating the role or announcing the same state twice.
- Give an unfamiliar action short supplemental help such as “Shows details for the selected track”. In SwiftUI use `.help` for pointer help and check what is already exposed before adding `.accessibilityHint`. In AppKit check `toolTip` and accessibility help separately. Keep prerequisites, consequences and errors visible without hovering or enabling hints.
- Add or remove traits only to correct an observed mismatch, such as marking a real section title as a heading. Avoid hiding interactive descendants, combining independently editable controls, replacing field names with placeholders or exposing internal identifiers as labels. Review [appearance](appearance.md) and [localization](localization.md).

## Search, selection and navigation

1. Give each item a persistent ID from the model. Keep expansion, selected IDs, filter text and keyboard focus distinct. In a sidebar use native selection and disclosure. Remember each destination’s last meaningful selection. If a branch collapses over the active row, move to the visible ancestor. Let keyboard users reach the detail pane and return without traversing the entire tree.
2. Use [Table](https://developer.apple.com/documentation/swiftui/table) or NSTableView with meaningful headers. Bind sort order to the actual displayed collection, keep ties deterministic and preserve selected IDs. Expose direction in the header. Keep editable cells separate from row selection. Test reversing order, moving by keyboard, opening the selected item and deleting the last visible row. Choose the next surviving row, previous row or empty-state action explicitly.
3. Route Find to the current window’s labelled search field. Keep the caret there while filtering. Cancel obsolete searches and guard each response, including errors, with the current query generation. Increment on Clear. Show the settled count and a way to remove filters. Restore selection by ID only when still valid. Never move focus back after the user has moved on.
4. Test with two identically named items, a collapsed section, zero matches and a delayed failure after Clear. Confirm the next command acts on the intended record. Explain whether hidden selections survive filtering before allowing bulk actions.

## Commands, toolbar and settings

- Bind the main menu, toolbar, context menu and shortcuts to one validated action. In AppKit use the appropriate responder chain and menu validation. In SwiftUI route document commands through the active scene’s focused values or objects. Resolve the contextual target deliberately when a secondary click differs from the selection. Keep essential actions discoverable outside a context menu.
- Check the app’s existing menu equivalents, system shortcuts, keyboard layouts and editor commands. Preserve Command-F for Find, Command-comma for Settings and Command-Z and Shift-Command-Z for Undo and Redo where applicable. Avoid global key interception. Verify the shortcut once with a text editor active and once outside it. See [keyboard navigation](keyboard-navigation.md).
- Give toolbar items localized labels, useful palette labels and stable identifiers. Check the icon-only presentation, overflow at minimum width, customized state and restoration of defaults. Keep a menu route when an item is removed. See [menu bar utilities](menu-bar.md) for status items.
- Use the app’s Settings scene or existing settings window. Reopen the same window and preserve its selected pane where appropriate. Label panes and groups, keep a logical traversal within each pane and expose whether edits apply immediately or require confirmation. Exercise pane switching, invalid edits, closing and reopening.

## Moving items, undo and multiple windows

Expose Move Up, Move Down or Move To alongside dragging. Share one operation for pointer, keyboard and assistive actions. Validate destination, ordering mode and permissions again at commit. Disable impossible moves in a sorted or filtered view unless the effect on hidden records is defined. For a destination picker name the target, allow cancellation and leave the source untouched on failure. Report the resulting position and preserve a useful focus target.

[ProjectOrder.swift](../assets/ProjectOrder.swift) demonstrates ID-based movement, conditional actions and a priority rotor. It combines selection and order for a single window. Separate per-window selection from shared document order before using it in multiple windows. Its inverse assumes a fixed collection with changes undone in order. For concurrent or editable lists capture previous neighbors and document revision, check conflicts and reconcile missing destinations before replay.

Use the correct window or document’s [UndoManager](https://developer.apple.com/documentation/foundation/undomanager). Register the inverse of a successful change with a localized action name. Group a compound move into one undo and register its reverse for redo. Preserve normal text undo inside editors. Avoid promising reversal of an external operation without a genuine inverse.

Give each window a distinct title. Store selection, route and return target per window. Present a sheet from its owning window. On dismissal restore a surviving target only if the same window is still active. Test two windows with different selections, switch during a pending operation, close its origin and confirm no late result activates or modifies the other window.
