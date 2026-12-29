// Copyright 2026 Skip
import Foundation
import SkipFuse
import SkipSwiftUI

/// A timeline that redraws every 0.2 seconds beside one whose schedule is paused.
public struct TimelineTestFixture: View {
    public init() {
    }

    public var body: some View {
        VStack {
            TimelineView(.periodic(from: Date(), by: 0.2)) { context in
                Text(verbatim: "\(context.date.timeIntervalSince1970)")
                    .accessibilityIdentifier("timeline-periodic")
            }
            TimelineView(.animation(minimumInterval: 0.2, paused: true)) { context in
                Text(verbatim: "\(context.date.timeIntervalSince1970)")
                    .accessibilityIdentifier("timeline-paused")
            }
        }
    }
}
