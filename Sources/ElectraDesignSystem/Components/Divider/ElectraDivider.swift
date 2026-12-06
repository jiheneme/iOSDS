import SwiftUI

public struct ElectraDivider: View {
    @Environment(\.electraTheme) private var theme

    private let thicknessOverride: CGFloat?
    private let colorOverride: Color?

    public init(
        thickness: CGFloat? = nil,
        color: Color? = nil
    ) {
        self.thicknessOverride = thickness
        self.colorOverride = color
    }

    public var body: some View {
        Rectangle()
            .fill(colorOverride ?? theme.colors.border.default)
            .frame(height: thicknessOverride ?? theme.spacing.borderWidthThin)
            .frame(maxWidth: .infinity)
            .accessibilityHidden(true)
    }
}
