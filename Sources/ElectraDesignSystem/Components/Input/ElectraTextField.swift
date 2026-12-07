import SwiftUI

public struct ElectraTextField<TrailingContent: View>: View {
    @Environment(\.electraTheme) private var theme
    @FocusState private var isFocused: Bool

    private let textBinding: Binding<String>
    private let label: String
    private let placeholder: String?
    private let supportingText: String?
    private let errorMessage: String?
    private let colorsOverride: ElectraInputColors?
    private let textStyleOverride: ElectraTextStyle?
    private let labelStyleOverride: ElectraTextStyle?
    private let supportingTextStyleOverride: ElectraTextStyle?
    private let shapeOverride: ElectraShape?
    private let enabled: Bool
    private let singleLine: Bool
    private let leadingSystemImage: String?
    private let trailingContent: (() -> TrailingContent)?
    private let submitLabel: SubmitLabel
    private let onSubmit: (() -> Void)?

    public init(
        text: Binding<String>,
        label: String,
        placeholder: String? = nil,
        supportingText: String? = nil,
        errorMessage: String? = nil,
        colors: ElectraInputColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        labelStyle: ElectraTextStyle? = nil,
        supportingTextStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        enabled: Bool = true,
        singleLine: Bool = true,
        leadingSystemImage: String? = nil,
        submitLabel: SubmitLabel = .done,
        onSubmit: (() -> Void)? = nil,
        @ViewBuilder trailingContent: @escaping () -> TrailingContent
    ) {
        self.textBinding = text
        self.label = label
        self.placeholder = placeholder
        self.supportingText = supportingText
        self.errorMessage = errorMessage
        self.colorsOverride = colors
        self.textStyleOverride = textStyle
        self.labelStyleOverride = labelStyle
        self.supportingTextStyleOverride = supportingTextStyle
        self.shapeOverride = shape
        self.enabled = enabled
        self.singleLine = singleLine
        self.leadingSystemImage = leadingSystemImage
        self.submitLabel = submitLabel
        self.onSubmit = onSubmit
        self.trailingContent = trailingContent
    }

    public init(
        value: String,
        label: String,
        placeholder: String? = nil,
        supportingText: String? = nil,
        errorMessage: String? = nil,
        colors: ElectraInputColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        labelStyle: ElectraTextStyle? = nil,
        supportingTextStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        enabled: Bool = true,
        singleLine: Bool = true,
        leadingSystemImage: String? = nil,
        submitLabel: SubmitLabel = .done,
        onSubmit: (() -> Void)? = nil,
        onValueChange: @escaping @MainActor @Sendable (String) -> Void,
        @ViewBuilder trailingContent: @escaping () -> TrailingContent
    ) {
        self.init(
            text: Binding(
                get: { value },
                set: { newValue in
                    MainActor.assumeIsolated { onValueChange(newValue) }
                }
            ),
            label: label,
            placeholder: placeholder,
            supportingText: supportingText,
            errorMessage: errorMessage,
            colors: colors,
            textStyle: textStyle,
            labelStyle: labelStyle,
            supportingTextStyle: supportingTextStyle,
            shape: shape,
            enabled: enabled,
            singleLine: singleLine,
            leadingSystemImage: leadingSystemImage,
            submitLabel: submitLabel,
            onSubmit: onSubmit,
            trailingContent: trailingContent
        )
    }

