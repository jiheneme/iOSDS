import SwiftUI

public struct ElectraTopAppBar<Actions: View>: View {
    @Environment(\.electraTheme) private var theme

    private let title: String
    private let colorsOverride: ElectraNavigationColors?
    private let titleStyleOverride: ElectraTextStyle?
    private let showDivider: Bool
    private let onBackClick: (() -> Void)?
    private let backContentDescriptionOverride: String?
    private let actions: (() -> Actions)?

    public init(
        title: String,
        colors: ElectraNavigationColors? = nil,
        titleStyle: ElectraTextStyle? = nil,
        showDivider: Bool = true,
        onBackClick: (() -> Void)? = nil,
        backContentDescription: String? = nil,
        @ViewBuilder actions: @escaping () -> Actions
    ) {
        self.title = title
        self.colorsOverride = colors
        self.titleStyleOverride = titleStyle
        self.showDivider = showDivider
        self.onBackClick = onBackClick
        self.backContentDescriptionOverride = backContentDescription
        self.actions = actions
    }

    public var body: some View {
        let resolvedColors = colorsOverride ?? ElectraNavigationDefaults.colors(theme: theme)
        let resolvedTitleStyle = titleStyleOverride ?? theme.typography.headingMedium
        let resolvedBackDescription = backContentDescriptionOverride ?? ElectraStrings.string("electra_ds_navigation_back")

        VStack(spacing: theme.spacing.none) {
            HStack(spacing: theme.spacing.contentInline) {
                if let onBackClick {
                    Button(action: onBackClick) {
                        Image(systemName: "chevron.backward")
                            .resizable()
                            .scaledToFit()
                            .frame(width: theme.iconography.md, height: theme.iconography.md)
                            .foregroundStyle(resolvedColors.contentColor)
                            .frame(
                                minWidth: theme.spacing.touchTargetMin,
                                minHeight: theme.spacing.touchTargetMin
                            )
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(resolvedBackDescription)
                }

                Text(title)
                    .electraTextStyle(resolvedTitleStyle)
                    .foregroundStyle(resolvedColors.contentColor)
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .accessibilityAddTraits(.isHeader)

                if let actions {
                    HStack(spacing: theme.spacing.contentInline) {
                        actions()
                    }
                }
            }
            .padding(.horizontal, theme.spacing.componentInternal)
            .padding(.vertical, theme.spacing.contentInline)
            .frame(maxWidth: .infinity, minHeight: theme.spacing.touchTargetMin)
            .background(resolvedColors.containerColor)

            if showDivider {
                ElectraDivider(
                    thickness: theme.spacing.borderWidthThin,
                    color: resolvedColors.borderColor
                )
            }
        }
    }
}

public extension ElectraTopAppBar where Actions == EmptyView {
    init(
        title: String,
        colors: ElectraNavigationColors? = nil,
        titleStyle: ElectraTextStyle? = nil,
        showDivider: Bool = true,
        onBackClick: (() -> Void)? = nil,
        backContentDescription: String? = nil
    ) {
        self.title = title
        self.colorsOverride = colors
        self.titleStyleOverride = titleStyle
        self.showDivider = showDivider
        self.onBackClick = onBackClick
        self.backContentDescriptionOverride = backContentDescription
        self.actions = nil
    }
}
