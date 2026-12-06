import SwiftUI

/// Semantic spacing and sizing roles (DESIGN.md §2.2).
public struct ElectraSpacing: Sendable, Equatable {
    public let none: CGFloat
    public let xs: CGFloat
    public let sm: CGFloat
    public let md: CGFloat
    public let lg: CGFloat
    public let xl: CGFloat
    public let screenHorizontal: CGFloat
    public let sectionVertical: CGFloat
    public let contentInline: CGFloat
    public let contentStack: CGFloat
    public let componentInternal: CGFloat
    public let listItem: CGFloat
    public let touchTargetMin: CGFloat
    public let borderWidthThin: CGFloat
    public let borderWidthThick: CGFloat
}

internal func defaultElectraSpacing() -> ElectraSpacing {
    ElectraSpacing(
        none: ElectraPrimitives.Spacing.space0,
        xs: ElectraPrimitives.Spacing.space50,
        sm: ElectraPrimitives.Spacing.space100,
        md: ElectraPrimitives.Spacing.space150,
        lg: ElectraPrimitives.Spacing.space200,
        xl: ElectraPrimitives.Spacing.space250,
        screenHorizontal: ElectraPrimitives.Spacing.space250,
        sectionVertical: ElectraPrimitives.Spacing.space300,
        contentInline: ElectraPrimitives.Spacing.space100,
        contentStack: ElectraPrimitives.Spacing.space150,
        componentInternal: ElectraPrimitives.Spacing.space200,
        listItem: ElectraPrimitives.Spacing.space150,
        touchTargetMin: ElectraPrimitives.Spacing.space600,
        borderWidthThin: ElectraPrimitives.BorderWidth.width100,
        borderWidthThick: ElectraPrimitives.BorderWidth.width200
    )
}
