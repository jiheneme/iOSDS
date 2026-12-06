import SwiftUI

public struct ElectraButton: View {
    @Environment(\.electraTheme) private var theme

    private let text: String
    private let onClick: () -> Void
    private let variant: ElectraButtonVariant
    private let size: ElectraButtonSize
    private let colorsOverride: ElectraButtonColors?
    private let textStyleOverride: ElectraTextStyle?
    private let shapeOverride: ElectraShape?
    private let contentPaddingOverride: EdgeInsets?
    private let borderWidthOverride: CGFloat?
    private let minHeightOverride: CGFloat?
    private let enabled: Bool
    private let isLoading: Bool
    private let leadingSystemImage: String?
    private let trailingSystemImage: String?
    private let loadingDescription: String?
    private let fullWidth: Bool

    public init(
        text: String,
        variant: ElectraButtonVariant = .primary,
        size: ElectraButtonSize = .default,
        colors: ElectraButtonColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        contentPadding: EdgeInsets? = nil,
        borderWidth: CGFloat? = nil,
        minHeight: CGFloat? = nil,
        enabled: Bool = true,
        isLoading: Bool = false,
        leadingSystemImage: String? = nil,
        trailingSystemImage: String? = nil,
        loadingDescription: String? = nil,
        fullWidth: Bool = false,
        onClick: @escaping () -> Void
    ) {
        self.text = text
        self.variant = variant
        self.size = size
        self.colorsOverride = colors
        self.textStyleOverride = textStyle
        self.shapeOverride = shape
        self.contentPaddingOverride = contentPadding
        self.borderWidthOverride = borderWidth
        self.minHeightOverride = minHeight
        self.enabled = enabled
        self.isLoading = isLoading
        self.leadingSystemImage = leadingSystemImage
        self.trailingSystemImage = trailingSystemImage
        self.loadingDescription = loadingDescription
        self.fullWidth = fullWidth
        self.onClick = onClick
    }

    public var body: some View {
        let tokens = theme.components.button
        let resolvedColors = colorsOverride ?? ElectraButtonDefaults.colors(theme: theme, variant: variant)
        let resolvedTextStyle = textStyleOverride ?? ElectraButtonDefaults.textStyle(theme: theme, size: size)
        let resolvedShape = shapeOverride ?? tokens.shape
        let resolvedPadding = contentPaddingOverride ?? ElectraButtonDefaults.contentPadding(theme: theme, size: size)
        let resolvedBorderWidth = borderWidthOverride ?? tokens.borderWidth
        let resolvedMinHeight = minHeightOverride ?? tokens.minHeight
        let resolvedLoadingDescription = loadingDescription ?? ElectraStrings.string("electra_ds_action_loading")

        let containerColor = enabled ? resolvedColors.containerColor : resolvedColors.disabledContainerColor
        let contentColor = enabled ? resolvedColors.contentColor : resolvedColors.disabledContentColor
        let borderColor = enabled ? resolvedColors.borderColor : resolvedColors.disabledBorderColor

        Button {
            if !isLoading {
                onClick()
            }
        } label: {
            HStack(spacing: tokens.iconSpacing) {
                if isLoading {
                    ProgressView()
                        .tint(contentColor)
                        .frame(width: theme.iconography.sm, height: theme.iconography.sm)
                } else if let leadingSystemImage {
                    Image(systemName: leadingSystemImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: theme.iconography.sm, height: theme.iconography.sm)
                        .accessibilityHidden(true)
                }

                Text(text)
                    .electraTextStyle(resolvedTextStyle)
                    .lineLimit(1)

                if !isLoading, let trailingSystemImage {
                    Image(systemName: trailingSystemImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: theme.iconography.sm, height: theme.iconography.sm)
                        .accessibilityHidden(true)
                }
            }
            .foregroundStyle(contentColor)
            .padding(resolvedPadding)
            .frame(maxWidth: fullWidth ? .infinity : nil, minHeight: resolvedMinHeight)
            .background(containerColor, in: resolvedShape)
            .overlay {
                if borderColor != .clear {
                    resolvedShape.stroke(borderColor, lineWidth: resolvedBorderWidth)
                }
            }
            .animation(theme.motion.feedbackAnimation, value: enabled)
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .accessibilityAddTraits(.isButton)
        .accessibilityValue(isLoading ? resolvedLoadingDescription : "")
    }
}
