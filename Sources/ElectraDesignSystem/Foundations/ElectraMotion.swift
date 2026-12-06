import SwiftUI

/// Semantic motion contracts with built-in reduced-motion support (DESIGN.md §2.2 & §5).
public struct ElectraMotion: Sendable, Equatable {
    public let feedbackDurationSec: Double
    public let transitionEnterSec: Double
    public let transitionExitSec: Double
    public let overlayDurationSec: Double
    public let reducedMotion: Bool

    public var feedbackAnimation: Animation? {
        reducedMotion ? nil : .timingCurve(0.2, 0.0, 0.0, 1.0, duration: feedbackDurationSec)
    }

    public var transitionEnterAnimation: Animation? {
        reducedMotion ? nil : .timingCurve(0.2, 0.0, 0.0, 1.0, duration: transitionEnterSec)
    }

    public var transitionExitAnimation: Animation? {
        reducedMotion ? nil : .timingCurve(0.3, 0.0, 1.0, 1.0, duration: transitionExitSec)
    }

    public var overlayAnimation: Animation? {
        reducedMotion ? nil : .timingCurve(0.22, 1.0, 0.36, 1.0, duration: overlayDurationSec)
    }
}

internal func defaultElectraMotion(reducedMotion: Bool = false) -> ElectraMotion {
    ElectraMotion(
        feedbackDurationSec: ElectraPrimitives.Motion.durationFastSec,
        transitionEnterSec: ElectraPrimitives.Motion.durationEnterSec,
        transitionExitSec: ElectraPrimitives.Motion.durationExitSec,
        overlayDurationSec: ElectraPrimitives.Motion.durationSheetSec,
        reducedMotion: reducedMotion
    )
}
