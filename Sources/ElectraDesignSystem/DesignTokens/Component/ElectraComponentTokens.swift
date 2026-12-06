import SwiftUI

public struct ElectraButtonStateTokens: Sendable, Equatable {
    public let backgroundDefault: Color
    public let backgroundDisabled: Color
    public let contentDefault: Color
    public let contentDisabled: Color
    public let borderDefault: Color
    public let borderDisabled: Color
}

public struct ElectraButtonComponentTokens: Sendable, Equatable {
    public let primary: ElectraButtonStateTokens
    public let secondary: ElectraButtonStateTokens
    public let tertiary: ElectraButtonStateTokens
    public let destructive: ElectraButtonStateTokens
    public let shape: ElectraShape
    public let minHeight: CGFloat
    public let contentPadding: EdgeInsets
    public let compactPadding: EdgeInsets
    public let borderWidth: CGFloat
    public let iconSpacing: CGFloat
}

public struct ElectraCardComponentTokens: Sendable, Equatable {
    public let background: Color
    public let backgroundElevated: Color
    public let backgroundSelected: Color
    public let borderDefault: Color
    public let borderSelected: Color
    public let borderWidth: CGFloat
    public let selectedBorderWidth: CGFloat
    public let padding: CGFloat
    public let shape: ElectraShape
    public let elevation: CGFloat
    public let elevatedCardElevation: CGFloat
}

public struct ElectraInputComponentTokens: Sendable, Equatable {
    public let background: Color
    public let backgroundDisabled: Color
    public let contentDefault: Color
    public let contentPlaceholder: Color
    public let contentDisabled: Color
    public let borderDefault: Color
    public let borderFocused: Color
    public let borderError: Color
    public let borderDisabled: Color
    public let borderWidthDefault: CGFloat
    public let borderWidthActive: CGFloat
    public let shape: ElectraShape
    public let minHeight: CGFloat
}

public struct ElectraBadgeToneTokens: Sendable, Equatable {
    public let background: Color
    public let content: Color
    public let border: Color
}

public struct ElectraBadgeComponentTokens: Sendable, Equatable {
    public let success: ElectraBadgeToneTokens
    public let warning: ElectraBadgeToneTokens
    public let error: ElectraBadgeToneTokens
    public let info: ElectraBadgeToneTokens
    public let neutral: ElectraBadgeToneTokens
    public let accent: ElectraBadgeToneTokens
    public let shape: ElectraShape
    public let horizontalPadding: CGFloat
    public let verticalPadding: CGFloat
    public let iconSize: CGFloat
}

public struct ElectraBottomSheetComponentTokens: Sendable, Equatable {
    public let background: Color
    public let content: Color
    public let scrim: Color
    public let shape: ElectraShape
    public let handleColor: Color
    public let handleWidth: CGFloat
    public let handleHeight: CGFloat
    public let contentPadding: CGFloat
}

public struct ElectraNavigationComponentTokens: Sendable, Equatable {
    public let barBackground: Color
    public let barContent: Color
    public let barBorder: Color
    public let activeIndicator: Color
    public let activeContent: Color
    public let inactiveContent: Color
}

public struct ElectraComponentTokens: Sendable, Equatable {
    public let button: ElectraButtonComponentTokens
    public let card: ElectraCardComponentTokens
    public let input: ElectraInputComponentTokens
    public let badge: ElectraBadgeComponentTokens
    public let bottomSheet: ElectraBottomSheetComponentTokens
    public let navigation: ElectraNavigationComponentTokens
}

