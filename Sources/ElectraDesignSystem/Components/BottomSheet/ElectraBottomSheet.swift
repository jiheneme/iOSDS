import SwiftUI

public struct ElectraBottomSheetColors: Sendable, Equatable {
    public let containerColor: Color
    public let contentColor: Color
    public let scrimColor: Color
    public let handleColor: Color

    public init(
        containerColor: Color,
        contentColor: Color,
        scrimColor: Color,
        handleColor: Color
    ) {
        self.containerColor = containerColor
        self.contentColor = contentColor
        self.scrimColor = scrimColor
        self.handleColor = handleColor
    }
}

public enum ElectraBottomSheetDefaults {
    public static func colors(
        theme: ElectraThemeValues,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        scrimColor: Color? = nil,
        handleColor: Color? = nil
    ) -> ElectraBottomSheetColors {
        let tokens = theme.components.bottomSheet
        return ElectraBottomSheetColors(
            containerColor: containerColor ?? tokens.background,
            contentColor: contentColor ?? tokens.content,
            scrimColor: scrimColor ?? tokens.scrim,
            handleColor: handleColor ?? tokens.handleColor
        )
    }
}

public struct ElectraSheetDragHandle: View {
    @Environment(\.electraTheme) private var theme

    private let colorOverride: Color?

    public init(color: Color? = nil) {
        self.colorOverride = color
    }

    public var body: some View {
        let tokens = theme.components.bottomSheet
        Capsule()
            .fill(colorOverride ?? tokens.handleColor)
            .frame(width: tokens.handleWidth, height: tokens.handleHeight)
            .padding(.vertical, theme.spacing.contentStack)
            .frame(maxWidth: .infinity, alignment: .center)
            .accessibilityLabel(ElectraStrings.string("electra_ds_sheet_drag_handle"))
    }
}

public struct ElectraModalBottomSheet<Content: View>: View {
    @Environment(\.electraTheme) private var theme

    private let title: String?
    private let titleStyleOverride: ElectraTextStyle?
    private let colorsOverride: ElectraBottomSheetColors?
    private let shapeOverride: ElectraShape?
    private let contentHorizontalPaddingOverride: CGFloat?
    private let content: () -> Content

    public init(
        title: String? = nil,
        titleStyle: ElectraTextStyle? = nil,
        colors: ElectraBottomSheetColors? = nil,
        shape: ElectraShape? = nil,
        contentHorizontalPadding: CGFloat? = nil,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.titleStyleOverride = titleStyle
        self.colorsOverride = colors
        self.shapeOverride = shape
        self.contentHorizontalPaddingOverride = contentHorizontalPadding
        self.content = content
    }

    public var body: some View {
        let resolvedColors = colorsOverride ?? ElectraBottomSheetDefaults.colors(theme: theme)
        let resolvedTitleStyle = titleStyleOverride ?? theme.typography.headingMedium
        let resolvedShape = shapeOverride ?? theme.components.bottomSheet.shape
        let resolvedPadding = contentHorizontalPaddingOverride ?? theme.components.bottomSheet.contentPadding

        VStack(alignment: .leading, spacing: theme.spacing.none) {
            ElectraSheetDragHandle(color: resolvedColors.handleColor)

            if let title {
                Text(title)
                    .electraTextStyle(resolvedTitleStyle)
                    .foregroundStyle(resolvedColors.contentColor)
                    .accessibilityAddTraits(.isHeader)
                    .padding(.bottom, theme.spacing.contentStack)
            }

            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, resolvedPadding)
        .padding(.bottom, theme.spacing.sectionVertical)
        .background(resolvedColors.containerColor, in: resolvedShape)
        .presentationDragIndicator(.hidden)
        .presentationBackground(resolvedColors.containerColor)
    }
}
