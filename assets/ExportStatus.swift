import AppKit
import SwiftUI

/// Supply a localized detail and the app's reading font, if it has one.
/// Keep the same view in place as the export state changes.
@available(macOS 12.0, *)
struct ExportStatus: View {
    enum Phase {
        case exporting, complete, failed

        var title: LocalizedStringKey {
            switch self {
            case .exporting: return "Exporting"
            case .complete: return "Export complete"
            case .failed: return "Export failed"
            }
        }

        var symbol: String {
            switch self {
            case .exporting: return "square.and.arrow.up"
            case .complete: return "checkmark.circle"
            case .failed: return "exclamationmark.triangle"
            }
        }
    }

    let phase: Phase
    let detail: LocalizedStringKey
    var readingFont: Font = .body

    @Environment(\.accessibilityDifferentiateWithoutColor) private var differentiate
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.colorSchemeContrast) private var contrast

    private var surface: AnyShapeStyle {
        if reduceTransparency {
            return AnyShapeStyle(Color(nsColor: .windowBackgroundColor))
        }
        return AnyShapeStyle(.regularMaterial)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline) {
                Image(systemName: phase.symbol)
                    .accessibilityHidden(true)
                    .foregroundColor(differentiate || contrast == .increased ? .primary : .accentColor)
                    .scaleEffect(phase == .exporting ? 0.85 : 1)
                    .animation(reduceMotion ? nil : .easeOut(duration: 0.2), value: phase)
                    .transaction { transaction in
                        if reduceMotion { transaction.animation = nil }
                    }
                Text(phase.title).bold()
            }
            Text(detail)
        }
        .font(readingFont)
        .lineLimit(nil)
        .foregroundColor(.primary)
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(surface, in: RoundedRectangle(cornerRadius: 10))
        .overlay {
            if contrast == .increased {
                RoundedRectangle(cornerRadius: 10).strokeBorder(.primary, lineWidth: 2)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
            }
        }
    }
}
