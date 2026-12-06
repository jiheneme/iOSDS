import SwiftUI

public struct ElectraInputColors: Sendable, Equatable {
    public let containerColor: Color
    public let disabledContainerColor: Color
    public let textColor: Color
    public let placeholderColor: Color
    public let disabledTextColor: Color
    public let labelColor: Color
    public let borderColor: Color
    public let focusedBorderColor: Color
    public let errorBorderColor: Color
    public let disabledBorderColor: Color
    public let supportingTextColor: Color
    public let errorTextColor: Color
    public let cursorColor: Color

    public init(
        containerColor: Color,
        disabledContainerColor: Color,
        textColor: Color,
        placeholderColor: Color,
        disabledTextColor: Color,
        labelColor: Color,
        borderColor: Color,
        focusedBorderColor: Color,
        errorBorderColor: Color,
        disabledBorderColor: Color,
        supportingTextColor: Color,
        errorTextColor: Color,
        cursorColor: Color
    ) {
        self.containerColor = containerColor
        self.disabledContainerColor = disabledContainerColor
        self.textColor = textColor
        self.placeholderColor = placeholderColor
        self.disabledTextColor = disabledTextColor
        self.labelColor = labelColor
        self.borderColor = borderColor
        self.focusedBorderColor = focusedBorderColor
        self.errorBorderColor = errorBorderColor
        self.disabledBorderColor = disabledBorderColor
        self.supportingTextColor = supportingTextColor
        self.errorTextColor = errorTextColor
        self.cursorColor = cursorColor
    }
}

public struct ElectraChipColors: Sendable, Equatable {
    public let containerColor: Color
    public let labelColor: Color
    public let selectedContainerColor: Color
    public let selectedLabelColor: Color
    public let selectedIconColor: Color
    public let borderColor: Color
    public let selectedBorderColor: Color

    public init(
        containerColor: Color,
        labelColor: Color,
        selectedContainerColor: Color,
        selectedLabelColor: Color,
        selectedIconColor: Color,
        borderColor: Color,
        selectedBorderColor: Color
    ) {
        self.containerColor = containerColor
        self.labelColor = labelColor
        self.selectedContainerColor = selectedContainerColor
        self.selectedLabelColor = selectedLabelColor
        self.selectedIconColor = selectedIconColor
        self.borderColor = borderColor
        self.selectedBorderColor = selectedBorderColor
    }
}

public enum ElectraInputDefaults {
    public static func colors(
        theme: ElectraThemeValues,
        containerColor: Color? = nil,
        disabledContainerColor: Color? = nil,
        textColor: Color? = nil,
        placeholderColor: Color? = nil,
        disabledTextColor: Color? = nil,
        labelColor: Color? = nil,
        borderColor: Color? = nil,
        focusedBorderColor: Color? = nil,
        errorBorderColor: Color? = nil,
        disabledBorderColor: Color? = nil,
        supportingTextColor: Color? = nil,
        errorTextColor: Color? = nil,
        cursorColor: Color? = nil
    ) -> ElectraInputColors {
        let tokens = theme.components.input
        let themeColors = theme.colors
        let resolvedFocusedBorder = focusedBorderColor ?? tokens.borderFocused
        return ElectraInputColors(
            containerColor: containerColor ?? tokens.background,
            disabledContainerColor: disabledContainerColor ?? tokens.backgroundDisabled,
            textColor: textColor ?? tokens.contentDefault,
            placeholderColor: placeholderColor ?? tokens.contentPlaceholder,
            disabledTextColor: disabledTextColor ?? tokens.contentDisabled,
            labelColor: labelColor ?? themeColors.content.primary,
            borderColor: borderColor ?? tokens.borderDefault,
            focusedBorderColor: resolvedFocusedBorder,
            errorBorderColor: errorBorderColor ?? tokens.borderError,
            disabledBorderColor: disabledBorderColor ?? tokens.borderDisabled,
            supportingTextColor: supportingTextColor ?? themeColors.content.secondary,
            errorTextColor: errorTextColor ?? themeColors.feedback.error,
            cursorColor: cursorColor ?? resolvedFocusedBorder
        )
    }

    public static func chipColors(
        theme: ElectraThemeValues,
        containerColor: Color? = nil,
        labelColor: Color? = nil,
        selectedContainerColor: Color? = nil,
        selectedLabelColor: Color? = nil,
        selectedIconColor: Color? = nil,
        borderColor: Color? = nil,
        selectedBorderColor: Color? = nil
    ) -> ElectraChipColors {
        let themeColors = theme.colors
        return ElectraChipColors(
            containerColor: containerColor ?? themeColors.selection.inactive,
            labelColor: labelColor ?? themeColors.selection.onInactive,
            selectedContainerColor: selectedContainerColor ?? themeColors.selection.active,
            selectedLabelColor: selectedLabelColor ?? themeColors.selection.onActive,
            selectedIconColor: selectedIconColor ?? themeColors.action.primary,
            borderColor: borderColor ?? themeColors.border.default,
            selectedBorderColor: selectedBorderColor ?? themeColors.border.focused
        )
    }
}
