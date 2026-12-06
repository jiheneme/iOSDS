import SwiftUI

public struct ElectraFilterChip: View {
    @Environment(\.electraTheme) private var theme

    private let label: String
    private let selected: Bool
    private let colorsOverride: ElectraChipColors?
    private let textStyleOverride: ElectraTextStyle?
    private let shapeOverride: ElectraShape?
    private let enabled: Bool
    private let leadingSystemImage: String?
    private let onClick: () -> Void

    public init(
        label: String,
        selected: Bool,
        colors: ElectraChipColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        enabled: Bool = true,
        leadingSystemImage: String? = nil,
        onClick: @escaping () -> Void
    ) {
        self.label = label
        self.selected = selected
        self.colorsOverride = colors
        self.textStyleOverride = textStyle
        self.shapeOverride = shape
        self.enabled = enabled
        self.leadingSystemImage = leadingSystemImage
        self.onClick = onClick
    }

    public var body: some View {
        let resolvedColors = colorsOverride ?? ElectraInputDefaults.chipColors(theme: theme)
        let resolvedTextStyle = textStyleOverride ?? theme.typography.label
        let resolvedShape = shapeOverride ?? theme.shapes.interactive

        let containerColor = selected ? resolvedColors.selectedContainerColor : resolvedColors.containerColor
        let contentColor = enabled
            ? (selected ? resolvedColors.selectedLabelColor : resolvedColors.labelColor)
            : theme.colors.content.disabled
        let iconColor = enabled
            ? (selected ? resolvedColors.selectedIconColor : resolvedColors.labelColor)
            : theme.colors.content.disabled
        let borderColor = enabled
            ? (selected ? resolvedColors.selectedBorderColor : resolvedColors.borderColor)
            : theme.colors.border.disabled

        Button(action: onClick) {
            HStack(spacing: theme.spacing.contentInline) {
                if let leadingSystemImage {
                    Image(systemName: leadingSystemImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: theme.iconography.xs, height: theme.iconography.xs)
                        .foregroundStyle(iconColor)
                        .accessibilityHidden(true)
                }

                Text(label)
                    .electraTextStyle(resolvedTextStyle)
                    .foregroundStyle(contentColor)
                    .lineLimit(1)
            }
            .padding(.horizontal, theme.spacing.componentInternal)
            .padding(.vertical, theme.spacing.contentInline)
            .frame(minHeight: theme.spacing.touchTargetMin)
            .background(containerColor, in: resolvedShape)
            .overlay {
                resolvedShape.stroke(borderColor, lineWidth: theme.spacing.borderWidthThin)
            }
            .animation(theme.motion.feedbackAnimation, value: selected)
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .accessibilityAddTraits(selected ? [.isButton, .isSelected] : .isButton)
    }
}
