// Copyright 2026 Skip
import SkipFuse
import SkipSwiftUI

// Native sample views for the transpiled `SkipSwiftUISamplesTests` Compose UI tests.
//
// SkipSwiftUI is a native (Skip Fuse) module, but this package's sample test suite is
// transpiled, so the tests run as Kotlin/JUnit with full access to the Compose testing APIs.
// The transpiled tests construct these views through their generated bridged Kotlin facades
// (this module sets `bridging: true`, so all public API is auto-bridged), render them with
// `createComposeRule`, and interact through Compose semantics (clicks, size and text
// assertions) — exercising the complete native loop: bridged body evaluation, native
// `@State` storage, `withAnimation` provenance priming, and the SkipUI Compose rendering of
// the bridged tree.

/// Sample: two rects driven by separate `@State` slots, one toggled inside
/// `withAnimation` and one outside, plus a plain-toggle control.
public struct AnimatedSquaresTestFixture: View {
    @State var animated = false
    @State var unrelated = false

    public init() {
    }

    public var body: some View {
        VStack {
            Color.red
                .frame(width: animated ? 300.0 : 100.0, height: 50.0)
                .accessibilityIdentifier("animated-rect")
            Color.green
                .frame(width: unrelated ? 300.0 : 100.0, height: 50.0)
                .accessibilityIdentifier("unrelated-rect")
            // The two-square pattern: one state toggled inside withAnimation, one outside.
            Button("animate") {
                withAnimation(.linear(duration: 1.0)) {
                    animated.toggle()
                }
                unrelated.toggle()
            }
            .accessibilityIdentifier("animate-button")
            // Plain toggle with no withAnimation: the rect must snap.
            Button("snap") {
                animated.toggle()
            }
            .accessibilityIdentifier("snap-button")
        }
    }
}

/// Minimal static sample for smoke-testing that a bridged native view renders.
public struct LabelTestFixture: View {
    public init() {
    }

    public var body: some View {
        Text("native-hello")
            .accessibilityIdentifier("native-label")
    }
}

/// Sample: a label bound to an `Int` state incremented by a button — verifies state-driven
/// text updates flowing through the bridge on each recomposition.
public struct CounterTestFixture: View {
    @State var count = 0

    public init() {
    }

    public var body: some View {
        VStack {
            Text("count: \(count)")
                .accessibilityIdentifier("counter-label")
            Button("increment") {
                count += 1
            }
            .accessibilityIdentifier("increment-button")
        }
    }
}

/// Sample: a custom `ButtonStyle` whose body reads `@Environment(\.isEnabled)` declared on the style
/// itself, and a `PrimitiveButtonStyle` that wraps `Button(configuration)` — verifies bridged style
/// bodies, actions routed through both style kinds, and environment syncing into non-view types,
/// with `.disabled` applied both outside and inside `.buttonStyle`.
public struct ButtonStyleTestFixture: View {
    @State var count = 0
    @State var isDisabled = false

    public init() {
    }

    public var body: some View {
        VStack {
            Text("count: \(count)")
                .accessibilityIdentifier("style-counter-label")
            Button("styled") {
                count += 1
            }
            .buttonStyle(SampleButtonStyle())
            .disabled(isDisabled)
            .accessibilityIdentifier("styled-button")
            Button("primitive") {
                count += 10
            }
            .buttonStyle(SamplePrimitiveButtonStyle())
            .accessibilityIdentifier("primitive-button")
            Button("inner-disabled") {
                count += 100
            }
            .disabled(isDisabled)
            .buttonStyle(SampleButtonStyle())
            .accessibilityIdentifier("inner-disabled-button")
            Button("disable") {
                isDisabled.toggle()
            }
            .accessibilityIdentifier("disable-button")
        }
    }
}

// SKIP @nobridge
public struct SampleButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) var isEnabled

    public init() {
    }

    public func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
            Text(isEnabled ? "enabled" : "disabled")
                .accessibilityIdentifier("styled-button-state")
        }
        .padding()
        .opacity(configuration.isPressed ? 0.5 : 1.0)
    }
}

