// Copyright 2026 Skip
import SkipFuse
import SkipSwiftUI

/// Native paths whose elements are read back across the bridge.
public struct PathElementsFixture: View {
    public init() {
    }

    public var body: some View {
        VStack {
            Text(Self.describe(Self.drawnPath)).accessibilityIdentifier("path-drawn")
            Text(Self.outline(Self.combinedPath)).accessibilityIdentifier("path-combined")
        }
    }

    static var drawnPath: Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: 10, y: 0))
        path.addQuadCurve(to: CGPoint(x: 20, y: 10), control: CGPoint(x: 20, y: 0))
        path.addCurve(to: CGPoint(x: 0, y: 20), control1: CGPoint(x: 20, y: 20), control2: CGPoint(x: 10, y: 20))
        path.closeSubpath()
        return path
    }

    /// The outline of two overlapping squares, which only Android's path operations know.
    static var combinedPath: Path {
        Path(CGRect(x: 0, y: 0, width: 10, height: 10)).union(Path(CGRect(x: 5, y: 5, width: 10, height: 10)))
    }

    /// The number of contours and distinct corners, which do not depend on where Android starts the outline.
    static func outline(_ path: Path) -> String {
        var contours = 0
        var corners: Set<String> = []
        path.forEach { element in
            switch element {
            case .move(let end):
                contours += 1
                corners.insert("\(Int(end.x)),\(Int(end.y))")
            case .line(let end):
                corners.insert("\(Int(end.x)),\(Int(end.y))")
            default:
                break
            }
        }
        return "\(contours) contour, \(corners.count) corners"
    }

    static func describe(_ path: Path) -> String {
        var parts: [String] = []
        func point(_ p: CGPoint) -> String {
            "\(Int(p.x)),\(Int(p.y))"
        }
        path.forEach { element in
            switch element {
            case .move(let end):
                parts.append("M\(point(end))")
            case .line(let end):
                parts.append("L\(point(end))")
            case .quadCurve(let end, let control):
                parts.append("Q\(point(control)) \(point(end))")
            case .curve(let end, let control1, let control2):
                parts.append("C\(point(control1)) \(point(control2)) \(point(end))")
            case .closeSubpath:
                parts.append("Z")
            }
        }
        return parts.joined(separator: " ")
    }
}
