import AppKit
import SwiftUI

/// Include SyncMenuExtra(isPaused: $isPaused) alongside a Settings scene.
/// Bind to the same state that controls the app's sync operation.
@available(macOS 14.0, *)
struct SyncMenuExtra: Scene {
    @Binding var isPaused: Bool

    var body: some Scene {
        MenuBarExtra("Project Sync", systemImage: isPaused ? "pause.circle" : "arrow.triangle.2.circlepath") {
            Text(isPaused ? "Sync paused" : "Sync active")
            Toggle("Pause syncing", isOn: $isPaused)
            Divider()
            SettingsLink { Text("Settings…") }
                .keyboardShortcut(",", modifiers: .command)
            Button("Quit Project Sync") { NSApp.terminate(nil) }
                .keyboardShortcut("q", modifiers: .command)
        }
        .menuBarExtraStyle(.menu)
    }
}
