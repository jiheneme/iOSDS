import SwiftUI

public struct ElectraBottomNavBar<Route: Equatable>: View {
    @Environment(\.electraTheme) private var theme

    private let destinations: [ElectraNavDestination<Route>]
    private let currentRoute: Route
    private let colorsOverride: ElectraNavigationColors?
    private let labelStyleOverride: ElectraTextStyle?
    private let showDivider: Bool
    private let onSelectRoute: (Route) -> Void

    public init(
        destinations: [ElectraNavDestination<Route>],
        currentRoute: Route,
        colors: ElectraNavigationColors? = nil,
        labelStyle: ElectraTextStyle? = nil,
        showDivider: Bool = true,
        onSelectRoute: @escaping (Route) -> Void
    ) {
        self.destinations = destinations
        self.currentRoute = currentRoute
        self.colorsOverride = colors
        self.labelStyleOverride = labelStyle
        self.showDivider = showDivider
        self.onSelectRoute = onSelectRoute
    }

    public var body: some View {
        let resolvedColors = colorsOverride ?? ElectraNavigationDefaults.colors(theme: theme)
        let resolvedLabelStyle = labelStyleOverride ?? theme.typography.caption

        VStack(spacing: theme.spacing.none) {
            if showDivider {
                ElectraDivider(
                    thickness: theme.spacing.borderWidthThin,
                    color: resolvedColors.borderColor
                )
            }

            HStack(spacing: theme.spacing.xs) {
                ForEach(Array(destinations.enumerated()), id: \.offset) { _, destination in
                    let isSelected = destination.route == currentRoute
                    let itemColor = isSelected ? resolvedColors.activeContentColor : resolvedColors.inactiveContentColor

                    Button {
                        onSelectRoute(destination.route)
                    } label: {
                        VStack(spacing: theme.spacing.xs) {
                            Image(systemName: isSelected ? destination.selectedSystemImage : destination.systemImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: theme.iconography.md, height: theme.iconography.md)
                                .foregroundStyle(itemColor)
                                .padding(.horizontal, theme.spacing.componentInternal)
                                .padding(.vertical, theme.spacing.xs)
                                .background(
                                    isSelected ? resolvedColors.activeIndicatorColor : .clear,
                                    in: theme.shapes.interactive
                                )
                                .accessibilityHidden(true)

                            Text(destination.label)
                                .electraTextStyle(resolvedLabelStyle)
                                .foregroundStyle(itemColor)
                                .lineLimit(1)
                                .truncationMode(.tail)
                        }
                        .padding(.vertical, theme.spacing.contentInline)
                        .frame(maxWidth: .infinity, minHeight: theme.spacing.touchTargetMin)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(destination.label)
                    .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
                }
            }
            .padding(.horizontal, theme.spacing.contentInline)
            .background(resolvedColors.containerColor)
        }
    }
}
