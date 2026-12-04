# Plan an accessible Mac interaction

Use this guide when the choice of controls, state ownership or navigation affects how someone can finish a task. Base decisions on the supplied project and [Apple’s accessibility guidance](https://developer.apple.com/design/human-interface-guidelines/accessibility). Apply only the parts that affect this change.

## Work from the outcome

1. **Define success.** Identify the starting context, the action and the result someone can perceive. Inspect the current view, model, commands, deployment target and relevant tests when available. Preserve working paths. If context is missing, state the assumption that affects the design and proceed where possible.
2. **Choose the controls and actions together.** Prefer a native control that already expresses the role, name, state and behavior. For a custom interaction, identify the individual elements and operations that must remain discoverable. If an action depends on hover, dragging or a precise hit target, provide a reachable alternative. Route equivalent inputs through the same operation and availability rules.
3. **Decide what survives each transition.** Identify the source of truth for selection, edits and progress. Consider cancellation, failure, retry and a target that disappears when relevant. Preserve identity when a list changes. Decide where keyboard input should go and what a VoiceOver user needs to learn. Move focus only when necessary. Keep status updates from interrupting unrelated work.
4. **Choose a check that could disprove the design.** Describe the starting state, input and observable result for the main path and a likely failure or boundary. Use the [regression guide](regression-testing.md) to exercise them when in scope. Separate model checks from keyboard behavior and direct assistive technology observations.

For a design request, explain the choice that matters, its effect on the person using the app and how to verify it. For implementation, use the project’s existing architecture where it supports these outcomes. Revise the approach if it would require duplicated actions, lost context or a pointer-only path.

## Worked decision — Reorder a sidebar

A drag handler that owns the entire reorder operation leaves keyboard users without an entry point. Put the move operation in the existing list model. Have drag and reachable Move Up and Move Down commands call it using a stable project identifier. Use the same boundary rules for both paths. Keep the moved project selected and expose its new position without shifting focus to a status message.

Start with three projects and select the middle one. Move it up by keyboard. Check the stored order, the selected project and whether Move Up becomes unavailable at the top. Restore the starting order and try dragging. Both routes should produce the same result. With VoiceOver, separately check that the user can discover the command and determine the new position.

## Worked decision — Save a sheet with a possible failure

If saving can fail, dismissing immediately can discard the draft and the place to correct it. Keep the draft in the sheet until the operation succeeds. Route Return and the Save button through one submission path and guard against a second submission while saving. Decide whether cancellation is possible while work is in flight based on the actual save operation.

Simulate a failed save with disposable data. Check that the draft survives, the error is discoverable and retry saves once. After success, check that focus returns to the initiating control or a logical surviving neighbor. If only source is available, describe these as pending checks.
