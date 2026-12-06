import SwiftUI

public enum ElectraFeedbackStateKind: Sendable, Equatable {
    case empty
    case error
    case offline
    case success
}

public struct ElectraProgressColors: Sendable, Equatable {
    public let indicatorColor: Color
    public let trackColor: Color

    public init(
        indicatorColor: Color,
        trackColor: Color
    ) {
        self.indicatorColor = indicatorColor
        self.trackColor = trackColor
    }
}

public enum ElectraFeedbackDefaults {
    public static func progressColors(
        theme: ElectraThemeValues,
        indicatorColor: Color? = nil,
        trackColor: Color? = nil
    ) -> ElectraProgressColors {
        ElectraProgressColors(
            indicatorColor: indicatorColor ?? theme.colors.action.primary,
            trackColor: trackColor ?? theme.colors.background.surfaceHigh
        )
    }
}
