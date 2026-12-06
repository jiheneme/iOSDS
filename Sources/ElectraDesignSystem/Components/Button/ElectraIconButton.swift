import SwiftUI

public struct ElectraIconButton: View {
    @Environment(\.electraTheme) private var theme

    private let systemImage: String
    private let accessibilityLabelText: String
    private let enabled: Bool
    private let containerColorOverride: Color?
    private let contentColorOverride: Color?
    private let borderColorOverride: Color?
    private let shapeOverride: ElectraShape?
    private let onClick: () -> Void

    public init(
        systemImage: String,
        accessibilityLabel: String,
        enabled: Bool = true,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        borderColor: Color? = nil,
        shape: ElectraShape? = nil,
        onClick: @escaping () -> Void
    ) {
        self.systemImage = systemImage
        self.accessibilityLabelText = accessibilityLabel
        self.enabled = enabled
        self.containerColorOverride = containerColor
        self.contentColorOverride = contentColor
        self.borderColorOverride = borderColor
        self.shapeOverride = shape
        self.onClick = onClick
    }

    public var body: some View {
        let tokens = theme.components.button
        let colors = theme.colors
        let resolvedShape = shapeOverride ?? tokens.shape
        let resolvedContainer = enabled
            ? (containerColorOverride ?? colors.background.surface)
            : colors.background.surfaceLow
        let resolvedContent = enabled
            ? (contentColorOverride ?? colors.content.primary)
            : colors.content.disabled
        let resolvedBorder = enabled
            ? (borderColorOverride ?? colors.border.default)
            : colors.border.disabled

        Button(action: onClick) {
            Image(systemName: systemImage)
                .resizable()
                .scaledToFit()
                .frame(width: theme.iconography.md, height: theme.iconography.md)
                .foregroundStyle(resolvedContent)
                .frame(
                    width: theme.spacing.touchTargetMin,
                    height: theme.spacing.touchTargetMin
                )
                .background(resolvedContainer, in: resolvedShape)
                .overlay {
                    resolvedShape.stroke(resolvedBorder, lineWidth: tokens.borderWidth)
                }
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .accessibilityLabel(accessibilityLabelText)
        .accessibilityAddTraits(.isButton)
    }
}
