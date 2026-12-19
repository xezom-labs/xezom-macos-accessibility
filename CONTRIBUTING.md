# Contributing to Xezom macOS Accessibility

You can help without writing Swift. Tell us about a task, where it became difficult and what would have helped. A few sentences are enough. Personal medical information, video and screenshots are never required.

## Choose a starting point

- [Open an issue](https://github.com/xezom-labs/xezom-macos-accessibility/issues/new/choose) for a bug, an accessibility improvement, a new idea, documentation, testing feedback or localization. Search [existing issues](https://github.com/xezom-labs/xezom-macos-accessibility/issues) first if you can.
- For a small correction, open a pull request directly. For a new workflow, dependency or change to skill selection, discuss the idea in an issue first so we can agree on scope.
- Follow our [code of conduct](CODE_OF_CONDUCT.md). Report sensitive concerns [privately](SECURITY.md). Public posts should use fictional examples and omit private code and identifying details.

We welcome native SwiftUI and AppKit patterns, Apple documentation, assistive technology experience, translations, agent compatibility and regression checks. The goal is to build accessible Mac interfaces during development. App-wide certification, severity scoring, evidence management, commercial integrations and account services fall outside this skill.

## Propose a change

1. Fork the repository to your GitHub account. Create a branch from the latest main in your fork. For a small documentation edit, GitHub’s web editor can guide you through this.
2. Make one focused change. Explain the user task and link relevant Apple guidance for API or design claims. Distinguish a recommendation from a requirement. Use original examples that you have permission to contribute under the [MIT license](LICENSE).
3. Run the checks that fit your change. Explain anything you could not run. A Mac is optional for submitting feedback or documentation.
4. Open a pull request from your branch to [the project’s main branch](https://github.com/xezom-labs/xezom-macos-accessibility/pulls). Link any related issue. To address review feedback, push updates to the same branch.

## Check your work

From the repository root, run the following with Ruby and, for Swift, Xcode with Swift 6 on an Apple silicon Mac.

```sh
ruby scripts/validate.rb
xcrun swiftc -swift-version 6 -target arm64-apple-macosx12.0 -typecheck assets/*.swift
```

To include development previews, exercise reordering and check AppKit controls without a host app, run these checks from the repository root.

```sh
xcrun swiftc -swift-version 6 -D DEBUG -target arm64-apple-macosx12.0 -typecheck assets/*.swift
checks="$(mktemp -d)"
xcrun swiftc -swift-version 6 assets/ProjectOrder.swift tests/ProjectOrderChecks.swift -o "$checks/order" && "$checks/order"
xcrun swiftc -swift-version 6 assets/AccessibleTextField.swift assets/InsetFocusButton.swift assets/FocusRestoration.swift tests/AppKitChecks.swift -o "$checks/appkit" && "$checks/appkit"
```

The workflow runs the package, Swift, model and [AppKit checks](tests/AppKitChecks.swift) on pull requests. The AppKit test simulates key-window status and uses real fields. Check actual sheet dismissal, keyboard focus and focus-ring drawing in the running app. The [UI test](tests/ProjectOrderUITests.swift) is a template for a [configured app target](references/development.md). First-time contributors may need a maintainer to approve the workflow run. For instruction changes, try the relevant [evaluation scenarios](tests/evaluation-scenarios.md) in a fresh session. For interaction changes, describe the [regression checks](references/regression-testing.md) you tried. Say what you actually heard, saw or operated. Compilation alone cannot establish assistive technology behavior.

## Review and credit

Xezom maintainers consider scope, Apple guidance, usability, tests and compatibility. They may ask for revisions, merge the change or explain why it does not fit. Passing checks do not guarantee acceptance. Maintainers handle version tags and releases. GitHub records contributions in the pull request history. Let us know if you prefer a particular public credit or would like to skip additional acknowledgments.
