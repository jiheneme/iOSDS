import SwiftUI

public struct ElectraSearchField: View {
    @Environment(\.electraTheme) private var theme
    @FocusState private var isFocused: Bool

    private let queryBinding: Binding<String>
    private let placeholder: String
    private let colorsOverride: ElectraInputColors?
    private let textStyleOverride: ElectraTextStyle?
    private let shapeOverride: ElectraShape?
    private let clearContentDescriptionOverride: String?
    private let onSubmit: (() -> Void)?

    public init(
        query: Binding<String>,
        placeholder: String,
        colors: ElectraInputColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        clearContentDescription: String? = nil,
        onSubmit: (() -> Void)? = nil
    ) {
        self.queryBinding = query
        self.placeholder = placeholder
        self.colorsOverride = colors
        self.textStyleOverride = textStyle
        self.shapeOverride = shape
        self.clearContentDescriptionOverride = clearContentDescription
        self.onSubmit = onSubmit
    }

    public init(
        query: String,
        placeholder: String,
        colors: ElectraInputColors? = nil,
        textStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        clearContentDescription: String? = nil,
        onSubmit: (() -> Void)? = nil,
        onQueryChange: @escaping @MainActor @Sendable (String) -> Void
    ) {
        self.init(
            query: Binding(
                get: { query },
                set: { newValue in
                    MainActor.assumeIsolated { onQueryChange(newValue) }
                }
            ),
            placeholder: placeholder,
            colors: colors,
            textStyle: textStyle,
            shape: shape,
            clearContentDescription: clearContentDescription,
            onSubmit: onSubmit
        )
    }

    public var body: some View {
        let tokens = theme.components.input
        let resolvedColors = colorsOverride ?? ElectraInputDefaults.colors(theme: theme)
        let resolvedTextStyle = textStyleOverride ?? theme.typography.bodyMedium
        let resolvedShape = shapeOverride ?? theme.shapes.interactive
        let resolvedClearDescription = clearContentDescriptionOverride ?? ElectraStrings.string("electra_ds_action_clear_search")

        let borderColor = isFocused ? resolvedColors.focusedBorderColor : resolvedColors.borderColor
        let borderWidth = isFocused ? tokens.borderWidthActive : tokens.borderWidthDefault

        HStack(spacing: theme.spacing.contentStack) {
            Image(systemName: "magnifyingglass")
                .resizable()
                .scaledToFit()
                .frame(width: theme.iconography.sm, height: theme.iconography.sm)
                .foregroundStyle(resolvedColors.placeholderColor)
                .accessibilityHidden(true)

            TextField(
                "",
                text: queryBinding,
                prompt: Text(placeholder)
                    .foregroundStyle(resolvedColors.placeholderColor)
            )
            .focused($isFocused)
            .electraTextStyle(resolvedTextStyle)
            .foregroundStyle(resolvedColors.textColor)
            .tint(resolvedColors.cursorColor)
            .submitLabel(.search)
            .onSubmit {
                onSubmit?()
            }
            .accessibilityLabel(placeholder)

            if !queryBinding.wrappedValue.isEmpty {
                Button {
                    queryBinding.wrappedValue = ""
                } label: {
                    Image(systemName: "xmark")
                        .resizable()
                        .scaledToFit()
                        .frame(width: theme.iconography.sm, height: theme.iconography.sm)
                        .foregroundStyle(resolvedColors.placeholderColor)
                        .frame(
                            minWidth: theme.spacing.touchTargetMin,
                            minHeight: theme.spacing.touchTargetMin
                        )
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(resolvedClearDescription)
            }
        }
        .padding(.leading, theme.spacing.componentInternal)
        .padding(.trailing, queryBinding.wrappedValue.isEmpty ? theme.spacing.componentInternal : theme.spacing.xs)
        .frame(maxWidth: .infinity, minHeight: tokens.minHeight, alignment: .leading)
        .background(resolvedColors.containerColor, in: resolvedShape)
        .overlay {
            resolvedShape.stroke(borderColor, lineWidth: borderWidth)
        }
        .animation(theme.motion.feedbackAnimation, value: isFocused)
    }
}
