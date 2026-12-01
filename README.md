# Xezom macOS Accessibility

An agent skill for building and testing accessible workflows in native Mac apps. Use it when implementing a window, changing focus behavior, or checking whether someone can complete a task with their usual input method.

## Try it in a project

For a Codex project, run these commands at the root of your Mac app’s source tree. The second command creates a dedicated directory for the skill.

```sh
mkdir -p .agents/skills
git clone https://github.com/xezom-labs/xezom-macos-accessibility.git .agents/skills/xezom-macos-accessibility
```

Open the project in a fresh Codex session. Give the agent a concrete task, the name of the build to run, and the input method to use. For example:

> Use $xezom-macos-accessibility on my Mac app’s export sheet. Start with a document open. Use only the keyboard to choose a destination, cancel, then reopen the sheet and export. Record where focus lands after each action, check that the file exists, and tell me which VoiceOver observations still need a listener.

If your tool accepts instructions directly, you can also point it to [SKILL.md](SKILL.md).

## What a check should produce

A short record of the app build, macOS version, task, method, outcome, and any steps still open. For the export example, the expected evidence includes the focused control after cancellation and the exported file. A claim about an announcement requires someone to hear it. A claim about a Voice Control command requires someone to speak it and observe the result.

The skill includes guidance for native controls, visible labels, keyboard and switch access, focus, progress announcements, text sizing, contrast and reduced motion. It can guide a source review even when the agent cannot launch the app. In that case, record runtime checks as pending.

## License

[MIT](LICENSE)
