// Copyright 2026 Skip
import XCTest
import Foundation
#if !SKIP
@testable import SkipSwiftUI
#endif

final class TimelineScheduleTests: XCTestCase {
    #if !SKIP
    private let start = Date(timeIntervalSinceReferenceDate: 1_000_000.0)

    /// The schedule's first dates from `date`, in milliseconds after `start`.
    private func dates<S: TimelineSchedule>(_ schedule: S, from date: Date, count: Int) -> [TimeInterval] {
        return schedule.entries(from: date, mode: .normal).prefix(count).map { ($0.timeIntervalSince(start) * 1000.0).rounded() }
    }

    func testPeriodicEntriesStayOnTheScheduleGrid() {
        let schedule = PeriodicTimelineSchedule.periodic(from: start, by: 2.0)
        XCTAssertEqual(dates(schedule, from: start.addingTimeInterval(-5.0), count: 3), [0.0, 2000.0, 4000.0])
        XCTAssertEqual(dates(schedule, from: start.addingTimeInterval(5.0), count: 3), [4000.0, 6000.0, 8000.0])
        XCTAssertEqual(schedule.nextDate(after: start.addingTimeInterval(5.0))?.timeIntervalSince(start), 6.0)
        XCTAssertEqual(schedule.nextDate(after: start.addingTimeInterval(6.0))?.timeIntervalSince(start), 8.0)
        XCTAssertEqual(dates(PeriodicTimelineSchedule.periodic(from: start, by: 0.0), from: start, count: 3), [0.0])
    }

    func testEveryMinuteEntriesStartEachMinute() throws {
        let minute = try XCTUnwrap(Calendar.current.dateInterval(of: .minute, for: start)).start
        let schedule = EveryMinuteTimelineSchedule.everyMinute
        let entries = Array(schedule.entries(from: minute.addingTimeInterval(20.0), mode: .normal).prefix(3))
        XCTAssertEqual(entries, [minute, minute.addingTimeInterval(60.0), minute.addingTimeInterval(120.0)])
        XCTAssertEqual(schedule.nextDate(after: minute.addingTimeInterval(20.0)), minute.addingTimeInterval(60.0))
    }

    func testAnimationEntriesFollowTheMinimumIntervalUntilPaused() {
        XCTAssertEqual(dates(AnimationTimelineSchedule.animation(minimumInterval: 0.5), from: start, count: 3), [0.0, 500.0, 1000.0])
        XCTAssertEqual(dates(AnimationTimelineSchedule.animation(minimumInterval: 0.0), from: start, count: 2), [0.0, 17.0])
        XCTAssertEqual(dates(AnimationTimelineSchedule.animation, from: start, count: 2), [0.0, 17.0])
        XCTAssertEqual(dates(AnimationTimelineSchedule.animation(paused: true), from: start, count: 3), [0.0])
        XCTAssertNil(AnimationTimelineSchedule.animation(paused: true).nextDate(after: start))
    }

    func testExplicitEntriesAreTheGivenDates() {
        let schedule = ExplicitTimelineSchedule([start, start.addingTimeInterval(3.0)])
        XCTAssertEqual(dates(schedule, from: start.addingTimeInterval(100.0), count: 5), [0.0, 3000.0])
        XCTAssertEqual(schedule.nextDate(after: start.addingTimeInterval(1.0)), start.addingTimeInterval(3.0))
        XCTAssertNil(schedule.nextDate(after: start.addingTimeInterval(3.0)))
    }

    func testScheduleChangesAreVisibleToTheTimeline() {
        XCTAssertNotEqual(AnimationTimelineSchedule.animation(paused: true).restartKey, AnimationTimelineSchedule.animation(paused: false).restartKey)
        XCTAssertNotEqual(PeriodicTimelineSchedule.periodic(from: start, by: 1.0).restartKey, PeriodicTimelineSchedule.periodic(from: start, by: 2.0).restartKey)
    }

    func testPeriodicScheduleRebuiltWithANewStartKeepsTheTimeline() {
        // `.periodic(from: .now, by: 60)` in a body takes a new start date on each render.
        XCTAssertEqual(PeriodicTimelineSchedule.periodic(from: start, by: 60.0).restartKey, PeriodicTimelineSchedule.periodic(from: start.addingTimeInterval(1.0), by: 60.0).restartKey)
    }
    #endif
}
