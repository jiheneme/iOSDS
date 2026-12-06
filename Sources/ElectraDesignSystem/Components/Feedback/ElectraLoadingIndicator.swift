import SwiftUI

public struct ElectraLoadingIndicator: View {
    @Environment(\.electraTheme) private var theme

    private let label: String?
    private let labelStyleOverride: ElectraTextStyle?
    private let labelColorOverride: Color?
    private let colorsOverride: ElectraProgressColors?

    public init(
        label: String? = nil,
        labelStyle: ElectraTextStyle? = nil,
        labelColor: Color? = nil,
        colors: ElectraProgressColors? = nil
    ) {
        self.label = label
        self.labelStyleOverride = labelStyle
        self.labelColorOverride = labelColor
        self.colorsOverride = colors
    }

    public var body: some View {
        let resolvedColors = colorsOverride ?? ElectraFeedbackDefaults.progressColors(theme: theme)
        let resolvedLabelStyle = labelStyleOverride ?? theme.typography.bodySmall
        let resolvedLabelColor = labelColorOverride ?? theme.colors.content.secondary

        VStack(alignment: .center, spacing: theme.spacing.contentStack) {
            ProgressView()
                .tint(resolvedColors.indicatorColor)
                .frame(width: theme.iconography.lg, height: theme.iconography.lg)

            if let label {
                Text(label)
                    .electraTextStyle(resolvedLabelStyle)
                    .foregroundStyle(resolvedLabelColor)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(theme.spacing.componentInternal)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(label ?? ElectraStrings.string("electra_ds_action_loading"))
    }
}
