import SwiftUI

public struct ElectraFloatingActionButton: View {
    @Environment(\.electraTheme) private var theme

    private let systemImage: String
    private let accessibilityLabelText: String
    private let containerColorOverride: Color?
    private let contentColorOverride: Color?
    private let shapeOverride: ElectraShape?
    private let onClick: () -> Void

    public init(
        systemImage: String,
        accessibilityLabel: String,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        shape: ElectraShape? = nil,
        onClick: @escaping () -> Void
    ) {
        self.systemImage = systemImage
        self.accessibilityLabelText = accessibilityLabel
        self.containerColorOverride = containerColor
        self.contentColorOverride = contentColor
        self.shapeOverride = shape
        self.onClick = onClick
    }

    public var body: some View {
        let resolvedContainer = containerColorOverride ?? theme.colors.action.primary
        let resolvedContent = contentColorOverride ?? theme.colors.content.onPrimary
        let resolvedShape = shapeOverride ?? theme.shapes.interactive

        Button(action: onClick) {
            Image(systemName: systemImage)
                .resizable()
                .scaledToFit()
                .frame(width: theme.iconography.md, height: theme.iconography.md)
                .foregroundStyle(resolvedContent)
                .frame(
                    minWidth: theme.spacing.touchTargetMin,
                    minHeight: theme.spacing.touchTargetMin
                )
                .padding(theme.spacing.contentStack)
                .background(resolvedContainer, in: resolvedShape)
                .shadow(color: theme.colors.scrim, radius: theme.elevation.level2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabelText)
        .accessibilityAddTraits(.isButton)
    }
}
