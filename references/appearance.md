# Accessible appearance on Mac

Apply the relevant sections to the requested feature. The [export status example](../assets/ExportStatus.swift) combines all five decisions in one SwiftUI view. The host supplies the export state, a localized detail message and, optionally, its reading font.

## Give SF Symbols the right job

Decide what information disappears when you remove the image.

- **Action** — Use a native button with a localized label, such as `Button { refresh() } label: { Label("Refresh", systemImage: "arrow.clockwise") }`. If space requires an [icon-only style](https://developer.apple.com/documentation/swiftui/labelstyle/icononly), keep the title in the label. In AppKit, name an image-only NSButton with `setAccessibilityLabel`. Keep its role and action.
- **State** — Give the state a readable name such as “Sync paused.” For a toggle, expose the native on/off value. Choose symbols supported by the minimum OS and keep a text fallback when the image is unavailable.
- **Decoration** — If adjacent text already says the same thing, hide just the redundant image with `.accessibilityHidden(true)` or set the decorative NSImageView’s accessibility element flag to false. Keep the parent and any actions reachable.

Inspect the resulting control for one useful name. Check that the symbol’s asset identifier never becomes the spoken action.

## Make color optional

Start with semantic foregrounds and backgrounds such as SwiftUI `.primary` and AppKit `.labelColor`. Use text, a shape or a pattern to distinguish states even with color removed. For example, pair a warning triangle with “Export failed” and a checkmark with “Export complete.” Keep that distinction in every configuration.

Use [Differentiate Without Color](https://developer.apple.com/documentation/swiftui/environmentvalues/accessibilitydifferentiatewithoutcolor) to reinforce cues where needed. For Increase Contrast, check `colorSchemeContrast` or AppKit’s `accessibilityDisplayShouldIncreaseContrast`. Consider a solid border or more distinct surface. Inspect meaningful text, symbols and boundaries against the rendered background in both appearances, including disabled and selected states. Measure uncertain combinations with a contrast tool. See [Apple’s color guidance](https://developer.apple.com/design/human-interface-guidelines/color).

## Reduce motion without losing the result

Read [accessibilityReduceMotion](https://developer.apple.com/documentation/swiftui/environmentvalues/accessibilityreducemotion) where motion originates. Replace a slide, zoom or repeated pulse with an immediate state change or a gentle fade when appropriate. Scope animations to the affected decoration. Suppress inherited animations for that subtree when needed. Stop an existing loop when the preference changes.

In AppKit, take the direct property update path instead of animating through an animator proxy when motion is reduced. Keep the same final state, focus and available actions on both paths. Perform essential work independently of animation completion callbacks. Try toggling the preference in a test fixture during an update and check that completion still happens once.

## Provide an opaque surface

Use [accessibilityReduceTransparency](https://developer.apple.com/documentation/swiftui/environmentvalues/accessibilityreducetransparency) for custom materials. First check how the system-provided surface responds. For a custom translucent panel, replace the background with a fully opaque semantic fill and preserve its shape, padding and content. In AppKit, replace or hide the visual effect behind the content and draw an opaque backing view. Keep controls in the same hierarchy so editing and focus survive.

Check a busy backdrop and both appearances. Verify foreground text stays legible and underlying content stops showing through. Test this preference independently of Reduce Motion.

## Let larger text reflow

Use [system text styles](https://developer.apple.com/design/human-interface-guidelines/typography) and honor the app’s reading-size control where available. Check what the target Mac app actually supports. A SwiftUI Dynamic Type preview alone cannot demonstrate the effect of a Mac setting.

Let labels wrap, remove fixed text heights and allow rows to grow. In SwiftUI, use `.fixedSize(horizontal: false, vertical: true)` for a wrapping label whose parent can grow. Move actions below long text when horizontal space runs out. In AppKit, use a wrapping NSTextField with a constrained width and content-driven height. Recalculate cached row heights when the font or width changes. Provide scrolling where the window has a height limit.

Try the largest supported font, a long translation and the narrowest supported window together. Verify the full error and its recovery action remain readable and reachable by keyboard. Keep a useful minimum size for input controls.

## Verify preference changes

SwiftUI environment reads should update the view in place. In AppKit, read the relevant flags on `NSWorkspace.shared` initially and again on [display option changes](https://developer.apple.com/documentation/appkit/nsworkspace/accessibilitydisplayoptionsdidchangenotification) from its notification center. Refresh affected views on the main thread and scope observation to their lifetime. Re-resolve cached colors when appearance changes.

SwiftUI exposes these accessibility preferences as read-only environment values. To simulate them, pass explicit values into a test fixture or a child view that takes ordinary parameters. Exercise each preference alone and in combination. Label simulated results and check actual preference changes separately. Ask before changing someone’s system preferences.
