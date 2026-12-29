// Copyright 2026 Skip
import XCTest
import Foundation
#if !SKIP
@testable import SkipSwiftUI
#endif

final class ColorTests: XCTestCase {
    #if !SKIP
    func testMixKeepsItsColorsFractionAndColorSpace() {
        let mix = Color.red.mix(with: .blue, by: 0.25)
        XCTAssertEqual(mix, Color.red.mix(with: .blue, by: 0.25, in: .perceptual))
        XCTAssertEqual(mix.spec, ColorSpec(.mix(Color.red.spec, Color.blue.spec, 0.25, .perceptual)))
        XCTAssertNotEqual(mix, Color.red.mix(with: .blue, by: 0.5))
        XCTAssertNotEqual(mix, Color.red.mix(with: .green, by: 0.25))
        XCTAssertNotEqual(mix, Color.red.mix(with: .blue, by: 0.25, in: .device))
        XCTAssertEqual(mix.opacity(0.5).spec.opacity, 0.5)
    }
    #endif
}
