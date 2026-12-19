# Xezom macOS Accessibility · Agent Skill

**Help your AI coding agent plan, build and test accessible Mac features in SwiftUI and AppKit.**

Ask for a sortable table, a menu bar utility or a custom audio meter. Your agent can use this skill to decide how someone will operate it by keyboard, what VoiceOver should announce and how to test the result. Once installed, Codex can select the skill even when you never mention accessibility in your prompt.

Free, open source and [MIT-licensed](LICENSE). There’s no library to link and no Xezom account required.

[Install](#install) · [What this skill can do](#what-this-skill-can-do) · [Try a prompt](#try-a-prompt) · [Swift examples](#swift-examples) · [Testing guides](#testing-guides) · **[Contribute](#contribute)**

## What this skill can do

**16 guides cover 53 accessibility capabilities, with 10 Swift examples you can adapt.** The [skill instructions](SKILL.md) help your agent apply [Apple’s accessibility guidance](https://developer.apple.com/design/human-interface-guidelines/accessibility) to your feature, framework and minimum macOS version.

| Area | How the skill helps your agent |
| --- | --- |
| Sidebars, tables and search | Keep the same record selected after sorting, ignore late search results and give keyboard users a way to [move items and undo changes](references/native-workflows.md). |
| Forms, sheets and multiple windows | Preserve a draft after a failed save, keep errors available to revisit and [restore focus](assets/FocusRestoration.swift) without interrupting someone who’s already editing another field. |
| Toolbars and menu bar utilities | Give icon-only actions names people can speak. Make a [menu bar app](references/menu-bar.md) discoverable and operable by keyboard even when it has no main window. |
| Custom controls, charts and editors | Expose a drawn meter as an adjustable slider, offer exact values alongside a chart and preserve text selection when [SwiftUI hosts an AppKit view](references/custom-controls.md). |
| Live feeds, media and games | Let someone pause updates, find playback controls by keyboard or review missed events without losing their place. See [state and input](references/state-and-input.md). |
| Appearance and localization | Keep [focus rings visible](references/focus-indicators.md), let [translated text](references/localization.md) wrap, and adapt color, movement and transparency to [Mac display preferences](references/appearance.md). |
| Assistive technology support | Plan [VoiceOver](references/voiceover.md) reading order, [Voice Control](references/voice-control.md) names, [Switch Control](references/switch-control.md) scanning and [braille](references/braille.md) editing. Identify what to try with each input method. |
| Previews and regression tests | Check API availability, create narrow and right-to-left previews, and [write XCTest and XCUITest checks](references/development.md) for the feature in your project. |

## Try a prompt

> Let me reorder projects in my Mac sidebar and jump straight to the ones I’ve marked as priorities.

**What happens when the first two projects have the same name?** Move the second one up. It should stay selected, and Move Up should become unavailable now that it’s first. Pressing Command-Z should put that same project back where it started.

The [SwiftUI example](assets/ProjectOrder.swift) tracks each project by ID and gives people visible Move Up and Move Down buttons. It also defines a **Priority projects** rotor so VoiceOver users can jump between marked rows. On macOS 13 and later, the rows offer additional move actions.

The [executable checks](tests/ProjectOrderChecks.swift) exercise duplicate names, selection, movement limits, undo and redo. To check the rotor in a running app, mark at least two projects as priorities. Move one, then use VoiceOver to navigate between them and confirm which rows receive focus.

**[Tell us where you got stuck](#contribute).** A sentence about what happened is enough.

## Install

**Try it without installing.** Share [SKILL.md](SKILL.md) with your assistant, along with any linked files it needs. Paste the [project list request](#try-a-prompt).

**Install for one project.** Open a terminal in the top-level folder of your project. Choose the one-command installer or a Git clone. Use one method per skill to avoid duplicate copies.

### One-command install

With Git, npm and Node.js 22.20.0 or newer, run this command for **Codex**. For **Claude Code**, replace `codex` with `claude-code`. For **GitHub Copilot CLI**, use `github-copilot`.

```sh
npx --yes skills@1.11.0 add xezom-labs/xezom-macos-accessibility --project --agent codex --yes --no-telemetry
```

This runs the [Vercel skills CLI](https://github.com/vercel-labs/skills) without confirmation prompts. Review [the instructions](SKILL.md) first. The command installs the current default branch in this project and records the revision in `skills-lock.json`. It disables CLI telemetry for this run.

Check for `xezom-macos-accessibility/SKILL.md` inside `.agents/skills` for Codex or Copilot CLI, or `.claude/skills` for Claude Code. Start a new session and try the prompt above. The installer was tested in fresh projects for all three agents. This checks the installed files only.

### Install with Git

Choose the commands for your agent below. Copilot CLI can use either location.

#### Codex

```sh
mkdir -p .agents/skills
git clone https://github.com/xezom-labs/xezom-macos-accessibility.git .agents/skills/xezom-macos-accessibility
```

Start a fresh [Codex](https://learn.chatgpt.com/docs/build-skills) session in your project. Try this planning request to call the skill by name without changing code.

> Use `$xezom-macos-accessibility`. Plan a way to reorder projects in my Mac sidebar. Explain how it would work without dragging. Leave files unchanged.

#### Claude Code

```sh
mkdir -p .claude/skills
git clone https://github.com/xezom-labs/xezom-macos-accessibility.git .claude/skills/xezom-macos-accessibility
```

In [Claude Code](https://code.claude.com/docs/en/skills), start your prompt with `/xezom-macos-accessibility` followed by your task.

#### GitHub Copilot CLI and other assistants

[Copilot CLI](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills) can use either installation above. Start a fresh session and enter `/skills get xezom-macos-accessibility` to check discovery. Ask Copilot to use the skill by name.

For other [Agent Skills](https://agentskills.io/specification) clients, keep the skill folder intact. Look for `xezom-macos-accessibility/SKILL.md` inside the folder your client scans.

### Selection and updates

Codex can select the skill automatically when you work on a native Mac interface. Selection depends on your prompt and settings. End-to-end testing in Claude Code and Copilot CLI is still pending.

**CLI installs.** Review the [release notes](https://github.com/xezom-labs/xezom-macos-accessibility/releases) and run `npx skills@1.11.0 update xezom-macos-accessibility --project` from the project root. Review changes to the installed files and lockfile.

**Git clones.** Each clone creates a separate Git repository. For a local setup, leave that folder out of your project’s commits. Run these commands inside the clone.

- **Follow main.** Review the [changelog](CHANGELOG.md) and run `git pull --ff-only` while on `main`.
- **Pin a version.** Run `git tag --list`, then `git switch --detach <tag>` with a tag from that list. Use `git switch main` to resume following the branch.

## Plan, review or test a Mac feature

- **Plan an interaction.** “Our Mac canvas lets people drag objects. [Plan a keyboard alternative](references/interaction-planning.md) that supports precise placement and undo. Leave the code unchanged.”
- **Build a feature.** “Add a [Rename sheet](assets/RenameSheet.swift) to my project sidebar. Keep the draft editable if saving fails and let me cancel with Escape.”
- **Review source.** “Review this AppKit form without changing files. Which label belongs to each field, and what should I check with VoiceOver?”
- **Test a running app.** “With a disposable document open, use only the keyboard to cancel export, reopen the sheet and export. Check where focus lands after cancellation and whether the file was created.”

With access to a build and the right tools, the agent can exercise the feature, inspect the native accessibility tree and retest a fix. If it can only read the source, it should explain what it inferred and [identify the remaining checks](references/reporting.md).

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
| Reorder a list with visible buttons, undo and a priority rotor | [ProjectOrder.swift](assets/ProjectOrder.swift) · macOS 12+, additional row actions on macOS 13+ |
| Give a drawn meter an adjustable value and separate buttons | [IntensityControl.swift](assets/IntensityControl.swift) · macOS 12+ |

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
| Tables, search, windows, drag alternatives and undo | [Native workflows](references/native-workflows.md) |
| Progress, errors, onboarding, notifications, media and games | [State and input](references/state-and-input.md) |
| Rotors, custom controls, charts, editing and framework bridges | [Custom controls](references/custom-controls.md) |
| Deployment support, previews and writing tests | [Development workflow](references/development.md) |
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

### What you can verify

**Swift examples.** From the skill repository root on a Mac with Xcode, type-check all ten examples.

```sh
xcrun swiftc -swift-version 6 -typecheck assets/*.swift
```

**Behavior without a host app.** Follow the [local check instructions](CONTRIBUTING.md#check-your-work) to run the project order tests. The [AppKit checks](tests/AppKitChecks.swift) exercise field labels, simulated focus restoration and focus ring geometry.

**In your app.** Adapt the [XCUITest template](tests/ProjectOrderUITests.swift) to a [test target with disposable data](references/development.md#build-a-test-that-could-fail). It clicks Move Up, checks the new position and uses Command-Z to undo. Test keyboard traversal and visible focus in the running interface.

**With assistive technology.** Listen to VoiceOver, speak the Voice Control command or try Switch Control scanning to verify that path. VoiceOver’s braille panel can preview output. Panning, cursor routing and editing on a physical display need a hands-on check.

**Testing the skill itself?** Try the [evaluation scenarios](tests/evaluation-scenarios.md) in a fresh session and [share your results](https://github.com/xezom-labs/xezom-macos-accessibility/issues/new?template=testing.yml).

## Contribute

[Find a good first issue](https://github.com/xezom-labs/xezom-macos-accessibility/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) · [See where help is wanted](https://github.com/xezom-labs/xezom-macos-accessibility/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22)

> [!TIP]
> **Your experience using a Mac is enough to contribute.** Tell us what you were trying to do and where you got stuck. A sentence like “When I cancel Rename, I can’t tell which project has focus” gives us a concrete interaction to improve.

**[Share an accessibility barrier](https://github.com/xezom-labs/xezom-macos-accessibility/issues/new?template=accessibility.yml)** · [Suggest an improvement](https://github.com/xezom-labs/xezom-macos-accessibility/issues/new/choose) · [Contribute code or docs](CONTRIBUTING.md)

We welcome feedback in plain text. No code, screenshots or recordings required. Issues are public, so please leave out personal details. Read our [code of conduct](CODE_OF_CONDUCT.md) or [report a security concern privately](SECURITY.md).

---

## About Xezom

At Xezom, we want people to use software in ways that work for them, whether they navigate by keyboard, speak a command or listen to a screen reader. We build tools that help developers and AI assistants make those interactions work from the first version of a feature.

[Web accessibility agent skill](https://github.com/xezom-labs/xezom-web-accessibility) · [Visit Xezom](https://www.xezom.com/) · [Xezom Blog](https://www.xezom.com/blog) · [Changelog](CHANGELOG.md) · [MIT license](LICENSE)
