// Copyright 2026 Skip
import SkipFuse
import SkipSwiftUI

public struct ModifierContentFixture: View {
    @State var count = 0

    public init() {
    }

    public var body: some View {
        VStack {
            Button("Increment") { count += 1 }
                .accessibilityIdentifier("increment")
            Text("count: \(count)")
                .accessibilityIdentifier("modified")
                .modifier(DeferredContentModifier())
        }
    }
}

struct DeferredContentModifier: ViewModifier {
    func body(content: Content) -> some View {
        ScrollViewReader { _ in
            content
        }
    }
}
