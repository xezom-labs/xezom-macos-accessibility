# Generate a feature and its checks together

## Establish the actual target

Read the consuming target’s deployment version, Swift language mode, Xcode and SDK, package requirements and active scheme. Check the lowest supported configuration, including extensions and shared code. Identify SwiftUI, AppKit, document ownership and any bridge. Reuse the app’s command routing, localization and test fixtures.

Look up unfamiliar APIs in [Apple documentation](https://developer.apple.com/documentation/) and compare the declaration in the installed SDK. Check availability on macOS, isolation, deprecations and overloads. Use the [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/accessibility) for interaction guidance. When sources disagree, describe the discrepancy and check the actual build. A runtime availability guard cannot make an unknown SDK symbol compile.

Choose a compatible primitive first. Gate newer symbols with `if #available` or isolate a newer declaration using `@available`. Keep an equivalent action on older systems. For example, [ProjectOrder.swift](../assets/ProjectOrder.swift) keeps visible movement buttons on macOS 12 and adds the SwiftUI actions builder on macOS 13. Type-check at the deployment target and exercise both paths on available systems. Record untested OS versions.

## Generate the smallest reusable component

1. Write the intended action, boundary behavior and observation first. For project movement the selected item must move exactly one place, remain identifiable and be recoverable with Undo.
2. Pass model data and a validated command into the component. Give the caller control over localized visible text, state, disabled reasons and recovery. In SwiftUI choose a binding for caller-owned state and a stable observable owner for longer-lived work. In AppKit configure target and action once, update label, value and enabled state together and check the responder chain.
3. Generate two instances with different labels to catch shared state and hardcoded names. Keep automation identifiers stable and separate from spoken labels. Verify default and customized styling, focus, disabled boundaries and cancellation. Follow [custom control guidance](custom-controls.md) for drawings and bridges.
4. For preview-friendly code, build deterministic fixtures with no network, user files or writes. Match the toolchain’s preview mechanism. The [project order previews](../assets/ProjectOrder.swift) include a narrow dark right-to-left layout and larger text under `DEBUG`. Add empty, error and long localized variants for the requested task. For AppKit use an existing preview host or a small representable around a freshly configured view. Compare light and dark, reduced effects and contrast in supported test environments. Preview overrides cannot verify a person’s preferences or an assistive technology session.

## Build a test that could fail

- In the existing XCTest target seed a model with known IDs. Arrange an invalid boundary, perform the command and assert no write, no selection loss and no undo registration. Then perform one valid operation and check order, selection, undo and redo. [Executable model checks](../tests/ProjectOrderChecks.swift) show the assertions without requiring a project file. Port them to XCTest assertions in an existing suite.
- In the UI target use [XCUIApplication](https://developer.apple.com/documentation/xcuiautomation/xcuiapplication) with an isolated launch configuration. Wait on observable results. Select by role and identifier, then assert the localized label or value separately. Test keyboard operation with actual keystrokes. Pair a visual or manual check with assertions that cannot establish focus visibility or speech.
- Adapt [ProjectOrderUITests.swift](../tests/ProjectOrderUITests.swift) to a host that handles `-projectOrderFixture` in a test build with disposable storage. Show ProjectOrderView with exactly Aurora and Borealis in that order, Borealis selected, English labels and the standard Edit menu. The flag has no built-in behavior. Confirm the expected position text appears in the host’s native hierarchy. The test clicks Move Up, checks the boundary and uses Command-Z. Add keyboard traversal separately. Never launch a live document as substitute test data.
- Reproduce the issue before fixing it where possible. Change the specific cause, rerun the same interaction, then one adjacent path. For new features try a broken variant in a disposable fixture. Keep the smallest assertion that catches it. If building fails, isolate the first actionable error and continue independent checks. See [regression testing](regression-testing.md).

## Close the verification gap

Follow [Apple’s testing guide](https://developer.apple.com/documentation/accessibility/performing-accessibility-testing-for-your-app). Exercise the running feature with disposable data and inspect the native hierarchy in each relevant state. When a person is needed, give one precise observation to make. For example, “With VoiceOver, use Priority projects after moving Borealis. Which project receives focus?” Leave the app stable, avoid competing input and wait for the person’s report. Record the method and attribution. If no tester is available, mark that step pending. Use the [reporting guide](reporting.md).
