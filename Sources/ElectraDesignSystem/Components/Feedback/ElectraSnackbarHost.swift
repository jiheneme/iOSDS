import SwiftUI

public struct ElectraSnackbarData: Sendable, Equatable, Identifiable {
    public let id: UUID
    public let message: String
    public let actionLabel: String?

    public init(
        id: UUID = UUID(),
        message: String,
        actionLabel: String? = nil
    ) {
        self.id = id
        self.message = message
        self.actionLabel = actionLabel
    }
}

public struct ElectraSnackbarHost: View {
    @Environment(\.electraTheme) private var theme

    private let currentSnackbar: ElectraSnackbarData?
    private let containerColorOverride: Color?
    private let contentColorOverride: Color?
    private let actionColorOverride: Color?
    private let onAction: ((ElectraSnackbarData) -> Void)?

    public init(
        currentSnackbar: ElectraSnackbarData?,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        actionColor: Color? = nil,
        onAction: ((ElectraSnackbarData) -> Void)? = nil
    ) {
        self.currentSnackbar = currentSnackbar
        self.containerColorOverride = containerColor
        self.contentColorOverride = contentColor
        self.actionColorOverride = actionColor
        self.onAction = onAction
    }

    public var body: some View {
        let resolvedContainer = containerColorOverride ?? theme.colors.background.inverse
        let resolvedContent = contentColorOverride ?? theme.colors.content.inverse
        let resolvedAction = actionColorOverride ?? theme.colors.accent.highlight

        Group {
            if let snackbar = currentSnackbar {
                HStack(alignment: .center, spacing: theme.spacing.contentStack) {
                    Text(snackbar.message)
                        .electraTextStyle(theme.typography.bodyMedium)
                        .foregroundStyle(resolvedContent)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    if let actionLabel = snackbar.actionLabel, let onAction {
                        Button {
                            onAction(snackbar)
                        } label: {
                            Text(actionLabel)
                                .electraTextStyle(theme.typography.labelLarge)
                                .foregroundStyle(resolvedAction)
                                .padding(.horizontal, theme.spacing.contentInline)
                                .frame(minHeight: theme.spacing.touchTargetMin)
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(.isButton)
                    }
                }
                .padding(.horizontal, theme.spacing.componentInternal)
                .padding(.vertical, theme.spacing.contentStack)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(resolvedContainer, in: theme.shapes.container)
                .shadow(
                    color: theme.colors.scrim,
                    radius: theme.elevation.level2,
                    x: theme.elevation.none,
                    y: theme.elevation.level1
                )
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(theme.motion.transitionEnterAnimation, value: currentSnackbar?.id)
    }
}
