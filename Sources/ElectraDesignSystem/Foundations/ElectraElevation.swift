import SwiftUI

/// Semantic elevation scale (DESIGN.md §2.2 & §3).
public struct ElectraElevation: Sendable, Equatable {
    public let none: CGFloat
    public let level1: CGFloat
    public let level2: CGFloat
    public let overlay: CGFloat
}

internal func defaultElectraElevation() -> ElectraElevation {
    ElectraElevation(
        none: ElectraPrimitives.Elevation.level0,
        level1: ElectraPrimitives.Elevation.level100,
        level2: ElectraPrimitives.Elevation.level200,
        overlay: ElectraPrimitives.Elevation.level300
    )
}