struct SamplePrimitiveButtonStyle: PrimitiveButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button(configuration)
            .padding()
    }
}

public struct PrivateCounterTestFixture: View {
    @State private var count = 0
    @Environment(\.layoutDirection) private var layoutDirection

    public init() {
    }

    public var body: some View {
        VStack {
            Text("count: \(count) dir: \(layoutDirection == .leftToRight ? "ltr" : "rtl")")
                .accessibilityIdentifier("private-counter-label")
            Button("increment") {
                count += 1
            }
            .accessibilityIdentifier("private-increment-button")
        }
    }
}

/// Observable model for the `@Observable` provenance samples.
@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
@Observable
final class ObservableSquaresModel {
    var animatedWidth = 100.0
    var unrelatedWidth = 100.0
}

/// Sample: two rects driven by properties of an `@Observable` model held in `@State`; the
/// button mutates one property inside `withAnimation` and one outside in the same handler.
@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
public struct ObservableSquaresTestFixture: View {
    @State var model = ObservableSquaresModel()

    public init() {
    }

    public var body: some View {
        VStack {
            Color.red
                .frame(width: model.animatedWidth, height: 50.0)
                .accessibilityIdentifier("obs-animated-rect")
            Color.green
                .frame(width: model.unrelatedWidth, height: 50.0)
                .accessibilityIdentifier("obs-unrelated-rect")
            Button("animate") {
                model.unrelatedWidth = 300.0
                withAnimation(.linear(duration: 1.0)) {
                    model.animatedWidth = 300.0
                }
            }
            .accessibilityIdentifier("obs-animate-button")
        }
    }
}

/// Sample: same two-square invariant, but the reading child receives the observable through
/// the SwiftUI environment (`.environment(model)` + `@Environment(Model.self)`).
@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
public struct ObservableEnvironmentSquaresTestFixture: View {
    @State var model = ObservableSquaresModel()

    public init() {
    }

