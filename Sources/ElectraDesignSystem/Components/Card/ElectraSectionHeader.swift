import SwiftUI

public struct ElectraSectionHeader: View {
    @Environment(\.electraTheme) private var theme

    private let title: String
    private let titleStyleOverride: ElectraTextStyle?
    private let titleColorOverride: Color?
    private let actionLabel: String?
    private let actionStyleOverride: ElectraTextStyle?
    private let actionColorOverride: Color?
    private let onActionClick: (() -> Void)?

    public init(
        title: String,
        titleStyle: ElectraTextStyle? = nil,
        titleColor: Color? = nil,
        actionLabel: String? = nil,
        actionStyle: ElectraTextStyle? = nil,
        actionColor: Color? = nil,
        onActionClick: (() -> Void)? = nil
    ) {
        self.title = title
        self.titleStyleOverride = titleStyle
        self.titleColorOverride = titleColor
        self.actionLabel = actionLabel
        self.actionStyleOverride = actionStyle
        self.actionColorOverride = actionColor
        self.onActionClick = onActionClick
    }

    public var body: some View {
        let resolvedTitleStyle = titleStyleOverride ?? theme.typography.headingSmall
        let resolvedTitleColor = titleColorOverride ?? theme.colors.content.primary
        let resolvedActionStyle = actionStyleOverride ?? theme.typography.label
        let resolvedActionColor = actionColorOverride ?? theme.colors.action.primary

        HStack(alignment: .center, spacing: theme.spacing.contentStack) {
            Text(title)
                .electraTextStyle(resolvedTitleStyle)
                .foregroundStyle(resolvedTitleColor)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityAddTraits(.isHeader)

            if let actionLabel, let onActionClick {
                Button(action: onActionClick) {
                    Text(actionLabel)
                        .electraTextStyle(resolvedActionStyle)
                        .foregroundStyle(resolvedActionColor)
                        .padding(.horizontal, theme.spacing.contentInline)
                        .padding(.vertical, theme.spacing.contentStack)
                        .frame(minHeight: theme.spacing.touchTargetMin)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(.isButton)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, theme.spacing.contentInline)
    }
}
