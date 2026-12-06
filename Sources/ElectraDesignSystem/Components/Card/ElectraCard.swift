import SwiftUI

public struct ElectraCard<Content: View>: View {
    @Environment(\.electraTheme) private var theme

    private let variant: ElectraCardVariant
    private let colorsOverride: ElectraCardColors?
    private let shapeOverride: ElectraShape?
    private let borderWidthOverride: CGFloat?
    private let elevationOverride: CGFloat?
    private let contentPaddingOverride: EdgeInsets?
    private let content: () -> Content

    public init(
        variant: ElectraCardVariant = .outlined,
        colors: ElectraCardColors? = nil,
        shape: ElectraShape? = nil,
        borderWidth: CGFloat? = nil,
        elevation: CGFloat? = nil,
        contentPadding: EdgeInsets? = nil,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.variant = variant
        self.colorsOverride = colors
        self.shapeOverride = shape
        self.borderWidthOverride = borderWidth
        self.elevationOverride = elevation
        self.contentPaddingOverride = contentPadding
        self.content = content
    }

    public var body: some View {
        let tokens = theme.components.card
        let resolvedColors = colorsOverride ?? ElectraCardDefaults.colors(theme: theme, variant: variant)
        let resolvedShape = shapeOverride ?? tokens.shape
        let resolvedBorderWidth = borderWidthOverride ?? tokens.borderWidth
        let resolvedElevation = elevationOverride ?? (
            variant == .elevated ? tokens.elevatedCardElevation : tokens.elevation
        )
        let resolvedPadding = contentPaddingOverride ?? ElectraCardDefaults.contentPadding(theme: theme)

        VStack(alignment: .leading, spacing: theme.spacing.none) {
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .foregroundStyle(resolvedColors.contentColor)
        .padding(resolvedPadding)
        .background(resolvedColors.containerColor, in: resolvedShape)
        .overlay {
            if resolvedColors.borderColor != .clear {
                resolvedShape.stroke(resolvedColors.borderColor, lineWidth: resolvedBorderWidth)
            }
        }
        .shadow(
            color: resolvedElevation > theme.elevation.none ? theme.colors.scrim : .clear,
            radius: resolvedElevation,
            x: theme.elevation.none,
            y: resolvedElevation
        )
    }
}
