// Copyright 2026 Skip
import SkipFuse
import SkipSwiftUI

/// Mixed colors drawn as squares, beside the colors they should match.
public struct ColorMixTestFixture: View {
    public init() {
    }

    public var body: some View {
        VStack(spacing: 0.0) {
            square(Color.black.mix(with: .white, by: 0.5, in: .device), tag: "mix-device")
            square(Color.black.mix(with: .white, by: 0.5), tag: "mix-perceptual")
            square(Color.red.mix(with: .blue, by: 1.0), tag: "mix-scheme")
            square(Color.blue, tag: "mix-scheme-expected")
        }
    }

    private func square(_ color: Color, tag: String) -> some View {
        color
            .frame(width: 20.0, height: 20.0)
            .accessibilityIdentifier(tag)
    }
}
