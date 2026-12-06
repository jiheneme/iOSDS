import SwiftUI

public enum ElectraBannerTone: Sendable, Equatable {
    case info
    case success
    case warning
    case error
}

public struct ElectraBannerColors: Sendable, Equatable {
    public let containerColor: Color
    public let contentColor: Color
    public let iconColor: Color

    public init(
        containerColor: Color,
        contentColor: Color,
        iconColor: Color
    ) {
        self.containerColor = containerColor
        self.contentColor = contentColor
        self.iconColor = iconColor
    }
}

public enum ElectraBannerDefaults {
    public static func colors(
        theme: ElectraThemeValues,
        tone: ElectraBannerTone = .info,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        iconColor: Color? = nil
    ) -> ElectraBannerColors {
        let feedback = theme.colors.feedback
        let action = theme.colors.action
        let (defaultBg, defaultContent): (Color, Color) = switch tone {
        case .info: (feedback.infoContainer, action.onPrimaryContainer)
        case .success: (feedback.successContainer, feedback.success)
        case .warning: (feedback.warningContainer, feedback.warning)
        case .error: (feedback.errorContainer, feedback.onErrorContainer)
        }
        let resolvedContent = contentColor ?? defaultContent
        return ElectraBannerColors(
            containerColor: containerColor ?? defaultBg,
            contentColor: resolvedContent,
            iconColor: iconColor ?? resolvedContent
        )
    }
}

public struct ElectraInfoBanner: View {
    @Environment(\.electraTheme) private var theme

    private let message: String
    private let tone: ElectraBannerTone
    private let colorsOverride: ElectraBannerColors?
    private let textStyleOverride: ElectraTextStyle?
    private let shapeOverride: ElectraShape?
    private let contentPaddingOverride: EdgeInsets?
    private let systemImageOverride: String?

    public init(
        message: String,
        tone: ElectraBannerTone = .info,
        colors: ElectraBannerColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        contentPadding: EdgeInsets? = nil,
        systemImage: String? = nil
    ) {
        self.message = message
        self.tone = tone
        self.colorsOverride = colors
        self.textStyleOverride = textStyle
        self.shapeOverride = shape
        self.contentPaddingOverride = contentPadding
        self.systemImageOverride = systemImage
    }

    public var body: some View {
        let resolvedColors = colorsOverride ?? ElectraBannerDefaults.colors(theme: theme, tone: tone)
        let resolvedTextStyle = textStyleOverride ?? theme.typography.bodySmall
        let resolvedShape = shapeOverride ?? theme.shapes.container
        let paddingValue = theme.spacing.componentInternal
        let resolvedPadding = contentPaddingOverride ?? EdgeInsets(
            top: paddingValue,
            leading: paddingValue,
            bottom: paddingValue,
            trailing: paddingValue
        )
        let defaultSystemImage = switch tone {
        case .info: "info.circle"
        case .success: "checkmark.circle"
        case .warning: "exclamationmark.triangle"
        case .error: "exclamationmark.circle"
        }

        HStack(alignment: .center, spacing: theme.spacing.contentStack) {
            Image(systemName: systemImageOverride ?? defaultSystemImage)
                .resizable()
                .scaledToFit()
                .frame(width: theme.iconography.sm, height: theme.iconography.sm)
                .foregroundStyle(resolvedColors.iconColor)
                .accessibilityHidden(true)

            Text(message)
                .electraTextStyle(resolvedTextStyle)
                .foregroundStyle(resolvedColors.contentColor)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(resolvedPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(resolvedColors.containerColor, in: resolvedShape)
        .accessibilityElement(children: .combine)
    }
}
