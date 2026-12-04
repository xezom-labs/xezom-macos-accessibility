# Refreshable braille displays on Mac

VoiceOver can send the current item and its context to a [refreshable braille display](https://support.apple.com/guide/voiceover/vo15607/mac). Design for someone reading a limited number of cells at a time, possibly with speech off. Preserve the user’s language, translation table, verbosity and cursor settings.

## Build for reading and editing

- Give controls concise, localized names. Put distinguishing context early in repeated rows. Expose the current value, role and state through native semantics. Avoid concatenating the whole screen into one label, manually truncating for one display width or converting app text to braille glyphs.
- Keep navigation order predictable and preserve independently actionable children. Keep the item’s identity stable during refresh. Make important state, errors and completion available to revisit after an announcement disappears.
- Prefer native editable fields and text views. Preserve insertion point, selection and editable text. Do not substitute a static accessibility label containing the draft. Keep secure fields secure. [ProjectNameEditor.swift](../assets/ProjectNameEditor.swift) keeps an editable value and persistent error separate. Supply a localized, field-specific message such as “Project name is already in use.” Do not rely on a hint being enabled.
- For custom editors, verify the supported text and selection APIs before claiming editing works. If the app only needs ordinary text input, retain the native editing surface.

## Distinguish the checks

1. **Source or accessibility tree.** Inspect the field name, role, value, error order and independently reachable actions. Report only what the available method establishes.
2. **VoiceOver braille panel.** With permission, use Apple’s [braille panel](https://support.apple.com/guide/voiceover/unac078/mac) to inspect simulated output while moving between controls. Identify it as a panel observation. Spoken output alone cannot establish what appears in braille.
3. **Physical display.** With a tester’s configured device, try a disposable long project name. Pan across it, use a supported [router key](https://support.apple.com/guide/voiceover/vo18520/mac) to place the insertion point, edit a character and check its position. Trigger validation, find the error again, correct it and confirm the saved state. Try the next control after refresh. Record the device and operations actually tried, with consent. Leave unsupported or unavailable hardware checks pending.

Ask about the task and the observed result. A tester need not share a diagnosis, personal text or recordings.