    public var body: some View {
        VStack {
            ObservableEnvironmentTile()
            Button("animate") {
                model.unrelatedWidth = 300.0
                withAnimation(.linear(duration: 1.0)) {
                    model.animatedWidth = 300.0
                }
            }
            .accessibilityIdentifier("obs-env-animate-button")
        }
        .environment(model)
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
struct ObservableEnvironmentTile: View {
    @Environment(ObservableSquaresModel.self) var model: ObservableSquaresModel

    var body: some View {
        VStack {
            Color.red
                .frame(width: model.animatedWidth, height: 50.0)
                .accessibilityIdentifier("obs-env-animated-rect")
            Color.green
                .frame(width: model.unrelatedWidth, height: 50.0)
                .accessibilityIdentifier("obs-env-unrelated-rect")
        }
    }
}

/// Sample: a button that toggles whether a label exists in the tree at all — verifies
/// structural recomposition (bridged node insertion and removal), not just value updates.
public struct ConditionalContentTestFixture: View {
    @State var shown = false

    public init() {
    }

    public var body: some View {
        VStack {
            if shown {
                Text("now you see me")
                    .accessibilityIdentifier("conditional-label")
            }
            Button("toggle") {
                shown.toggle()
            }
            .accessibilityIdentifier("toggle-button")
        }
    }
}

/// Verifies that `androidEquatable` preserves full Swift equality when an `Identifiable` value
/// changes without changing its ID.
public struct AndroidEquatableIdentityTestFixture: View {
    struct Model: Identifiable, Equatable {
        let id: Int
        var title: String
    }

    @State var model = Model(id: 1, title: "A")

    public init() {
    }

    public var body: some View {
        VStack {
            Text(model.title)
                .accessibilityIdentifier("android-equatable-identity-title")
                .androidEquatable(recomposeOverride: model)
            Button("update title") {
                model.title = "B"
            }
            .accessibilityIdentifier("android-equatable-identity-update")
        }
    }
}

/// Sample: a number field bound to an `Int` through `TextField(value:format:)`.
public struct FormattedTextFieldTestFixture: View {
    @State var dose = 7
    @State var note = ""

    public init() {
    }

    public var body: some View {
        VStack {
            TextField("Dose", value: $dose, format: .number)
                .accessibilityIdentifier("dose-field")
            TextField("Note", text: $note)
                .accessibilityIdentifier("note-field")
            Text("dose: \(dose)")
                .accessibilityIdentifier("dose-value")
        }
    }
}

/// Sample: a scroll view that shows each phase it changes to, and its velocity as it starts to decelerate.
public struct ScrollPhaseTestFixture: View {
    @State var phases: [String] = []
    @State var velocity = 0.0

    public init() {
    }

    public var body: some View {
        VStack {
            Text(phases.joined(separator: " "))
                .accessibilityIdentifier("scroll-phases")
            Text(verbatim: "\(velocity)")
                .accessibilityIdentifier("scroll-velocity")
            ScrollView {
                VStack(spacing: 0.0) {
                    ForEach(0..<60) { index in
                        Text("Row \(index)")
                            .frame(height: 56.0)
                    }
                }
            }
            .accessibilityIdentifier("scroll-phase-scroller")
            .onScrollPhaseChange { _, newPhase, context in
                if newPhase == .decelerating {
                    velocity = Double(context.velocity?.dy ?? 0.0)
                }
            }
            .onScrollPhaseChange { _, newPhase in
                phases.append(String(describing: newPhase))
            }
            .frame(height: 300.0)
        }
    }
}

final class EnvironmentReprovideObject {
    let name: String

    init(name: String) {
        self.name = name
    }
}

final class EnvironmentReprovideCounter {
    var count = 0
}

struct EnvironmentReprovideObjectKey : EnvironmentKey {
    static var defaultValue: EnvironmentReprovideObject? { nil }
}

struct EnvironmentReprovideNumberKey : EnvironmentKey {
    static var defaultValue: Int { 0 }
}

extension EnvironmentValues {
    var reprovideObject: EnvironmentReprovideObject? {
        get { self[EnvironmentReprovideObjectKey.self] }
        set { self[EnvironmentReprovideObjectKey.self] = newValue }
    }

    var reprovideNumber: Int {
        get { self[EnvironmentReprovideNumberKey.self] }
        set { self[EnvironmentReprovideNumberKey.self] = newValue }
    }
}

/// Re-evaluates a view that provides an object and a `Hashable` value to the environment, and
/// swaps each value back and forth. The reader sits in its own composition, so only an environment
/// change re-evaluates it.
public struct EnvironmentReprovideTestFixture: View {
    @State var ticks = 0
    @State var objectA = EnvironmentReprovideObject(name: "a")
    @State var objectB = EnvironmentReprovideObject(name: "b")
    @State var usesObjectB = false
    @State var number = 1
    @State var evaluations = EnvironmentReprovideCounter()

    public init() {
    }

    public var body: some View {
        VStack {
            Text("\(ticks)")
                .accessibilityIdentifier("reprovide-ticks")
            EnvironmentReprovideReader(evaluations: evaluations)
                .androidCompositionBoundary(id: "reprovide-reader")
            Button("tick") {
                ticks += 1
            }
            .accessibilityIdentifier("reprovide-tick-button")
            Button("swap object") {
                usesObjectB.toggle()
            }
            .accessibilityIdentifier("reprovide-object-button")
            Button("swap number") {
                number = number == 1 ? 2 : 1
            }
            .accessibilityIdentifier("reprovide-number-button")
        }
        .environment(\.reprovideObject, usesObjectB ? objectB : objectA)
        .environment(\.reprovideNumber, number)
    }
}

struct EnvironmentReprovideReader: View {
    @Environment(\.reprovideObject) var object
    @Environment(\.reprovideNumber) var number
    let evaluations: EnvironmentReprovideCounter

    var body: some View {
        let _ = evaluations.count += 1
        VStack {
            Text(object?.name ?? "none")
                .accessibilityIdentifier("reprovide-object")
            Text("\(number)")
                .accessibilityIdentifier("reprovide-number")
            Text("\(evaluations.count)")
                .accessibilityIdentifier("reprovide-evaluations")
        }
    }
}
