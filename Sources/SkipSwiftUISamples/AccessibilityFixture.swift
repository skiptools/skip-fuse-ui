// Copyright 2026 Skip
import SkipFuse
import SkipSwiftUI

/// Native accessibility hints in each of their forms, read back from Compose semantics.
public struct AccessibilityHintTestFixture: View {
    public init() {
    }

    public var body: some View {
        VStack {
            Text("Delete")
                .accessibilityHint(Text("Removes the dose"))
                .accessibilityIdentifier("hint-text")
            Text("Archive")
                .accessibilityHint("Moves the dose to the archive")
                .accessibilityIdentifier("hint-key")
            Text("Share")
                .accessibilityHint(String("Sends the dose to a friend"))
                .accessibilityIdentifier("hint-string")
            Text("Hidden")
                .accessibilityHint(Text("Never read"), isEnabled: false)
                .accessibilityIdentifier("hint-disabled")
        }
    }
}
