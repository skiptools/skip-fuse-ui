// Copyright 2026 Skip
import SkipFuse
import SkipSwiftUI

/// Schedules a repeating calendar notification and reads it back from the pending requests.
public struct CalendarNotificationFixture: View {
    static let identifier = "fixture-calendar"
    @State var summary = "scheduling"

    public init() {
    }

    public var body: some View {
        Text(summary)
            .accessibilityIdentifier("calendar-request")
            .task {
                summary = await Self.roundTrip()
            }
    }

    static func roundTrip() async -> String {
        var components = DateComponents()
        components.hour = 9
        components.minute = 30
        let content = UNMutableNotificationContent()
        content.title = "Morning"
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: UNCalendarNotificationTrigger(dateMatching: components, repeats: true))
        let center = UNUserNotificationCenter.current()
        do {
            try await center.add(request)
        } catch {
            return "add failed"
        }
        let pending = await center.pendingNotificationRequests()
        center.removePendingNotificationRequests(withIdentifiers: [identifier])
        guard let trigger = pending.first(where: { $0.identifier == identifier })?.trigger as? UNCalendarNotificationTrigger else {
            return "no calendar trigger"
        }
        return "\(trigger.dateComponents.hour ?? -1):\(trigger.dateComponents.minute ?? -1) repeats: \(trigger.repeats)"
    }
}
