# Changelog

## 0.3.0-rc.1 — 2026-12-18

- Protect the active editor when a sheet finishes closing. Add regression checks for AppKit field labels, responder changes and focus ring geometry.
- Stack the intensity buttons when their full titles need more room. Use the stacked layout on macOS 12.
- Extend native workflow, component, media, input and testing guidance to complex Mac interfaces.
- Add a SwiftUI list with reorder commands, undo, a priority rotor and preview variants. Include executable model checks, a host-dependent UI test and a custom meter example.

The example types and project order model were checked locally. The UI test requires a host app. VoiceOver rotor navigation and physical input checks remain open.

## 0.2.0-rc.1 — 2026-12-15

- Install the skill in one command for Codex, Claude Code or GitHub Copilot CLI. Verified the installed instructions, guides, examples and agent metadata in isolated projects with skills CLI 1.11.0. This packaging check does not establish automatic selection or task completion.
- Find first contributions and testing requests from the README.
- Explain how to install and invoke the agent skill, with a walkthrough of a Rename sheet that supports keyboard editing and cancellation.
- Choose accessible SF Symbol labels and color cues, adapt animation and materials to Mac preferences, and let larger text reflow. Includes a SwiftUI export status example.
- Preserve visible keyboard focus in styled controls, including an AppKit focus mask example.
- Build keyboard-operable menu bar utilities with accessible status, settings and dismissal.
- Support braille reading and editing with persistent feedback and separate panel and hardware checks.
- Plan accessible input, shared actions, focus, feedback and observable outcomes before choosing a Mac feature’s architecture. Keep small edits lightweight.

## 0.1.0-rc.2 — 2026-12-03

- Make ordinary Mac UI development the primary trigger, including requests that never mention accessibility. Keep automatic selection enabled in Codex.
- Add a SwiftUI Rename sheet, localization guidance, focused regression checks and scenarios for activation boundaries.

## 0.1.0-rc.1 — 2026-12-03

First versioned candidate following the untagged public skill.

- Apply Apple’s guidance during native Mac feature development. Replaced a product-specific Return-key example with general guidance for destructive actions.
- Clarified source-only work and how to handle unavailable runtime checks.
- Added AppKit examples for labeling and focus restoration, four input guides, brief handoff guidance, Codex metadata and evaluation scenarios.
