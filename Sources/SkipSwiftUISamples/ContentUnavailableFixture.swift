// Copyright 2026 Skip
import SkipFuse
import SkipSwiftUI

/// Each form of `ContentUnavailableView` in turn, as each fills the space it is offered.
public struct ContentUnavailableTestFixture: View {
    @State var form = 0
    @State var retried = false

    public init() {
    }

    public var body: some View {
        VStack {
            Button("Next Form") {
                form += 1
            }
            .accessibilityIdentifier("unavailable-next")
            switch form {
            case 0:
                ContentUnavailableView {
                    Label("No Mail", systemImage: "envelope")
                } description: {
                    Text("New mail appears here.")
                } actions: {
                    Button(retried ? "Retried" : "Retry") {
                        retried = true
                    }
                    .accessibilityIdentifier("unavailable-retry")
                }
            case 1:
                ContentUnavailableView("No Doses", systemImage: "star", description: Text("Logged doses appear here."))
            case 2:
                ContentUnavailableView.search(text: "zzz")
            default:
                ContentUnavailableView.search
            }
        }
    }
}
