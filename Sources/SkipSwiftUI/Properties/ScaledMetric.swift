// Copyright 2025-2026 Skip
import SkipUI

@frozen @propertyWrapper public struct ScaledMetric<Value> : DynamicProperty where Value : BinaryFloatingPoint {
    private let value: Value
    private let textStyle: Font.TextStyle

    public init(wrappedValue value: Value) {
        self.value = value
        self.textStyle = .body
    }

    public init(wrappedValue value: Value, relativeTo textStyle: Font.TextStyle) {
        self.value = value
        self.textStyle = textStyle
    }

    public var wrappedValue: Value {
        #if os(Android)
        let scaled = SkipUI.ScaledMetricBridge.scaledValue(for: Double(value), bridgedRelativeTo: textStyle.rawValue)
        return Value(scaled)
        #else
        return value
        #endif
    }
}
