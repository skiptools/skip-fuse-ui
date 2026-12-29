// Copyright 2026 Skip
import XCTest
import Foundation
#if !SKIP
@testable import SkipSwiftUI
#endif

final class NotificationTriggerTests: XCTestCase {
    #if !SKIP
    private let now = Date(timeIntervalSinceReferenceDate: 800_000_000)

    func testTriggerNotYetScheduledFiresOneIntervalFromNow() {
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 90, repeats: false)
        XCTAssertEqual(trigger.nextTriggerDate(at: now), now.addingTimeInterval(90))
    }

    func testPendingTriggerFiresOnItsSavedDate() {
        let fireDate = now.addingTimeInterval(30)
        for repeats in [false, true] {
            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 90, repeats: repeats, fireDate: fireDate)
            XCTAssertEqual(trigger.nextTriggerDate(at: now), fireDate)
        }
    }

    func testFiredTriggerThatDoesNotRepeatHasNoNextDate() {
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 90, repeats: false, fireDate: now.addingTimeInterval(-1))
        XCTAssertNil(trigger.nextTriggerDate(at: now))
        let firingNow = UNTimeIntervalNotificationTrigger(timeInterval: 90, repeats: false, fireDate: now)
        XCTAssertNil(firingNow.nextTriggerDate(at: now))
    }

    func testFiredRepeatingTriggerFiresOnTheNextPeriod() {
        let fireDate = now.addingTimeInterval(-200)
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 90, repeats: true, fireDate: fireDate)
        XCTAssertEqual(trigger.nextTriggerDate(at: now), fireDate.addingTimeInterval(270))
        let onThePeriod = UNTimeIntervalNotificationTrigger(timeInterval: 90, repeats: true, fireDate: now.addingTimeInterval(-180))
        XCTAssertEqual(onThePeriod.nextTriggerDate(at: now), now.addingTimeInterval(90))
    }
    #endif
}
