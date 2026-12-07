import SwiftUI

public struct ElectraSwitch: View {
    @Environment(\.electraTheme) private var theme

    private let isOnBinding: Binding<Bool>
    private let label: String
    private let labelStyleOverride: ElectraTextStyle?
    private let labelColorOverride: Color?
    private let checkedTrackColorOverride: Color?
    private let enabled: Bool

    public init(
        isOn: Binding<Bool>,
        label: String,
        labelStyle: ElectraTextStyle? = nil,
        labelColor: Color? = nil,
        checkedTrackColor: Color? = nil,
        enabled: Bool = true
    ) {
        self.isOnBinding = isOn
        self.label = label
        self.labelStyleOverride = labelStyle
        self.labelColorOverride = labelColor
        self.checkedTrackColorOverride = checkedTrackColor
        self.enabled = enabled
    }

    public init(
        checked: Bool,
        label: String,
        labelStyle: ElectraTextStyle? = nil,
        labelColor: Color? = nil,
        checkedTrackColor: Color? = nil,
        enabled: Bool = true,
        onCheckedChange: @escaping @MainActor @Sendable (Bool) -> Void
    ) {
        self.init(
            isOn: Binding(
                get: { checked },
                set: { newValue in
                    MainActor.assumeIsolated { onCheckedChange(newValue) }
                }
            ),
            label: label,
            labelStyle: labelStyle,
            labelColor: labelColor,
            checkedTrackColor: checkedTrackColor,
            enabled: enabled
        )
    }

    public var body: some View {
        let resolvedLabelStyle = labelStyleOverride ?? theme.typography.bodyMedium
        let resolvedLabelColor = enabled
            ? (labelColorOverride ?? theme.colors.content.primary)
            : theme.colors.content.disabled
        let resolvedTint = checkedTrackColorOverride ?? theme.colors.action.primary

        Toggle(isOn: isOnBinding) {
            Text(label)
                .electraTextStyle(resolvedLabelStyle)
                .foregroundStyle(resolvedLabelColor)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .tint(resolvedTint)
        .disabled(!enabled)
        .padding(.vertical, theme.spacing.contentInline)
        .frame(maxWidth: .infinity, minHeight: theme.spacing.touchTargetMin)
    }
}
