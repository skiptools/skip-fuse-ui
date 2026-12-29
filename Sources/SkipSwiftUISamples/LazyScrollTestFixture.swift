// Copyright 2026 Skip
import SkipSwiftUI

/// Native lazy containers used to verify initial layout through the Fuse bridge.
public struct LazyScrollTestFixture: View {
    private let container: Int
    private let padded: Bool
    private let onCellEvaluated: (Int) -> Void

    public init(
        container: Int,
        padded: Bool,
        onCellEvaluated: @escaping (Int) -> Void
    ) {
        self.container = container
        self.padded = padded
        self.onCellEvaluated = onCellEvaluated
    }

    public var body: some View {
        switch container {
        case 0:
            scroll(.horizontal) {
                LazyHStack(spacing: 0) { cells }
            }
        case 1:
            scroll(.horizontal) {
                LazyHGrid(rows: [GridItem(.fixed(40))], spacing: 0) { cells }
                    .frame(height: 40)
            }
        case 2:
            scroll(.vertical) {
                LazyVStack(spacing: 0) { cells }
            }
        default:
            scroll(.vertical) {
                LazyVGrid(columns: [GridItem(.fixed(80))], spacing: 0) { cells }
            }
        }
    }

    @ViewBuilder
    private func scroll<Content: View>(
        _ axes: Axis.Set,
        @ViewBuilder content: () -> Content
    ) -> some View {
        if padded {
            ScrollView(axes) {
                content().padding(axes == .horizontal ? .horizontal : .vertical, 8)
            }
        } else {
            ScrollView(axes) {
                content()
            }
        }
    }

    private var cells: some View {
        ForEach(0..<8) { index in
            let _ = onCellEvaluated(index)
            Color.red
                .frame(width: 80, height: 40)
                .accessibilityIdentifier("fuse-cell-\(index)")
        }
    }
}
