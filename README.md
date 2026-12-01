# Xezom macOS Accessibility

A free, open-source agent skill from Xezom for building and testing accessible workflows in native Mac apps. Use it when implementing a window, changing focus behavior, or checking whether someone can complete a task with their usual input method.

## Try it in a project

### Codex

Run these commands at the root of your Mac app’s source tree.

```sh
mkdir -p .agents/skills
git clone https://github.com/xezom-labs/xezom-macos-accessibility.git .agents/skills/xezom-macos-accessibility
```

Open the project in a fresh Codex session. Give the agent a concrete task, the name of the build to run, and the input method to use. For example:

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

## What a check should produce

A short record of the app build, macOS version, task, method, outcome, and any steps still open. For the export example, the expected evidence includes the focused control after cancellation and the exported file. A claim about an announcement requires someone to hear it. A claim about a Voice Control command requires someone to speak it and observe the result.

The skill includes guidance for native controls, visible labels, keyboard and switch access, focus, progress announcements, text sizing, contrast and reduced motion. It can guide a source review even when the agent cannot launch the app. In that case, record runtime checks as pending.

## About Xezom

Xezom builds assistive software, developer tools, and tools for exploring public data. This skill is free to use in your own Mac apps and requires no Xezom account. [Visit Xezom](https://www.xezom.com/)

- **Xezom Accessibility (XA)** is our developer product for reviewing projects against WCAG criteria, tracing where people encounter barriers during a task, and verifying fixes. [Explore XA](https://www.xezom.com/xezom-accessibility)
- **WA Money Flow** lets you explore Washington public finances by county. [Explore WA Money Flow](https://www.xezom.com/wa-money-flow)
- **LUMENKEY** is an assistive typing prototype, and **Tazko** is a planning tool in development around ADHD needs. [Browse Xezom’s projects](https://www.xezom.com/#ecosystem)
- Read development notes and release updates on the [Xezom Blog](https://www.xezom.com/blog).

## License

[MIT](LICENSE)
