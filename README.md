# Xezom macOS Accessibility

**Build accessible Mac interfaces with SwiftUI and AppKit.** This free, open-source skill helps coding assistants apply [Apple’s accessibility guidance](https://developer.apple.com/design/human-interface-guidelines/accessibility) while they build your feature. It works without a Xezom account or subscription.

[Install](#install) · [Try a prompt](#try-a-prompt) · [Swift examples](#swift-examples) · [Testing guides](#testing-guides) · **[Contribute](#contribute)**

## Contribute

> [!TIP]
> **Your experience using a Mac is enough to contribute.** Tell us what you were trying to do and where you got stuck. A sentence like “When I cancel Rename, I can’t tell which project has focus” gives us a concrete interaction to improve.

**[Share an accessibility barrier](https://github.com/xezom-labs/xezom-macos-accessibility/issues/new?template=accessibility.yml)** · [Suggest an improvement](https://github.com/xezom-labs/xezom-macos-accessibility/issues/new/choose) · [Contribute code or docs](CONTRIBUTING.md)

We welcome feedback in plain text. No code, screenshots or recordings required. Issues are public, so please leave out personal details. Read our [code of conduct](CODE_OF_CONDUCT.md) or [report a security concern privately](SECURITY.md).

## Install

Choose your assistant and run the commands from the root of your Mac app’s repository.

### Codex

```sh
mkdir -p .agents/skills
git clone https://github.com/xezom-labs/xezom-macos-accessibility.git .agents/skills/xezom-macos-accessibility
```

Open a fresh Codex session. Codex can [select the skill automatically](https://developers.openai.com/codex/skills/) for native Mac UI work. To request it by name, include `$xezom-macos-accessibility` in your prompt.

### Claude Code and GitHub Copilot CLI

Both assistants can share one installation. If you already installed the skill for Codex, Copilot CLI can also use that copy.

```sh
mkdir -p .claude/skills
git clone https://github.com/xezom-labs/xezom-macos-accessibility.git .claude/skills/xezom-macos-accessibility
```

- **[Claude Code](https://code.claude.com/docs/en/skills)** — Enter `/xezom-macos-accessibility` followed by your task.
- **[GitHub Copilot CLI](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills)** — Ask it to use the `xezom-macos-accessibility` skill by name.

End-to-end testing in Claude Code and Copilot CLI is still pending.

### Other assistants

Attach [SKILL.md](SKILL.md) or paste its contents into your conversation. Include the relevant SwiftUI or AppKit code and any linked examples the assistant can’t access.

## Try a prompt

**Plan an interaction**

> Design a way to reorder projects in my Mac sidebar. Explain how it should work before we write code.

The skill helps the agent [plan the interaction](references/interaction-planning.md) before choosing controls. For example, dragging a row and choosing Move Up can share one action that keeps the same project selected. For an implementation request, the agent applies these decisions as it builds.

**Build a feature**

> Add a Rename sheet to my Mac project list. Keep the current name editable until I save.

Look for a labeled field, keyboard shortcuts, a readable validation error and a way to cancel without changing the original name.

**Review source without editing**

> Review this AppKit form without changing any files. Which label belongs to each field, and what should I check with VoiceOver in the running app?

**Check a running app**

> Use $xezom-macos-accessibility on my Mac app’s export sheet. With a disposable document open, use only the keyboard to cancel, reopen the sheet and export. Check where focus lands after cancellation and whether the file was created.

## Swift examples

| Task | Example |
| --- | --- |
| Keep export status readable with larger text, reduced motion and opaque backgrounds | [ExportStatus.swift](assets/ExportStatus.swift) · macOS 12+ |
| Give a SwiftUI button a second spoken name | [SpokenButton.swift](assets/SpokenButton.swift) |
| Validate a draft and handle Return and Escape in SwiftUI | [RenameSheet.swift](assets/RenameSheet.swift) · macOS 12+ |
| Connect an AppKit text field to its visible label | [AccessibleTextField.swift](assets/AccessibleTextField.swift) |
| Restore AppKit editing focus when native restoration fails | [FocusRestoration.swift](assets/FocusRestoration.swift) |
| Match an AppKit keyboard focus ring to inset artwork | [InsetFocusButton.swift](assets/InsetFocusButton.swift) |
| Add a SwiftUI menu bar utility with status, Settings and Quit | [SyncMenuExtra.swift](assets/SyncMenuExtra.swift) · macOS 14+ |
| Keep a SwiftUI field editable with an error that braille users can revisit | [ProjectNameEditor.swift](assets/ProjectNameEditor.swift) · macOS 12+ |

### One button, two spoken names

Copy [SpokenButton.swift](assets/SpokenButton.swift) into your SwiftUI target. Keep the visible title first in the [Voice Control input labels](https://developer.apple.com/documentation/swiftui/view/accessibilityinputlabels%28_%3A%29) and use your existing export action.

```swift
SpokenButton("Export PDF", alternatives: ["Save PDF"]) {
    exportPDF()
}
```

With Voice Control enabled, try “Click Export PDF” and “Click Save PDF” separately. Confirm each command activates the same button exactly once.

## Testing guides

| What to check | Guide |
| --- | --- |
| SF Symbols, color cues, Reduce Motion, Reduce Transparency and larger text | [Accessible appearance](references/appearance.md) |
| Tab order, shortcuts and focus after closing a sheet | [Keyboard navigation](references/keyboard-navigation.md) |
| Focus ring visibility, clipping and contrast | [Focus indicators](references/focus-indicators.md) |
| Status item discovery, keyboard operation and dismissal | [Menu bar utilities](references/menu-bar.md) |
| Braille panel output, physical panning and cursor routing | [Braille displays](references/braille.md) |
| Reading order, field names and announcements | [VoiceOver](references/voiceover.md) |
| Visible names and spoken commands | [Voice Control](references/voice-control.md) |
| Scanning, selection and alternatives to gestures | [Switch Control](references/switch-control.md) |
| Translated labels, counts and right-to-left layouts | [Localization](references/localization.md) |
| Cancellation, invalid input and successful saves | [Regression testing](references/regression-testing.md) |

**Testing the examples?** From the skill repository root on a Mac with Xcode, run the following command.

```sh
xcrun swiftc -swift-version 6 -typecheck assets/*.swift
```

This checks Swift types. To verify focus, speech or switch operation, try the interaction in the running app. Keep [developer notes](references/reporting.md) specific to what you observed.

**Testing the skill itself?** Try the [evaluation scenarios](tests/evaluation-scenarios.md) in a fresh session and [share your results](https://github.com/xezom-labs/xezom-macos-accessibility/issues/new?template=testing.yml).

---

## About Xezom

At Xezom, we want people to use software in ways that work for them, whether they navigate by keyboard, speak a command or listen to a screen reader. We build tools that help developers and AI assistants make those interactions work from the first version of a feature.

[Visit Xezom](https://www.xezom.com/) · [Xezom Blog](https://www.xezom.com/blog) · [Changelog](CHANGELOG.md) · [MIT license](LICENSE)
