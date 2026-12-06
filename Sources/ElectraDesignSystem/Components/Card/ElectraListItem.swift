import SwiftUI

public struct ElectraListItem<TrailingContent: View>: View {
    @Environment(\.electraTheme) private var theme

    private let title: String
    private let subtitle: String?
    private let titleStyleOverride: ElectraTextStyle?
    private let subtitleStyleOverride: ElectraTextStyle?
    private let titleColorOverride: Color?
    private let subtitleColorOverride: Color?
    private let leadingSystemImage: String?
    private let leadingIconTintOverride: Color?
    private let trailingContent: (() -> TrailingContent)?
    private let onClick: (() -> Void)?

    public init(
        title: String,
        subtitle: String? = nil,
        titleStyle: ElectraTextStyle? = nil,
        subtitleStyle: ElectraTextStyle? = nil,
        titleColor: Color? = nil,
        subtitleColor: Color? = nil,
        leadingSystemImage: String? = nil,
        leadingIconTint: Color? = nil,
        onClick: (() -> Void)? = nil,
        @ViewBuilder trailingContent: @escaping () -> TrailingContent
    ) {
        self.title = title
        self.subtitle = subtitle
        self.titleStyleOverride = titleStyle
        self.subtitleStyleOverride = subtitleStyle
        self.titleColorOverride = titleColor
        self.subtitleColorOverride = subtitleColor
        self.leadingSystemImage = leadingSystemImage
        self.leadingIconTintOverride = leadingIconTint
        self.onClick = onClick
        self.trailingContent = trailingContent
    }

    public var body: some View {
        let resolvedTitleStyle = titleStyleOverride ?? theme.typography.labelLarge
        let resolvedSubtitleStyle = subtitleStyleOverride ?? theme.typography.bodySmall
        let resolvedTitleColor = titleColorOverride ?? theme.colors.content.primary
        let resolvedSubtitleColor = subtitleColorOverride ?? theme.colors.content.secondary
        let resolvedIconTint = leadingIconTintOverride ?? theme.colors.action.primary

        let rowContent = HStack(spacing: theme.spacing.contentStack) {
            if let leadingSystemImage {
                Image(systemName: leadingSystemImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: theme.iconography.md, height: theme.iconography.md)
                    .foregroundStyle(resolvedIconTint)
                    .accessibilityHidden(true)
            }

            VStack(alignment: .leading, spacing: theme.spacing.xs) {
                Text(title)
                    .electraTextStyle(resolvedTitleStyle)
                    .foregroundStyle(resolvedTitleColor)
                    .lineLimit(1)
                    .truncationMode(.tail)

                if let subtitle {
                    Text(subtitle)
                        .electraTextStyle(resolvedSubtitleStyle)
                        .foregroundStyle(resolvedSubtitleColor)
                        .lineLimit(2)
                        .truncationMode(.tail)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if let trailingContent {
                trailingContent()
            } else if onClick != nil {
                Image(systemName: "chevron.right")
                    .resizable()
                    .scaledToFit()
                    .frame(width: theme.iconography.sm, height: theme.iconography.sm)
                    .foregroundStyle(resolvedSubtitleColor)
                    .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, theme.spacing.componentInternal)
        .padding(.vertical, theme.spacing.listItem)
        .frame(maxWidth: .infinity, minHeight: theme.spacing.touchTargetMin, alignment: .leading)
        .contentShape(Rectangle())

        if let onClick {
            Button(action: onClick) {
                rowContent
            }
            .buttonStyle(.plain)
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.isButton)
        } else {
            rowContent
                .accessibilityElement(children: .combine)
        }
    }
}

public extension ElectraListItem where TrailingContent == EmptyView {
    init(
        title: String,
        subtitle: String? = nil,
        titleStyle: ElectraTextStyle? = nil,
        subtitleStyle: ElectraTextStyle? = nil,
        titleColor: Color? = nil,
        subtitleColor: Color? = nil,
        leadingSystemImage: String? = nil,
        leadingIconTint: Color? = nil,
        onClick: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.titleStyleOverride = titleStyle
        self.subtitleStyleOverride = subtitleStyle
        self.titleColorOverride = titleColor
        self.subtitleColorOverride = subtitleColor
        self.leadingSystemImage = leadingSystemImage
        self.leadingIconTintOverride = leadingIconTint
        self.onClick = onClick
        self.trailingContent = nil
    }
}
