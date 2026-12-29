// Copyright 2025–2026 Skip
import SkipBridge

@_exported import class SkipUI.AppStorageSupport
@_exported import struct SkipUI.EmptyView
@_exported import class SkipUI.EnvironmentSupport
@_exported import class SkipUI.StateSupport
@_exported import protocol SkipUI.ToolbarContent
@_exported import protocol SkipUI.View
@_exported import protocol SkipUI.ViewModifier
#if os(Android)
@_exported import struct SkipUI.Material3ProgressIndicatorOptions
#endif

/// The base protocol for compiled `Views` to bridge to their corresponding `skip.ui.View` implementations.
public protocol SkipUIBridging : JObjectConvertible {
    /// The composable SkipUI version of this view.
    nonisolated var Java_view: any SkipUI.View { get }
}

extension SkipUIBridging {
    nonisolated public static func fromJavaObject(_ obj: JavaObjectPointer?, options: JConvertibleOptions) -> Self {
        fatalError("This view does not implement fromJavaObject(_:options:)")
    }

    nonisolated public func toJavaObject(options: JConvertibleOptions) -> JavaObjectPointer? {
        return (Java_view as? JObjectConvertible)?.toJavaObject(options: options)
    }
}

extension View {
    /// Return the bridging view if this view is `SkipUIBridging`, else `SkipUI.EmptyView`.
    nonisolated public var Java_viewOrEmpty: any SkipUI.View {
        return (self as? SkipUIBridging)?.Java_view ?? SkipUI.EmptyView()
    }
}

/// Provides a native wrapper around `SkipUI.Views` that are represented in Compose.
public struct JavaBackedView : SkipUI.View, JObjectConvertible, SkipUIBridging, @unchecked Sendable {
    private let ptr: JavaObjectPointer

    public init?(_ ptr: JavaObjectPointer?) {
        guard let ptr else {
            return nil
        }
        self.ptr = ptr
    }

    nonisolated public static func fromJavaObject(_ obj: JavaObjectPointer?, options: JConvertibleOptions) -> Self {
        return JavaBackedView(obj)!
    }

    nonisolated public func toJavaObject(options: JConvertibleOptions) -> JavaObjectPointer? {
        return ptr
    }

    public var Java_view: any SkipUI.View {
        return self
    }
}

extension JavaBackedView : View, ShapeStyle {
    public typealias Body = Never
}

/// Create a `SwiftHashable` that uses `Java_composeBundleString` for its string representation so that we can
/// use it to bridge arbitrary `Hashable` content but also interoperate with places where Compose requires a bundle string.
func Java_swiftHashable<T>(for value: T) -> SwiftHashable where T : Hashable {
    if let swiftHashable = value as? SwiftHashable {
        return swiftHashable
    } else {
        return SwiftHashable(value, description: { Java_composeBundleString(for: value) })
    }
}

func Java_swiftEquatable<T>(for value: T) -> SwiftEquatable where T : Equatable {
    if let swiftEquatable = value as? SwiftEquatable {
        return swiftEquatable
    } else {
        return SwiftEquatable(value)
    }
}

/// - Seealso `SkipUI.composeBundleString(for:)`
func Java_composeBundleString(for value: Any?) -> String {
    if let identifiable = value as? any Identifiable {
        return String(describing: identifiable.id)
    } else if let rawRepresentable = value as? any RawRepresentable {
        return String(describing: rawRepresentable.rawValue)
    } else {
        return String(describing: value)
    }
}
