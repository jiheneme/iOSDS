#if DEBUG
import SwiftUI

#Preview("Buttons & Badges — Light & Dark") {
    HStack(spacing: 16) {
        ElectraTheme(darkTheme: false) {
            ButtonsAndBadgesPreviewContent()
        }
        ElectraTheme(darkTheme: true) {
            ButtonsAndBadgesPreviewContent()
        }
    }
    .padding()
}

#Preview("Containers, Inputs & Navigation") {
    ElectraTheme {
        ContainersAndInputsPreviewContent()
    }
}

#Preview("Feedback & Dynamic Type XXXL") {
    ElectraTheme {
        FeedbackPreviewContent()
            .environment(\.dynamicTypeSize, .xxxLarge)
    }
}

private struct ButtonsAndBadgesPreviewContent: View {
    @Environment(\.electraTheme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.contentStack) {
            ElectraButton(
                text: ElectraStrings.string("electra_ds_preview_cta_primary"),
                variant: .primary,
                fullWidth: true,
                onClick: {}
            )
            ElectraButton(
                text: ElectraStrings.string("electra_ds_preview_cta_secondary"),
                variant: .secondary,
                fullWidth: true,
                onClick: {}
            )
            ElectraButton(
                text: ElectraStrings.string("electra_ds_preview_cta_disabled"),
                variant: .primary,
                enabled: false,
                fullWidth: true,
                onClick: {}
            )
            ElectraButton(
                text: ElectraStrings.string("electra_ds_preview_cta_destructive"),
                variant: .destructive,
                fullWidth: true,
                onClick: {}
            )
            HStack(spacing: theme.spacing.contentInline) {
                ElectraBadge(
                    text: ElectraStrings.string("electra_ds_preview_badge_accent"),
                    tone: .accent,
                    leadingSystemImage: "sparkles"
                )
                ElectraBadge(
                    text: ElectraStrings.string("electra_ds_preview_badge_success"),
                    tone: .success,
                    showStatusDot: true
                )
                ElectraBadge(
                    text: ElectraStrings.string("electra_ds_preview_badge_error"),
                    tone: .error,
                    showStatusDot: true
                )
            }
        }
        .padding(theme.spacing.componentInternal)
        .background(theme.colors.background.canvas)
    }
}

private struct ContainersAndInputsPreviewContent: View {
    @Environment(\.electraTheme) private var theme
    @State private var query = ""
    @State private var firstSelected = true
    @State private var switchOn = true
    @State private var selectedTab = 0

    var body: some View {
        let tabs = [
            ElectraStrings.string("electra_ds_preview_tab_first"),
            ElectraStrings.string("electra_ds_preview_tab_second"),
            ElectraStrings.string("electra_ds_preview_tab_third")
        ]
        let destinations = [
            ElectraNavDestination(route: 0, label: ElectraStrings.string("electra_ds_preview_nav_home"), systemImage: "house"),
            ElectraNavDestination(route: 1, label: ElectraStrings.string("electra_ds_preview_nav_explore"), systemImage: "magnifyingglass"),
            ElectraNavDestination(route: 2, label: ElectraStrings.string("electra_ds_preview_nav_activity"), systemImage: "bolt"),
            ElectraNavDestination(route: 3, label: ElectraStrings.string("electra_ds_preview_nav_profile"), systemImage: "person")
        ]

        VStack(spacing: theme.spacing.contentStack) {
            ElectraTopAppBar(
                title: ElectraStrings.string("electra_ds_preview_nav_title"),
                onBackClick: {}
            )
            ElectraTabRow(
                tabs: [0, 1, 2],
                selectedTab: selectedTab,
                tabLabel: { tabs[$0] },
                onSelectTab: { selectedTab = $0 }
            )
            ElectraSectionHeader(
                title: ElectraStrings.string("electra_ds_preview_section_title"),
                actionLabel: ElectraStrings.string("electra_ds_preview_section_action"),
                onActionClick: {}
            )
            ElectraInfoBanner(
                message: ElectraStrings.string("electra_ds_preview_banner_info"),
                tone: .info
            )
            ElectraCard {
                ElectraListItem(
                    title: ElectraStrings.string("electra_ds_preview_item_title"),
                    subtitle: ElectraStrings.string("electra_ds_preview_item_subtitle"),
                    leadingSystemImage: "circle.grid.2x2",
                    onClick: {}
                )
            }
            ElectraSearchField(
                query: $query,
                placeholder: ElectraStrings.string("electra_ds_preview_input_default_label")
            )
            ElectraTextField(
                value: ElectraStrings.string("electra_ds_preview_input_error_sample"),
                label: ElectraStrings.string("electra_ds_preview_input_error_label"),
                errorMessage: ElectraStrings.string("electra_ds_preview_input_error_message"),
                onValueChange: { _ in }
            )
            HStack(spacing: theme.spacing.contentInline) {
                ElectraFilterChip(
                    label: ElectraStrings.string("electra_ds_preview_chip_first"),
                    selected: firstSelected,
                    onClick: { firstSelected.toggle() }
                )
                ElectraFilterChip(
                    label: ElectraStrings.string("electra_ds_preview_chip_second"),
                    selected: !firstSelected,
                    onClick: { firstSelected.toggle() }
                )
            }
            ElectraSwitch(
                isOn: $switchOn,
                label: ElectraStrings.string("electra_ds_preview_section_title")
            )
            ElectraBottomNavBar(
                destinations: destinations,
                currentRoute: 0,
                onSelectRoute: { _ in }
            )
        }
        .padding(theme.spacing.componentInternal)
        .background(theme.colors.background.canvas)
    }
}

private struct FeedbackPreviewContent: View {
    @Environment(\.electraTheme) private var theme

    var body: some View {
        VStack(spacing: theme.spacing.contentStack) {
            ElectraProgressBar(progress: 0.65)
            ElectraLoadingIndicator(label: ElectraStrings.string("electra_ds_action_loading"))
            ElectraStateView(
                kind: .error,
                title: ElectraStrings.string("electra_ds_preview_error_title"),
                description: ElectraStrings.string("electra_ds_preview_error_description"),
                actionLabel: ElectraStrings.string("electra_ds_preview_error_retry"),
                onActionClick: {}
            )
        }
        .padding(theme.spacing.componentInternal)
        .background(theme.colors.background.canvas)
    }
}
#endif
