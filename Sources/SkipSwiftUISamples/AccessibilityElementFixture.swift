// Copyright 2026 Skip
import SkipSwiftUI

/// Native `accessibilityElement(children:)` in each of its behaviors, read through the Compose semantics tree.
public struct AccessibilityElementTestFixture: View {
    /// Creates one row per child behavior.
    public init() {
    }

    /// Renders a combined row, an ignored row with its own label, the default behavior, and a containing row.
    public var body: some View {
        VStack {
            row("Combined").accessibilityElement(children: .combine).accessibilityIdentifier("element-combine")
            row("Ignored").accessibilityElement(children: .ignore)
                .accessibilityLabel("Ignored, 400 milligrams").accessibilityIdentifier("element-ignore")
            row("Default").accessibilityElement().accessibilityIdentifier("element-default")
            row("Contained").accessibilityElement(children: .contain).accessibilityIdentifier("element-contain")
        }
    }

    private func row(_ name: String) -> some View {
        VStack {
            Text(name)
            Text("400 mg")
            Button("Log \(name)") { }
        }
    }
}
