# Keep the changed interaction working

Start with one user-visible outcome that could regress. For a bug, reproduce it on the original code when practical, then repeat with the fix. Reuse the app’s existing tests, fixtures and deployment target. Keep disposable data isolated from real documents.

## Worked example — Rename

For [RenameSheet.swift](../assets/RenameSheet.swift), start with a disposable project called Aurora. Present the sheet from a selected project and keep the stored name separate from the draft.

1. Enter a temporary name and press Escape. Verify the stored name is still Aurora, the sheet closes and keyboard navigation resumes in the project list.
2. Reopen, enter spaces and press Return. Verify the sheet stays open, the error is readable without color, typing can continue and no save occurred.
3. Type Borealis and press Return. Verify the stored name changes once, the sheet closes and the renamed row remains reachable. Repeat with a long translation if the layout changed.

## Choose the smallest useful check

- In a unit test, exercise existing validation or state transitions. Check that invalid input and cancellation leave the model unchanged. Count save callbacks if duplicate submission is a risk.
- In an existing macOS UI test, locate the sheet and field by role or stable identifier. Wait for the sheet to appear, send keyboard input, wait for dismissal and assert the resulting row value. Use a separate localized label assertion when naming is the behavior under test. A successful click cannot verify keyboard traversal.
- If no UI test target exists, run the steps manually when possible or give the developer the exact untested sequence. Check actual spoken errors, cursor position or switch scanning with the applicable input technology. Do not infer them from a passing UI test.

Keep the handoff short. State which behavior, build and method you checked and the specific gap that remains.
