import SwiftUI

/// Sendable, Equatable SwiftUI `Shape` supporting uniform or top-only corner radii.
public struct ElectraShape: Shape, Sendable, Equatable {
    public let topLeading: CGFloat
    public let topTrailing: CGFloat
    public let bottomLeading: CGFloat
    public let bottomTrailing: CGFloat

    public init(cornerRadius: CGFloat) {
        self.topLeading = cornerRadius
        self.topTrailing = cornerRadius
        self.bottomLeading = cornerRadius
        self.bottomTrailing = cornerRadius
    }

    public init(
        topLeading: CGFloat = 0,
        topTrailing: CGFloat = 0,
        bottomLeading: CGFloat = 0,
        bottomTrailing: CGFloat = 0
    ) {
        self.topLeading = topLeading
        self.topTrailing = topTrailing
        self.bottomLeading = bottomLeading
        self.bottomTrailing = bottomTrailing
    }

    public func path(in rect: CGRect) -> Path {
        let radii = RectangleCornerRadii(
            topLeading: topLeading,
            bottomLeading: bottomLeading,
            bottomTrailing: bottomTrailing,
            topTrailing: topTrailing
        )
        return UnevenRoundedRectangle(cornerRadii: radii, style: .continuous).path(in: rect)
    }
}

/// Semantic shape roles (DESIGN.md §2.2).
public struct ElectraShapes: Sendable, Equatable {
    public let small: ElectraShape
    public let container: ElectraShape
    public let containerLarge: ElectraShape
    public let interactive: ElectraShape
    public let overlay: ElectraShape
    public let overlayTopOnly: ElectraShape
    public let badge: ElectraShape
    public let input: ElectraShape
}

internal func defaultElectraShapes() -> ElectraShapes {
    ElectraShapes(
        small: ElectraShape(cornerRadius: ElectraPrimitives.Radius.radius100),
        container: ElectraShape(cornerRadius: ElectraPrimitives.Radius.radius200),
        containerLarge: ElectraShape(cornerRadius: ElectraPrimitives.Radius.radius250),
        interactive: ElectraShape(cornerRadius: ElectraPrimitives.Radius.radiusFull),
        overlay: ElectraShape(cornerRadius: ElectraPrimitives.Radius.radius350),
        overlayTopOnly: ElectraShape(
            topLeading: ElectraPrimitives.Radius.radius350,
            topTrailing: ElectraPrimitives.Radius.radius350,
            bottomLeading: ElectraPrimitives.Radius.radius0,
            bottomTrailing: ElectraPrimitives.Radius.radius0
        ),
        badge: ElectraShape(cornerRadius: ElectraPrimitives.Radius.radiusFull),
        input: ElectraShape(cornerRadius: ElectraPrimitives.Radius.radius200)
    )
}
