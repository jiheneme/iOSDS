import SwiftUI

/// Semantic icon dimensions (DESIGN.md §2.2 & §3).
public struct ElectraIconography: Sendable, Equatable {
    public let xs: CGFloat
    public let sm: CGFloat
    public let md: CGFloat
    public let lg: CGFloat
    public let xl: CGFloat
}

internal func defaultElectraIconography() -> ElectraIconography {
    ElectraIconography(
        xs: ElectraPrimitives.IconSize.size100,
        sm: ElectraPrimitives.IconSize.size200,
        md: ElectraPrimitives.IconSize.size300,
        lg: ElectraPrimitives.IconSize.size400,
        xl: ElectraPrimitives.IconSize.size500
    )
}
