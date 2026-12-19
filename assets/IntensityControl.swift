import SwiftUI

/// Discrete intensity with a visual meter. The owner supplies a value in 0...5.
@available(macOS 12.0, *)
struct IntensityControl: View {
    @Binding var level: Int

    private func setLevel(_ value: Int) {
        level = min(5, max(0, value))
    }

    var body: some View {
        VStack(alignment: .leading) {
            Text("Intensity: \(level) of 5")
                .accessibilityHidden(true) // Repeated by the slider below.
            HStack(spacing: 4) {
                ForEach(1...5, id: \.self) { segment in
                    Rectangle()
                        .fill(segment <= level ? Color.primary : Color.clear)
                        .border(Color.primary)
                        .frame(height: 16)
                }
            }
            .accessibilityRepresentation {
                Slider(value: Binding(get: { Double(level) },
                                      set: { setLevel(Int($0.rounded())) }),
                       in: 0...5, step: 1) {
                    Text("Intensity")
                }
                .accessibilityValue(Text("\(level) of 5"))
            }
            // Preserve independent, visible keyboard and pointer controls.
            if #available(macOS 13, *) {
                ViewThatFits(in: .horizontal) {
                    HStack { adjustments }.fixedSize(horizontal: true, vertical: false)
                    VStack(alignment: .leading) { adjustments }
                }
            } else {
                VStack(alignment: .leading) { adjustments }
            }
        }
    }

    @ViewBuilder private var adjustments: some View {
        Button("Decrease intensity") { setLevel(level - 1) }.disabled(level <= 0)
        Button("Increase intensity") { setLevel(level + 1) }.disabled(level >= 5)
    }
}
