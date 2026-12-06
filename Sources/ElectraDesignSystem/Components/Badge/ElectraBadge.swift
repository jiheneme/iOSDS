import SwiftUI

public enum ElectraBadgeTone: Sendable, Equatable {
    case success
    case warning
    case error
    case info
    case neutral
    case accent
}

public struct ElectraBadgeColors: Sendable, Equatable {
    public let containerColor: Color
    public let contentColor: Color
    public let borderColor: Color

    public init(
        containerColor: Color,
        contentColor: Color,
        borderColor: Color
    ) {
        self.containerColor = containerColor
        self.contentColor = contentColor
        self.borderColor = borderColor
    }
}

public enum ElectraBadgeDefaults {
    public static func colors(
        theme: ElectraThemeValues,
        tone: ElectraBadgeTone = .neutral,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        borderColor: Color? = nil
    ) -> ElectraBadgeColors {
        let tokens = theme.components.badge
        let toneTokens: ElectraBadgeToneTokens = switch tone {
        case .success: tokens.success
        case .warning: tokens.warning
        case .error: tokens.error
        case .info: tokens.info
        case .neutral: tokens.neutral
        case .accent: tokens.accent
        }
        return ElectraBadgeColors(
            containerColor: containerColor ?? toneTokens.background,
            contentColor: contentColor ?? toneTokens.content,
            borderColor: borderColor ?? toneTokens.border
        )
    }

    public static func contentPadding(theme: ElectraThemeValues) -> EdgeInsets {
        EdgeInsets(
            top: theme.components.badge.verticalPadding,
            leading: theme.components.badge.horizontalPadding,
            bottom: theme.components.badge.verticalPadding,
            trailing: theme.components.badge.horizontalPadding
        )
    }
}

/// Agnostic, accessible status and highlight badge.
/// Presentation layers can customize `tone`, `colors`, `textStyle`, `shape`, and `contentPadding`.
/// Always requires explicit `text` so status is never communicated by color alone (DESIGN.md §5).
public struct ElectraBadge: View {
    @Environment(\.electraTheme) private var theme

    private let text: String
    private let tone: ElectraBadgeTone
    private let colorsOverride: ElectraBadgeColors?
    private let textStyleOverride: ElectraTextStyle?
    private let shapeOverride: ElectraShape?
    private let contentPaddingOverride: EdgeInsets?
    private let borderWidthOverride: CGFloat?
    private let leadingSystemImage: String?
    private let iconSizeOverride: CGFloat?
    private let showStatusDot: Bool

    public init(
        text: String,
        tone: ElectraBadgeTone = .neutral,
        colors: ElectraBadgeColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        contentPadding: EdgeInsets? = nil,
        borderWidth: CGFloat? = nil,
        leadingSystemImage: String? = nil,
        iconSize: CGFloat? = nil,
        showStatusDot: Bool = false
    ) {
        self.text = text
        self.tone = tone
        self.colorsOverride = colors
        self.textStyleOverride = textStyle
        self.shapeOverride = shape
        self.contentPaddingOverride = contentPadding
        self.borderWidthOverride = borderWidth
        self.leadingSystemImage = leadingSystemImage
        self.iconSizeOverride = iconSize
        self.showStatusDot = showStatusDot
    }

    public var body: some View {
        let resolvedColors = colorsOverride ?? ElectraBadgeDefaults.colors(theme: theme, tone: tone)
        let resolvedTextStyle = textStyleOverride ?? theme.typography.caption
        let resolvedShape = shapeOverride ?? theme.components.badge.shape
        let resolvedPadding = contentPaddingOverride ?? ElectraBadgeDefaults.contentPadding(theme: theme)
        let resolvedBorderWidth = borderWidthOverride ?? theme.spacing.borderWidthThin
        let resolvedIconSize = iconSizeOverride ?? theme.components.badge.iconSize

        HStack(spacing: theme.spacing.xs) {
            if let leadingSystemImage {
                Image(systemName: leadingSystemImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: resolvedIconSize, height: resolvedIconSize)
                    .foregroundStyle(resolvedColors.contentColor)
                    .accessibilityHidden(true)
            } else if showStatusDot {
                Circle()
                    .fill(resolvedColors.contentColor)
                    .frame(width: theme.spacing.sm, height: theme.spacing.sm)
                    .accessibilityHidden(true)
            }

            Text(text)
                .electraTextStyle(resolvedTextStyle)
                .foregroundStyle(resolvedColors.contentColor)
                .lineLimit(1)
        }
        .padding(resolvedPadding)
        .background(resolvedColors.containerColor, in: resolvedShape)
        .overlay {
            if resolvedColors.borderColor != .clear {
                resolvedShape.stroke(resolvedColors.borderColor, lineWidth: resolvedBorderWidth)
            }
        }
        .accessibilityElement(children: .combine)
    }
}
