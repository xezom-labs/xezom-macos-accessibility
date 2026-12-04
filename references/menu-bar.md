# Mac menu bar utilities

Identify whether the utility has a normal window, a Dock icon or only a status item. Preserve the existing app lifecycle. Removing the only entry point can leave someone unable to reopen the interface. Avoid changing activation policy or hiding the Dock icon just to add a menu.

## Choose an entry point

- For commands, prefer a native [MenuBarExtra](https://developer.apple.com/documentation/swiftui/menubarextra) on macOS 13 or later. With an image initializer, supply a concise localized title identifying the utility. Keep the name stable through status changes. Expose the current state in text and in the relevant control’s state, even when the icon changes.
- [SyncMenuExtra.swift](../assets/SyncMenuExtra.swift) uses a macOS 14+ [SettingsLink](https://developer.apple.com/documentation/swiftui/settingslink) and requires a Settings scene. Bind the toggle to the real model. Keep Settings reachable when present and include a named Quit command for a standalone utility. On older targets reuse the app’s supported settings action.
- In an AppKit app, keep a strong reference to the NSStatusItem, name an image-only status button with a localized accessibility label, and use an NSMenu for commands. Keep a separate status value if useful. Check that the item exposes its name and actions while other apps are active.

## When a panel is necessary

For fields or richer controls, consider a window-style extra or an existing AppKit popover. Put initial focus on a useful control when opened by keyboard. Keep Tab and Shift-Tab inside the intended interaction, provide a reachable dismissal path and test Escape. On close, let the system restore the prior context. Avoid activating an unrelated window or jumping back to the panel on a background update.

## Exercise the utility

From another app, use the configured macOS shortcut for moving focus to status menus. Find the item by name, open it by keyboard and use arrows for menu commands or Tab for a panel. Change one setting and reopen to verify its persisted or current state. Check dismissal, Settings and return from Settings. Verify Quit on a disposable test process only. Check VoiceOver discovery separately and confirm status changes remain legible without relying on the symbol alone.