    public var body: some View {
        let tokens = theme.components.input
        let resolvedColors = colorsOverride ?? ElectraInputDefaults.colors(theme: theme)
        let resolvedTextStyle = textStyleOverride ?? theme.typography.bodyLarge
        let resolvedLabelStyle = labelStyleOverride ?? theme.typography.label
        let resolvedSupportingStyle = supportingTextStyleOverride ?? theme.typography.bodySmall
        let resolvedShape = shapeOverride ?? tokens.shape
        let isError = errorMessage != nil

        let borderColor: Color = if !enabled {
            resolvedColors.disabledBorderColor
        } else if isError {
            resolvedColors.errorBorderColor
        } else if isFocused {
            resolvedColors.focusedBorderColor
        } else {
            resolvedColors.borderColor
        }

        let borderWidth = (isError || isFocused) ? tokens.borderWidthActive : tokens.borderWidthDefault
        let containerColor = enabled ? resolvedColors.containerColor : resolvedColors.disabledContainerColor
        let contentColor = enabled ? resolvedColors.textColor : resolvedColors.disabledTextColor

        VStack(alignment: .leading, spacing: theme.spacing.xs) {
            Text(label)
                .electraTextStyle(resolvedLabelStyle)
                .foregroundStyle(enabled ? resolvedColors.labelColor : resolvedColors.disabledTextColor)

            HStack(spacing: theme.spacing.contentStack) {
                if let leadingSystemImage {
                    Image(systemName: leadingSystemImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: theme.iconography.sm, height: theme.iconography.sm)
                        .foregroundStyle(enabled ? resolvedColors.placeholderColor : resolvedColors.disabledTextColor)
                        .accessibilityHidden(true)
                }

                TextField(
                    "",
                    text: textBinding,
                    prompt: placeholder.map {
                        Text($0)
                            .foregroundStyle(resolvedColors.placeholderColor)
                    },
                    axis: singleLine ? .horizontal : .vertical
                )
                .focused($isFocused)
                .disabled(!enabled)
                .electraTextStyle(resolvedTextStyle)
                .foregroundStyle(contentColor)
                .tint(resolvedColors.cursorColor)
                .submitLabel(submitLabel)
                .onSubmit {
                    onSubmit?()
                }
                .accessibilityLabel(label)
                .accessibilityValue(errorMessage ?? textBinding.wrappedValue)

                if let trailingContent {
                    trailingContent()
                }
            }
            .padding(.horizontal, theme.spacing.componentInternal)
            .padding(.vertical, theme.spacing.contentStack)
            .frame(maxWidth: .infinity, minHeight: tokens.minHeight, alignment: .leading)
            .background(containerColor, in: resolvedShape)
            .overlay {
                resolvedShape.stroke(borderColor, lineWidth: borderWidth)
            }
            .animation(theme.motion.feedbackAnimation, value: isFocused)

            if let helper = errorMessage ?? supportingText {
                Text(helper)
                    .electraTextStyle(resolvedSupportingStyle)
                    .foregroundStyle(isError ? resolvedColors.errorTextColor : resolvedColors.supportingTextColor)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

public extension ElectraTextField where TrailingContent == EmptyView {
    init(
        text: Binding<String>,
        label: String,
        placeholder: String? = nil,
        supportingText: String? = nil,
        errorMessage: String? = nil,
        colors: ElectraInputColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        labelStyle: ElectraTextStyle? = nil,
        supportingTextStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        enabled: Bool = true,
        singleLine: Bool = true,
        leadingSystemImage: String? = nil,
        submitLabel: SubmitLabel = .done,
        onSubmit: (() -> Void)? = nil
    ) {
        self.textBinding = text
        self.label = label
        self.placeholder = placeholder
        self.supportingText = supportingText
        self.errorMessage = errorMessage
        self.colorsOverride = colors
        self.textStyleOverride = textStyle
        self.labelStyleOverride = labelStyle
        self.supportingTextStyleOverride = supportingTextStyle
        self.shapeOverride = shape
        self.enabled = enabled
        self.singleLine = singleLine
        self.leadingSystemImage = leadingSystemImage
        self.submitLabel = submitLabel
        self.onSubmit = onSubmit
        self.trailingContent = nil
    }

    init(
        value: String,
        label: String,
        placeholder: String? = nil,
        supportingText: String? = nil,
        errorMessage: String? = nil,
        colors: ElectraInputColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        labelStyle: ElectraTextStyle? = nil,
        supportingTextStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        enabled: Bool = true,
        singleLine: Bool = true,
        leadingSystemImage: String? = nil,
        submitLabel: SubmitLabel = .done,
        onSubmit: (() -> Void)? = nil,
        onValueChange: @escaping @MainActor @Sendable (String) -> Void
    ) {
        self.init(
            text: Binding(
                get: { value },
                set: { newValue in
                    MainActor.assumeIsolated { onValueChange(newValue) }
                }
            ),
            label: label,
            placeholder: placeholder,
            supportingText: supportingText,
            errorMessage: errorMessage,
            colors: colors,
            textStyle: textStyle,
            labelStyle: labelStyle,
            supportingTextStyle: supportingTextStyle,
            shape: shape,
            enabled: enabled,
            singleLine: singleLine,
            leadingSystemImage: leadingSystemImage,
            submitLabel: submitLabel,
            onSubmit: onSubmit
        )
    }
}