/// Builds stable component styling contracts exclusively from semantic tokens.
internal func createElectraComponentTokens(
    colors: ElectraColors,
    spacing: ElectraSpacing,
    shapes: ElectraShapes,
    elevation: ElectraElevation,
    iconography: ElectraIconography
) -> ElectraComponentTokens {
    ElectraComponentTokens(
        button: ElectraButtonComponentTokens(
            primary: ElectraButtonStateTokens(
                backgroundDefault: colors.action.primary,
                backgroundDisabled: colors.action.disabledContainer,
                contentDefault: colors.content.onPrimary,
                contentDisabled: colors.content.disabled,
                borderDefault: .clear,
                borderDisabled: .clear
            ),
            secondary: ElectraButtonStateTokens(
                backgroundDefault: colors.background.surface,
                backgroundDisabled: colors.background.surfaceLow,
                contentDefault: colors.action.primary,
                contentDisabled: colors.content.disabled,
                borderDefault: colors.action.primary,
                borderDisabled: colors.border.disabled
            ),
            tertiary: ElectraButtonStateTokens(
                backgroundDefault: .clear,
                backgroundDisabled: .clear,
                contentDefault: colors.action.primary,
                contentDisabled: colors.content.disabled,
                borderDefault: .clear,
                borderDisabled: .clear
            ),
            destructive: ElectraButtonStateTokens(
                backgroundDefault: colors.action.destructive,
                backgroundDisabled: colors.action.disabledContainer,
                contentDefault: colors.action.onDestructive,
                contentDisabled: colors.content.disabled,
                borderDefault: .clear,
                borderDisabled: .clear
            ),
            shape: shapes.interactive,
            minHeight: spacing.touchTargetMin,
            contentPadding: EdgeInsets(
                top: spacing.contentStack,
                leading: spacing.sectionVertical,
                bottom: spacing.contentStack,
                trailing: spacing.sectionVertical
            ),
            compactPadding: EdgeInsets(
                top: spacing.contentInline,
                leading: spacing.componentInternal,
                bottom: spacing.contentInline,
                trailing: spacing.componentInternal
            ),
            borderWidth: spacing.borderWidthThin,
            iconSpacing: spacing.contentInline
        ),
        card: ElectraCardComponentTokens(
            background: colors.background.surface,
            backgroundElevated: colors.background.surfaceElevated,
            backgroundSelected: colors.action.primaryContainer,
            borderDefault: colors.border.default,
            borderSelected: colors.border.focused,
            borderWidth: spacing.borderWidthThin,
            selectedBorderWidth: spacing.borderWidthThick,
            padding: spacing.componentInternal,
            shape: shapes.container,
            elevation: elevation.none,
            elevatedCardElevation: elevation.level1
        ),
        input: ElectraInputComponentTokens(
            background: colors.background.surface,
            backgroundDisabled: colors.background.surfaceElevated,
            contentDefault: colors.content.primary,
            contentPlaceholder: colors.content.secondary,
            contentDisabled: colors.content.disabled,
            borderDefault: colors.border.default,
            borderFocused: colors.border.focused,
            borderError: colors.border.error,
            borderDisabled: colors.border.disabled,
            borderWidthDefault: spacing.borderWidthThin,
            borderWidthActive: spacing.borderWidthThick,
            shape: shapes.input,
            minHeight: spacing.touchTargetMin
        ),
        badge: ElectraBadgeComponentTokens(
            success: ElectraBadgeToneTokens(
                background: colors.feedback.successContainer,
                content: colors.feedback.success,
                border: colors.border.default
            ),
            warning: ElectraBadgeToneTokens(
                background: colors.feedback.warningContainer,
                content: colors.feedback.warning,
                border: colors.border.default
            ),
            error: ElectraBadgeToneTokens(
                background: colors.feedback.errorContainer,
                content: colors.feedback.onErrorContainer,
                border: colors.border.error
            ),
            info: ElectraBadgeToneTokens(
                background: colors.feedback.infoContainer,
                content: colors.action.onPrimaryContainer,
                border: colors.border.default
            ),
            neutral: ElectraBadgeToneTokens(
                background: colors.background.surfaceLow,
                content: colors.content.secondary,
                border: colors.border.default
            ),
            accent: ElectraBadgeToneTokens(
                background: colors.accent.highlight,
                content: colors.accent.onHighlight,
                border: .clear
            ),
            shape: shapes.badge,
            horizontalPadding: spacing.contentStack,
            verticalPadding: spacing.xs,
            iconSize: iconography.xs
        ),
        bottomSheet: ElectraBottomSheetComponentTokens(
            background: colors.background.surface,
            content: colors.content.primary,
            scrim: colors.scrim,
            shape: shapes.overlayTopOnly,
            handleColor: colors.border.strong,
            handleWidth: spacing.sectionVertical + spacing.componentInternal,
            handleHeight: spacing.xs,
            contentPadding: spacing.screenHorizontal
        ),
        navigation: ElectraNavigationComponentTokens(
            barBackground: colors.background.surface,
            barContent: colors.content.primary,
            barBorder: colors.border.default,
            activeIndicator: colors.selection.active,
            activeContent: colors.action.primary,
            inactiveContent: colors.content.secondary
        )
    )
}
