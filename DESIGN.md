# ElectraDesignSystem (iOS) — Design System Specification

> Standalone SwiftUI Design System & Design Token specification (`Package.swift`, iOS 17+, Swift 6.0).

## 1. Purpose and Normative Rules

Provide a scalable, semantic-first, token-driven native iOS design system built with SwiftUI and distributed as an independent Swift Package.

- **MUST** maintain a single platform-independent JSON token source of truth under `design-tokens/`.
- **MUST** separate primitives, semantic roles, component tokens, themes, and SwiftUI implementations.
- **MUST NOT** hardcode visual styling (raw hex colors, `Color(red:...)`, point padding/frames, or primitive references) inside `Components/`.
- **MUST** favor composition, typed variants, accessibility, and independent package evolution.
- **MUST** distinguish observed visual properties from proposed dark-theme or Apple Human Interface Guidelines values in `ElectraPrimitives`.
- **MUST** keep the design system 100% domain-agnostic (zero business terminology such as vehicle charging, loyalty, or access passes, and zero networking or state-management dependencies).
- **MUST** make every component customizable from feature layers via typed `*Defaults` factories and semantic overrides (`colors`, `textStyle`, `shape`, `contentPadding`).
- **MUST** enforce architectural and accessibility invariants through automated `Swift Testing` checks.

## 2. Token Architecture

Dependency direction:

`Components` → `ComponentTokens` / `Foundations` → `SemanticTokens` → `Primitives` (`internal`)

Components may consume semantic tokens (`theme.colors`, `theme.typography`, `theme.spacing`, `theme.shapes`, `theme.elevation`, `theme.iconography`, `theme.motion`) directly when no component-specific contract is needed. Consumers outside `ElectraDesignSystem` cannot access `ElectraPrimitives` because its visibility is `internal`.

### 2.1 Primitive Tokens

Defined in `design-tokens/primitives.json` and mirrored in `Sources/ElectraDesignSystem/DesignTokens/Primitive/ElectraPrimitives.swift`.

- Authoritative layer for raw visual values (brand/neutral/functional palettes, spacing, radius, border widths, elevation, icon sizes, opacity, typography scale, motion durations, and cubic-bezier curves).
- Uses consistent numeric scales (`50`…`950`, `space50`…`space600`, `radius100`…`radiusFull`), never feature or screen names.

### 2.2 Semantic Tokens

Defined in `design-tokens/semantic.light.json` and `design-tokens/semantic.dark.json`, and modeled in `ElectraSemanticTokens.swift` and `Foundations/`:

| Category | Exposed Swift Contract | Key Roles |
|---|---|---|
| **Background** | `ElectraBackgroundColors` | `canvas`, `surface`, `surfaceLow`, `surfaceElevated`, `surfaceHigh`, `inverse` |
| **Content** | `ElectraContentColors` | `primary`, `secondary`, `disabled`, `inverse`, `onPrimary` |
| **Action** | `ElectraActionColors` | `primary`, `primaryContainer`, `onPrimaryContainer`, `secondary`, `secondaryContainer`, `onSecondaryContainer`, `destructive`, `onDestructive`, `disabledContainer` |
| **Border** | `ElectraBorderColors` | `default`, `strong`, `focused`, `disabled`, `error` |
| **Feedback** | `ElectraFeedbackColors` | `success`, `onSuccess`, `successContainer`, `warning`, `onWarning`, `warningContainer`, `error`, `onError`, `errorContainer`, `onErrorContainer`, `info`, `onInfo`, `infoContainer` |
| **Selection** | `ElectraSelectionColors` | `active`, `onActive`, `inactive`, `onInactive` |
| **Accent** | `ElectraAccentColors` | `highlight`, `onHighlight`, `brandSecondary` |
| **Spacing** | `ElectraSpacing` | `none`, `xs`…`xl`, `screenHorizontal`, `sectionVertical`, `contentInline`, `contentStack`, `componentInternal`, `listItem`, `touchTargetMin`, `borderWidthThin`, `borderWidthThick` |
| **Shapes** | `ElectraShapes` | `small`, `container`, `containerLarge`, `interactive`, `overlay`, `overlayTopOnly`, `badge`, `input` |
| **Typography** | `ElectraTypography` | `display`, `headingLarge`, `headingMedium`, `headingSmall`, `bodyLarge`, `bodyMedium`, `bodySmall`, `labelLarge`, `label`, `caption`, `price`, `metric`, `mono` |
| **Elevation** | `ElectraElevation` | `none`, `level1`, `level2`, `overlay` |
| **Iconography** | `ElectraIconography` | `xs`, `sm`, `md`, `lg`, `xl` |
| **Motion** | `ElectraMotion` | `feedbackAnimation`, `transitionEnterAnimation`, `transitionExitAnimation`, `overlayAnimation`, `reducedMotion` |

### 2.3 Component Tokens

Defined in `design-tokens/components.json` and `Sources/ElectraDesignSystem/DesignTokens/Component/ElectraComponentTokens.swift`.

Covers stable contracts for `button`, `card`, `input`, `badge`, `bottomSheet`, and `navigation` built exclusively from semantic tokens.

## 3. Foundations & SwiftUI Theme

