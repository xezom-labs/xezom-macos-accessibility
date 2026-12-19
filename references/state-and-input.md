# Keep state changes perceivable and controllable

## Define the state before choosing feedback

Give each operation a stable ID, a result location and a recovery action. Keep controls in place when the state changes. Use [ExportStatus.swift](../assets/ExportStatus.swift) for persistent visual feedback and [VoiceOver guidance](voiceover.md) for selective announcements.

| State | What to build | What to exercise |
| --- | --- | --- |
| First use | Explain what belongs here and offer a primary action. | Start from an empty document and create the first item by keyboard. |
| No matches | Keep the query, display the count and offer Clear Filters. | Clear and return to the same record when possible. |
| Unavailable | Explain the missing permission or connection and offer a safe alternative. | Deny access in a fixture, dismiss and retry without losing the draft. |
| Working | Label ProgressView or NSProgressIndicator by task. Use a real fraction only with a known total. Keep Cancel reachable when supported. | Start twice, cancel near completion and check the final stored result. |
| Failed | Show the affected field or item, cause when known and a concrete correction. | Retry once and verify stale errors disappear without erasing newer edits. |
| Finished | Retain the destination, count and next action after animation ends. | Revisit the result without relying on a transient notice. |

For field errors keep a stable label, visible corrective text adjacent in reading order and a programmatic association supported by the framework. Inspect the resulting description or error relation. Provide a route from a summary to the field in long forms. On explicit submit consider focusing the first invalid field. Avoid refocusing on every keystroke. Check [ProjectNameEditor.swift](../assets/ProjectNameEditor.swift) with [braille](braille.md). Separate a cancellation request from the confirmed outcome. A late success may require reconciliation.

## First run and notifications

- For onboarding, show the current step, essential requirements, Back and a visible Skip or Later action for optional work. Keep completed choices through interruption. Offer a way back from Help or Settings. Request permission at the action that needs it and explain the fallback. Test a denied permission and relaunch with a partially completed setup.
- For notifications, keep a readable in-app history or status as appropriate. Pair sound and badge changes with text. Avoid disclosing private content on the lock screen. On activation open the correct document and handle a missing item. Test with notifications unavailable and sound muted using test doubles or an approved setup.
- For a live feed, retain stable row IDs, scroll anchor and selection. Batch bursts into a summary such as “12 new messages”. Provide Pause, Jump to latest and a way to review missed changes. Separate urgent events from routine updates. Preserve critical status while presentation is paused. Test someone reading an old item or editing while updates arrive. Check announcement frequency with a listener.

## Playback and alternative input

Start with [AVPlayerView](https://developer.apple.com/documentation/avkit/avplayerview) where appropriate. Check play and pause, current and total time, seek increments, volume, mute, captions, language, audio descriptions when supplied and full-screen exit. Make controls reappear on keyboard access and stay available while in use. Describe unavailable tracks honestly. Preserve the user’s settings between items. Test paused, buffering, ended and failed playback with no sound and without a pointer. Check caption timing and placement against the actual video.

Map each essential action to an ordinary control, menu or command. Provide a single-step alternative to precision dragging, hovering, simultaneous keys, repeated tapping or sustained pressure. For a held action offer a toggle and clear stop state. Avoid timing-dependent capture of input during scanning. Check [keyboard](keyboard-navigation.md), [Voice Control](voice-control.md) and [Switch Control](switch-control.md) independently. Include alternative pointer operation at the smallest window size.

## Games and other continuous scenes

Keep menus, setup, pause and results in navigable controls. Route controller, keyboard and remapped actions to one model. Provide remapping conflict feedback and reset. Offer configurable pacing, reduced movement and alternatives to reaction timing where gameplay permits. Keep pause and return available after device loss. Expose objectives, direction, health and timed events through readable summaries, optional audio cues and persistent alternatives. Avoid announcing every frame. Provide an on-demand status command and a reviewable event log. Check reduced effects, silent play, a repeatedly updated HUD and return from pause. State any gameplay path that still depends on sight, hearing or timing.
