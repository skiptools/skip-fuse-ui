// Copyright 2026 Skip
import Foundation
import SkipFuse
import SkipUI

/// A label, description and actions for when a view's content is unavailable, centered in the
/// space it is offered.
public struct ContentUnavailableView<Label, Description, Actions> : View where Label : View, Description : View, Actions : View {
    private let label: Label
    private let description: Description
    private let actions: Actions

    public init(@ViewBuilder label: () -> Label, @ViewBuilder description: () -> Description = { EmptyView() }, @ViewBuilder actions: () -> Actions = { EmptyView() }) {
        self.label = label()
        self.description = description()
        self.actions = actions()
    }

    public var body: some View {
        VStack(spacing: 16.0) {
            VStack(spacing: 8.0) {
                if let label = label as? SkipSwiftUI.Label<Text, Image> {
                    ContentUnavailableLabel(title: label.title, icon: label.icon)
                } else {
                    label
                        .font(.title2)
                        .fontWeight(.bold)
                }
                description
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            actions
        }
        .multilineTextAlignment(.center)
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

extension ContentUnavailableView : SkipUIBridging {
    public var Java_view: any SkipUI.View {
        return assumeMainActorUnchecked { body.Java_viewOrEmpty }
    }
}

extension ContentUnavailableView where Label == SkipSwiftUI.Label<Text, Image>, Description == Text?, Actions == EmptyView {
    public init(_ title: LocalizedStringKey, image name: String, description: Text? = nil) {
        self.init(label: { SkipSwiftUI.Label(title, image: name) }, description: { description })
    }

    public init(_ title: LocalizedStringKey, systemImage name: String, description: Text? = nil) {
        self.init(label: { SkipSwiftUI.Label(title, systemImage: name) }, description: { description })
    }

    @_disfavoredOverload public init(_ titleResource: AndroidLocalizedStringResource, image name: String, description: Text? = nil) {
        self.init(label: { SkipSwiftUI.Label(titleResource, image: name) }, description: { description })
    }

    @_disfavoredOverload public init(_ titleResource: AndroidLocalizedStringResource, systemImage name: String, description: Text? = nil) {
        self.init(label: { SkipSwiftUI.Label(titleResource, systemImage: name) }, description: { description })
    }

    @_disfavoredOverload public init<S>(_ title: S, image name: String, description: Text? = nil) where S : StringProtocol {
        self.init(label: { SkipSwiftUI.Label(title, image: name) }, description: { description })
    }

    @_disfavoredOverload public init<S>(_ title: S, systemImage name: String, description: Text? = nil) where S : StringProtocol {
        self.init(label: { SkipSwiftUI.Label(title, systemImage: name) }, description: { description })
    }
}

extension ContentUnavailableView where Label == SearchUnavailableContent.Label, Description == SearchUnavailableContent.Description, Actions == SearchUnavailableContent.Actions {
    /// The view for a search that found nothing.
    public static var search: ContentUnavailableView<SearchUnavailableContent.Label, SearchUnavailableContent.Description, SearchUnavailableContent.Actions> {
        return ContentUnavailableView(label: { SearchUnavailableContent.Label(text: nil) }, description: { SearchUnavailableContent.Description() }, actions: { SearchUnavailableContent.Actions() })
    }

    /// The view for a search for `text` that found nothing.
    public static func search(text: String) -> ContentUnavailableView<SearchUnavailableContent.Label, SearchUnavailableContent.Description, SearchUnavailableContent.Actions> {
        return ContentUnavailableView(label: { SearchUnavailableContent.Label(text: text) }, description: { SearchUnavailableContent.Description() }, actions: { SearchUnavailableContent.Actions() })
    }
}

/// A label's icon stacked above its title, as `ContentUnavailableView` lays it out.
struct ContentUnavailableLabel : View {
    let title: Text
    let icon: Image

    var body: some View {
        VStack(spacing: 12.0) {
            icon
                .font(.system(size: 48.0))
                .foregroundStyle(.secondary)
            title
                .font(.title2)
                .fontWeight(.bold)
        }
    }
}

extension ContentUnavailableLabel : SkipUIBridging {
    var Java_view: any SkipUI.View {
        return assumeMainActorUnchecked { body.Java_viewOrEmpty }
    }
}
