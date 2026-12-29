// Copyright 2026 Skip
import SkipFuse
import SkipSwiftUI

/// Squares filled with each hierarchical style over white, so their drawn opacities can be measured.
public struct HierarchicalStylesTestFixture: View {
    public init() {
    }

    public var body: some View {
        VStack(spacing: 0.0) {
            square(.primary, tag: "style-primary")
            square(.secondary, tag: "style-secondary")
            square(.tertiary, tag: "style-tertiary")
            square(.quaternary, tag: "style-quaternary")
        }
    }

    private func square(_ style: HierarchicalShapeStyle, tag: String) -> some View {
        Rectangle()
            .fill(style)
            .frame(width: 20.0, height: 20.0)
            .background(Color.white)
            .accessibilityIdentifier(tag)
    }
}