- `ElectraTheme` injects resolved `ElectraThemeValues` via `@Environment(\.electraTheme)`.
- Automatically resolves Light (`electraLightColors()`) or Dark (`electraDarkColors()`) polarity from `@Environment(\.colorScheme)` and respects `@Environment(\.accessibilityReduceMotion)`, with optional explicit overrides (`ElectraTheme(darkTheme:reducedMotion:)`).
- `ElectraTypography` applies system Dynamic Type–compatible fonts with `.monospacedDigit()` tabular numerals enabled on `price`, `metric`, and `mono`.
- `Foundations/` contains contracts and environment wiring only; rendering views belong exclusively in `Components/`.

## 4. Generic Component Inventory

All components live in `Sources/ElectraDesignSystem/Components/`, one component (or `*Defaults` contract) per file:

| Category | Swift Files |
|---|---|
| **Badge** | `ElectraBadge.swift` (`ElectraBadge`, `ElectraBadgeTone`, `ElectraBadgeColors`, `ElectraBadgeDefaults`) |
| **BottomSheet** | `ElectraBottomSheet.swift` (`ElectraModalBottomSheet`, `ElectraSheetDragHandle`, `ElectraBottomSheetColors`, `ElectraBottomSheetDefaults`) |
| **Button** | `ElectraButton.swift`, `ElectraButtonDefaults.swift`, `ElectraIconButton.swift`, `ElectraFloatingActionButton.swift` |
| **Card** | `ElectraCard.swift`, `ElectraCardDefaults.swift`, `ElectraInteractiveCard.swift`, `ElectraListItem.swift`, `ElectraSectionHeader.swift`, `ElectraInfoBanner.swift` |
| **Divider** | `ElectraDivider.swift` |
| **Feedback** | `ElectraFeedbackDefaults.swift`, `ElectraLoadingIndicator.swift`, `ElectraProgressBar.swift`, `ElectraSnackbarHost.swift`, `ElectraStateView.swift` |
| **Input** | `ElectraInputDefaults.swift`, `ElectraTextField.swift`, `ElectraSearchField.swift`, `ElectraSwitch.swift`, `ElectraFilterChip.swift`, `ElectraSegmentedControl.swift` |
| **Navigation** | `ElectraNavigationDefaults.swift`, `ElectraTopAppBar.swift`, `ElectraBottomNavBar.swift`, `ElectraTabRow.swift` |

## 5. Accessibility & Localization

- **Contrast**: All Light and Dark semantic foreground/background pairs meet at least a 4.5:1 accessibility contrast ratio for normal text.
- **Touch Targets**: Interactive controls enforce a minimum 48pt hit area (`theme.spacing.touchTargetMin`).
- **VoiceOver**: Meaningful accessibility labels, `.isButton`/`.isHeader`/`.isSelected` traits, combined elements where appropriate, and `.accessibilityHidden(true)` on decorative icons and dividers.
- **Reduced Motion**: `ElectraMotion` returns `nil` animations when `accessibilityReduceMotion` is enabled.
- **Non-Color Status**: `ElectraBadge` always requires explicit `text` alongside color/dot/icon indicators.
- **Localization**: Built-in accessibility and preview labels are localized in `Resources/en.lproj/Localizable.strings` and `Resources/fr.lproj/Localizable.strings` via `ElectraStrings` (`Bundle.module`).

## 6. Repository Structure

```text
.
├── .github/workflows/ci.yml
├── .gitignore
├── DESIGN.md
├── Package.swift
├── README.md
├── design-tokens/
│   ├── components.json
│   ├── primitives.json
│   ├── semantic.dark.json
│   └── semantic.light.json
├── Sources/ElectraDesignSystem/
│   ├── Components/
│   │   ├── Badge/
│   │   ├── BottomSheet/
│   │   ├── Button/
│   │   ├── Card/
│   │   ├── Divider/
│   │   ├── Feedback/
│   │   ├── Input/
│   │   └── Navigation/
│   ├── DesignTokens/
│   │   ├── Component/
│   │   ├── Primitive/
│   │   └── Semantic/
│   ├── Foundations/
│   ├── Previews/
│   └── Resources/
│       ├── ElectraStrings.swift
│       ├── en.lproj/Localizable.strings
│       └── fr.lproj/Localizable.strings
└── Tests/ElectraDesignSystemTests/
    └── ElectraDesignSystemTests.swift
```

## 7. Automated Guardrails (`Swift Testing`)

`Tests/ElectraDesignSystemTests/ElectraDesignSystemTests.swift` runs on every test pass to guarantee:

1. **Text Contrast (`>= 4.5:1`)** across all Light and Dark semantic pairs.
2. **Domain Neutrality** across `semantic.light.json` and `semantic.dark.json`.
3. **Foundations & Component Contracts** integrity (48pt touch targets, zero baseline elevation, reduced-motion handling, tabular numerals).
4. **JSON Token Alias Integrity** (Light/Dark parity and cycle-free `{alias}` resolution across all four JSON specs).
5. **Strict Token Usage in Components** (rejects `ElectraPrimitives`, hex literals, raw `Color(...)`, and hardcoded numeric `.padding` / `.frame` values under `Components/`).
