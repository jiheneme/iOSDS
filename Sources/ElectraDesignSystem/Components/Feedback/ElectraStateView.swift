import SwiftUI

public struct ElectraStateView: View {
    @Environment(\.electraTheme) private var theme

    private let kind: ElectraFeedbackStateKind
    private let title: String
    private let description: String
    private let systemImageOverride: String?
    private let iconTintOverride: Color?
    private let titleStyleOverride: ElectraTextStyle?
    private let descriptionStyleOverride: ElectraTextStyle?
    private let actionLabel: String?
    private let actionVariantOverride: ElectraButtonVariant?
    private let onActionClick: (() -> Void)?

    public init(
        kind: ElectraFeedbackStateKind,
        title: String,
        description: String,
        systemImage: String? = nil,
        iconTint: Color? = nil,
        titleStyle: ElectraTextStyle? = nil,
        descriptionStyle: ElectraTextStyle? = nil,
        actionLabel: String? = nil,
        actionVariant: ElectraButtonVariant? = nil,
        onActionClick: (() -> Void)? = nil
    ) {
        self.kind = kind
        self.title = title
        self.description = description
        self.systemImageOverride = systemImage
        self.iconTintOverride = iconTint
        self.titleStyleOverride = titleStyle
        self.descriptionStyleOverride = descriptionStyle
        self.actionLabel = actionLabel
        self.actionVariantOverride = actionVariant
        self.onActionClick = onActionClick
    }

    public var body: some View {
        let colors = theme.colors
        let (defaultSystemImage, defaultTint): (String, Color) = switch kind {
        case .empty: ("tray", colors.content.secondary)
        case .error: ("exclamationmark.circle", colors.feedback.error)
        case .offline: ("wifi.slash", colors.feedback.warning)
        case .success: ("checkmark.circle", colors.feedback.success)
        }
        let resolvedTitleStyle = titleStyleOverride ?? theme.typography.headingSmall
        let resolvedDescriptionStyle = descriptionStyleOverride ?? theme.typography.bodyMedium
        let resolvedActionVariant = actionVariantOverride ?? (kind == .error ? .secondary : .primary)

        ElectraCard {
            VStack(alignment: .center, spacing: theme.spacing.contentStack) {
                Image(systemName: systemImageOverride ?? defaultSystemImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: theme.iconography.xl, height: theme.iconography.xl)
                    .foregroundStyle(iconTintOverride ?? defaultTint)
                    .accessibilityHidden(true)

                Text(title)
                    .electraTextStyle(resolvedTitleStyle)
                    .foregroundStyle(colors.content.primary)
                    .multilineTextAlignment(.center)
                    .accessibilityAddTraits(.isHeader)

                Text(description)
                    .electraTextStyle(resolvedDescriptionStyle)
                    .foregroundStyle(colors.content.secondary)
                    .multilineTextAlignment(.center)

                if let actionLabel, let onActionClick {
                    ElectraButton(
                        text: actionLabel,
                        variant: resolvedActionVariant,
                        onClick: onActionClick
                    )
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, theme.spacing.componentInternal)
        }
    }
}
