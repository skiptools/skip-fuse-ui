// Copyright 2026 Skip
import SkipSwiftUI

/// Native `monospacedDigit()` on `Text`, on a `Font` and on a container of text, beside plain text.
public struct MonospacedDigitTestFixture: View {
    /// Creates the digit examples.
    public init() {
    }

    /// Renders one text per way of asking for tabular digits, and one that doesn't ask.
    public var body: some View {
        VStack {
            Text("10:42").monospacedDigit().accessibilityIdentifier("digits-text")
            Text("10:42").font(.body.monospacedDigit()).accessibilityIdentifier("digits-font")
            VStack {
                Text("10:42").accessibilityIdentifier("digits-inherited")
            }.monospacedDigit()
            Text("10:42").font(.title.bold().monospacedDigit()).accessibilityIdentifier("digits-bold-title")
            Text("10:42").accessibilityIdentifier("digits-plain")
        }
    }
}
