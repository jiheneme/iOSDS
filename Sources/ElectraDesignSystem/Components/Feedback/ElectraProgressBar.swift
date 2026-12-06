import SwiftUI

public struct ElectraProgressBar: View {
    @Environment(\.electraTheme) private var theme

    private let progress: Double
    private let colorsOverride: ElectraProgressColors?
    private let heightOverride: CGFloat?
    private let accessibilityDescriptionOverride: String?

    public init(
        progress: Double,
        colors: ElectraProgressColors? = nil,
        height: CGFloat? = nil,
        accessibilityDescription: String? = nil
    ) {
        self.progress = progress
        self.colorsOverride = colors
        self.heightOverride = height
        self.accessibilityDescriptionOverride = accessibilityDescription
    }

    public var body: some View {
        let clamped = min(max(progress, Double.zero), Double(1))
        let percentage = Int(clamped * Double(100))
        let resolvedColors = colorsOverride ?? ElectraFeedbackDefaults.progressColors(theme: theme)
        let resolvedHeight = heightOverride ?? theme.spacing.md
        let resolvedDescription = accessibilityDescriptionOverride ?? ElectraStrings.progressPercentage(percentage)

        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(resolvedColors.trackColor)

                Capsule()
                    .fill(resolvedColors.indicatorColor)
                    .frame(width: max(theme.spacing.none, proxy.size.width * CGFloat(clamped)))
                    .animation(theme.motion.transitionEnterAnimation, value: clamped)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: resolvedHeight)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(resolvedDescription)
        .accessibilityValue("\(percentage)%")
    }
}
