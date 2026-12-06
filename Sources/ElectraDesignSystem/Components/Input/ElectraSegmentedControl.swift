import SwiftUI

public struct ElectraSegmentedControl<Option: Equatable>: View {
    @Environment(\.electraTheme) private var theme

    private let options: [Option]
    private let selectedOption: Option
    private let optionLabel: (Option) -> String
    private let textStyleOverride: ElectraTextStyle?
    private let shapeOverride: ElectraShape?
    private let containerColorOverride: Color?
    private let selectedSegmentColorOverride: Color?
    private let selectedTextColorOverride: Color?
    private let unselectedTextColorOverride: Color?
    private let onOptionSelected: (Option) -> Void

    public init(
        options: [Option],
        selectedOption: Option,
        optionLabel: @escaping (Option) -> String,
        textStyle: ElectraTextStyle? = nil,
        shape: ElectraShape? = nil,
        containerColor: Color? = nil,
        selectedSegmentColor: Color? = nil,
        selectedTextColor: Color? = nil,
        unselectedTextColor: Color? = nil,
        onOptionSelected: @escaping (Option) -> Void
    ) {
        self.options = options
        self.selectedOption = selectedOption
        self.optionLabel = optionLabel
        self.textStyleOverride = textStyle
        self.shapeOverride = shape
        self.containerColorOverride = containerColor
        self.selectedSegmentColorOverride = selectedSegmentColor
        self.selectedTextColorOverride = selectedTextColor
        self.unselectedTextColorOverride = unselectedTextColor
        self.onOptionSelected = onOptionSelected
    }

    public var body: some View {
        let resolvedTextStyle = textStyleOverride ?? theme.typography.label
        let resolvedShape = shapeOverride ?? theme.shapes.interactive
        let resolvedContainerColor = containerColorOverride ?? theme.colors.background.surfaceElevated
        let resolvedSelectedSegmentColor = selectedSegmentColorOverride ?? theme.colors.background.surface
        let resolvedSelectedTextColor = selectedTextColorOverride ?? theme.colors.action.primary
        let resolvedUnselectedTextColor = unselectedTextColorOverride ?? theme.colors.content.secondary

        HStack(spacing: theme.spacing.xs) {
            ForEach(Array(options.enumerated()), id: \.offset) { _, option in
                let isSelected = option == selectedOption
                Button {
                    onOptionSelected(option)
                } label: {
                    Text(optionLabel(option))
                        .electraTextStyle(resolvedTextStyle)
                        .foregroundStyle(isSelected ? resolvedSelectedTextColor : resolvedUnselectedTextColor)
                        .lineLimit(1)
                        .padding(.horizontal, theme.spacing.componentInternal)
                        .padding(.vertical, theme.spacing.contentInline)
                        .frame(maxWidth: .infinity, minHeight: theme.spacing.touchTargetMin)
                        .background(
                            isSelected ? resolvedSelectedSegmentColor : resolvedContainerColor,
                            in: resolvedShape
                        )
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
            }
        }
        .padding(theme.spacing.xs)
        .background(resolvedContainerColor, in: resolvedShape)
        .overlay {
            resolvedShape.stroke(theme.colors.border.default, lineWidth: theme.spacing.borderWidthThin)
        }
        .animation(theme.motion.feedbackAnimation, value: options.firstIndex(of: selectedOption))
    }
}
