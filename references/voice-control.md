# Voice Control

Start with the visible localized name. Give icon-only actions a concise accessible name. For repeated actions, include context people can identify, such as the document name. Check that adjacent controls do not compete for the same alternate phrase.

If an action needs a second spoken name, keep the visible title first in [accessibilityInputLabels](https://developer.apple.com/documentation/swiftui/view/accessibilityinputlabels%28_%3A%29). The [SpokenButton example](../assets/SpokenButton.swift) preserves the native Button action. An alias does not replace the accessibility label. Ordinary Voice Control operation uses the system service and does not require adding audio capture to the app.

With Voice Control enabled, show names, then speak the visible name and each alias separately in the supported language. Return to the same starting state each time. Confirm the intended action fires once. A names overlay alone cannot establish recognition.
