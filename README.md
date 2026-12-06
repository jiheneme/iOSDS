# ElectraDesignSystem (iOS SwiftUI)

Standalone, modular, domain-agnostic SwiftUI Design System distributed as a Swift Package (`Package.swift` + JSON `design-tokens/` specs + `Swift Testing` suite).

## Requirements

- **iOS**: 17.0+
- **Swift**: 6.0+
- **Xcode**: 16.0+

## Installation (Swift Package Manager)

Add `ElectraDesignSystem` to any Xcode project via **File → Add Package Dependencies…** using this GitHub repository URL, or declare it in `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/<your-org>/electra-design-system-ios.git", from: "1.0.0")
]
```

Then add `"ElectraDesignSystem"` to your target's dependencies.

## Architecture & Rules

- **Strict Token Layering**: `Components` → `ComponentTokens` / `Foundations` → `SemanticTokens` → `Primitives` (`internal enum ElectraPrimitives`). Components never access raw primitives, hex values, or hardcoded layout dimensions.
- **100% Domain-Agnostic**: Zero business-specific concepts (`charging`, `loyalty`, `access passes`, etc.). Feature screens specialize components via semantic parameters (`tone`, `variant`, `colors`, `textStyle`, `shape`, `contentPadding`).
- **One Component Per File**: Each visual component and `*Defaults` contract lives in its own dedicated Swift file (`Badge/`, `BottomSheet/`, `Button/`, `Card/`, `Divider/`, `Feedback/`, `Input/`, `Navigation/`).
- **Non-Rendering Foundations**: `Foundations/` defines contracts only (`Spacing`, `Shapes`, `Elevation`, `Iconography`, `Motion`, `Typography`, `Theme`). Rendering dividers belong in `Components/Divider/ElectraDivider.swift`.
- **Localized Strings & Isolated Previews**: Built-in accessibility and preview labels come from `Resources/{en,fr}.lproj/Localizable.strings` via `ElectraStrings` (`Bundle.module`), and all `#Preview` blocks are wrapped in `#if DEBUG` inside `Previews/ElectraDesignSystemPreviews.swift`.

## Component Inventory

| Category | Components |
|---|---|
| **Badge** | `ElectraBadge`, `ElectraBadgeDefaults`, `ElectraBadgeTone`, `ElectraBadgeColors` |
| **Bottom Sheet** | `ElectraModalBottomSheet`, `ElectraSheetDragHandle`, `ElectraBottomSheetDefaults` |
| **Button** | `ElectraButton`, `ElectraButtonDefaults`, `ElectraIconButton`, `ElectraFloatingActionButton` |
| **Card & Layout** | `ElectraCard`, `ElectraInteractiveCard`, `ElectraCardDefaults`, `ElectraListItem`, `ElectraSectionHeader`, `ElectraInfoBanner` |
| **Divider** | `ElectraDivider` |
| **Feedback** | `ElectraLoadingIndicator`, `ElectraProgressBar`, `ElectraSnackbarHost`, `ElectraStateView`, `ElectraFeedbackDefaults` |
| **Input** | `ElectraTextField`, `ElectraSearchField`, `ElectraSwitch`, `ElectraFilterChip`, `ElectraSegmentedControl`, `ElectraInputDefaults` |
| **Navigation** | `ElectraTopAppBar`, `ElectraBottomNavBar`, `ElectraTabRow`, `ElectraNavigationDefaults` |

## Usage

Wrap your root view hierarchy with `ElectraTheme` (automatically adapts to system `colorScheme` and `accessibilityReduceMotion`):

```swift
import SwiftUI
import ElectraDesignSystem

@main
struct ElectraApp: App {
    var body: some Scene {
        WindowGroup {
            ElectraTheme {
                ContentView()
            }
        }
    }
}
```

Inside child views, read theme tokens from the SwiftUI environment:

```swift
struct ContentView: View {
    @Environment(\.electraTheme) private var theme

    var body: some View {
        ElectraCard {
            ElectraSectionHeader(title: "Overview")
            ElectraDivider()
            ElectraButton(text: "Continue", variant: .primary, fullWidth: true) {
                // Handle action
            }
        }
        .padding(theme.spacing.screenHorizontal)
    }
}
```

## Verification (Swift Testing)

Run tests from Xcode (`Cmd+U`) or via `xcodebuild` on macOS:

```bash
xcodebuild test -scheme ElectraDesignSystem -destination 'platform=iOS Simulator,name=iPhone 16'
```

The `ElectraDesignSystemTests` suite enforces:

- **Text Contrast (`>= 4.5:1`)** (`lightAndDarkThemesMeetMinimumContrast`): Validates >= 4.5:1 contrast across Light and Dark semantic foreground/background pairs.
- **Domain Neutrality** (`designSystemTokensAreDomainAgnostic`): Ensures no business-specific prefix leaks into semantic JSON tokens.
- **Foundations & Component Contracts** (`componentTokensAndFoundationsBuildCleanly`): Verifies >= 48pt minimum touch targets, zero baseline elevation, reduced-motion support, and tabular numeral rules.
- **Token Alias Resolution** (`jsonTokenFilesResolveAllAliasesWithoutCycles`): Verifies Light/Dark parity and cycle-free `{alias}` resolution across `design-tokens/`.
- **No Raw Values in Components** (`componentsContainNoRawValuesOrPrimitiveImports`): Scans `Sources/ElectraDesignSystem/Components/` to reject primitive references, raw `Color(...)`, hex literals, and hardcoded point padding/frames.

See [DESIGN.md](./DESIGN.md) for the complete architecture and token specification.
