import SwiftUI

public struct ElectraTabRow<Tab: Equatable>: View {
    @Environment(\.electraTheme) private var theme

    private let tabs: [Tab]
    private let selectedTab: Tab
    private let tabLabel: (Tab) -> String
    private let colorsOverride: ElectraNavigationColors?
    private let labelStyleOverride: ElectraTextStyle?
    private let onSelectTab: (Tab) -> Void

    public init(
        tabs: [Tab],
        selectedTab: Tab,
        tabLabel: @escaping (Tab) -> String,
        colors: ElectraNavigationColors? = nil,
        labelStyle: ElectraTextStyle? = nil,
        onSelectTab: @escaping (Tab) -> Void
    ) {
        self.tabs = tabs
        self.selectedTab = selectedTab
        self.tabLabel = tabLabel
        self.colorsOverride = colors
        self.labelStyleOverride = labelStyle
        self.onSelectTab = onSelectTab
    }

    public var body: some View {
        let resolvedColors = colorsOverride ?? ElectraNavigationDefaults.colors(theme: theme)
        let resolvedLabelStyle = labelStyleOverride ?? theme.typography.label

        VStack(spacing: theme.spacing.none) {
            HStack(spacing: theme.spacing.none) {
                ForEach(Array(tabs.enumerated()), id: \.offset) { _, tab in
                    let isSelected = tab == selectedTab
                    Button {
                        onSelectTab(tab)
                    } label: {
                        VStack(spacing: theme.spacing.none) {
                            Text(tabLabel(tab))
                                .electraTextStyle(resolvedLabelStyle)
                                .foregroundStyle(
                                    isSelected ? resolvedColors.activeContentColor : resolvedColors.inactiveContentColor
                                )
                                .lineLimit(1)
                                .truncationMode(.tail)
                                .padding(.horizontal, theme.spacing.contentInline)
                                .frame(maxWidth: .infinity, minHeight: theme.spacing.touchTargetMin)

                            Rectangle()
                                .fill(isSelected ? resolvedColors.activeContentColor : .clear)
                                .frame(height: theme.spacing.borderWidthThick)
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
                }
            }
            .background(resolvedColors.containerColor)

            ElectraDivider(
                thickness: theme.spacing.borderWidthThin,
                color: resolvedColors.borderColor
            )
        }
        .animation(theme.motion.feedbackAnimation, value: tabs.firstIndex(of: selectedTab))
    }
}
