// Copyright 2026 Skip
import XCTest

#if !SKIP
import Foundation
@testable import SkipSwiftUI
@testable import SkipUI

/// The values that SkipUI's bridged `onScrollPhaseChange` passes, which are read by position.
final class ScrollPhaseBridgingTests: XCTestCase {
    func testPhasesMatchSkipUI() {
        let phases: [(SkipUI.ScrollPhase, SkipSwiftUI.ScrollPhase)] = [(.idle, .idle), (.tracking, .tracking), (.interacting, .interacting), (.decelerating, .decelerating), (.animating, .animating)]
        for (bridged, phase) in phases {
            XCTAssertEqual(SkipSwiftUI.ScrollPhase(bridgedRawValue: bridged.rawValue), phase)
        }
    }

    /// The velocity follows all of the geometry's values, including the visible size.
    func testContextReadsGeometryAndVelocity() {
        let geometry = SkipUI.ScrollGeometry(contentOffset: CGPoint(x: 1.0, y: 2.0), contentSize: CGSize(width: 300.0, height: 4000.0), contentInsets: SkipUI.EdgeInsets(top: 5.0, leading: 6.0, bottom: 7.0, trailing: 8.0), containerSize: CGSize(width: 300.0, height: 600.0))
        let context = SkipSwiftUI.ScrollPhaseChangeContext(bridgedValues: geometry.bridgedValues + [0.5, -1.5])
        XCTAssertEqual(context.velocity?.dx, 0.5)
        XCTAssertEqual(context.velocity?.dy, -1.5)
        XCTAssertEqual(context.geometry.contentOffset, geometry.contentOffset)
        XCTAssertEqual(context.geometry.contentSize, geometry.contentSize)
        XCTAssertEqual(context.geometry.containerSize, geometry.containerSize)
        XCTAssertEqual(context.geometry.visibleRect, geometry.visibleRect)
    }
}
#endif
