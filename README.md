# Xezom macOS Accessibility

Use this free, open-source skill to apply [Apple’s accessibility guidance](https://developer.apple.com/design/human-interface-guidelines/accessibility) as you build SwiftUI and AppKit features. Start with an interaction in your app. The skill helps choose native controls, connect labels, handle focus and check the result. It works independently of any Xezom product or account.

> Use $xezom-macos-accessibility to add a Rename sheet to my AppKit project list. Keep the current name editable after a validation error and return focus to the list on cancellation.

For design or source-only feedback, share the relevant view and say what should stay unchanged. A source review can explain expected behavior. Verifying keyboard focus or spoken output requires a running app.

## Try it in a project

### Codex

Run these commands at the root of your Mac app’s source tree.

```sh
mkdir -p .agents/skills
git clone https://github.com/xezom-labs/xezom-macos-accessibility.git .agents/skills/xezom-macos-accessibility
```

Open the project in a fresh Codex session. For a runtime check, identify the build, task and input method.

> Use $xezom-macos-accessibility on my Mac app’s export sheet. Start with a document open. Use only the keyboard to choose a destination, cancel, then reopen the sheet and export. Record where focus lands after each action, check that the file exists, and tell me which VoiceOver observations still need a listener.

### Claude Code and GitHub Copilot CLI

Both assistants support this skill’s format and recognize the same project folder. From the root of your Mac app’s repository, install one copy for both.

```sh
mkdir -p .claude/skills
git clone https://github.com/xezom-labs/xezom-macos-accessibility.git .claude/skills/xezom-macos-accessibility
```

In **Claude Code**, enter `/xezom-macos-accessibility` followed by your task. In **GitHub Copilot CLI**, ask “Use the xezom-macos-accessibility skill to check keyboard focus when I cancel the export sheet.” If you already installed the skill under `.agents/skills` for Codex, Copilot CLI can use that copy too.

These setup instructions follow both vendors’ documentation. End-to-end testing with this skill in Claude Code and Copilot CLI is still pending. [Claude Code skills](https://code.claude.com/docs/en/skills) · [GitHub Copilot CLI skills](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills)

### Other AI assistants

Attach [SKILL.md](SKILL.md) or paste its contents into a conversation, then share the relevant SwiftUI or AppKit code and describe the task. An assistant can suggest improvements from source alone. Verifying where focus lands after a sheet closes requires access to the running Mac app.

## Use a visible button name as a spoken command

Copy [SpokenButton.swift](assets/SpokenButton.swift) into a macOS SwiftUI target when a button needs an alternate spoken name. The visible title stays first in the list of names used by Voice Control. [Apple’s input-label documentation](https://developer.apple.com/documentation/swiftui/view/accessibilityinputlabels%28_%3A%29)

```swift
SpokenButton("Export PDF", alternatives: ["Save PDF"]) {
    exportPDF()
}
```

Here, `exportPDF()` is your app’s existing action. With Voice Control enabled, try “Click Export PDF” and “Click Save PDF.” Confirm each activates the same button once.

## AppKit examples

- [AccessibleTextField.swift](assets/AccessibleTextField.swift) creates a persistent label, connects it to an editable field and returns both the stack and the field. Pass a localized title.
- [FocusRestoration.swift](assets/FocusRestoration.swift) checks whether an editable field or its field editor received focus after a sheet closes. Use it only when native restoration fails and focus belongs back in that field.

## Development checks

From the repository root on a Mac with Xcode, run `xcrun swiftc -swift-version 6 -typecheck assets/*.swift`. This checks compilation only. For runtime behavior, try the changed interaction in the app and follow the relevant [keyboard](references/keyboard-navigation.md), [VoiceOver](references/voiceover.md), [Voice Control](references/voice-control.md) or [Switch Control](references/switch-control.md) guide. Keep [developer notes](references/reporting.md) specific to what you observed.

See the [skill evaluation scenarios](tests/evaluation-scenarios.md) and [changelog](CHANGELOG.md).

## About Xezom

At Xezom, we explore how AI can help people use software in ways that work for them, whether they navigate by keyboard, speak a command, or listen to a screen reader. As AI agents take on more of the work of building software, we want accessibility to shape the choices those agents make from the start.

This free, open-source skill puts that idea into practice for Mac developers. An agent working on an export dialog can use it to give the Export button a name someone can speak, check where keyboard focus goes when the dialog closes, and identify what still needs a person to verify with VoiceOver. [Visit Xezom](https://www.xezom.com/) · [Read the Xezom Blog](https://www.xezom.com/blog)

## License

[MIT](LICENSE)
