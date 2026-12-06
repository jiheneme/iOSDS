import Foundation
import SwiftUI
import Testing
@testable import ElectraDesignSystem

@Suite("ElectraDesignSystem")
struct ElectraDesignSystemTests {

    /// Vérifie que les textes restent toujours bien lisibles sur leurs fonds, aussi bien en thème clair qu'en thème sombre.
    /// Cela garantit le respect des règles d'accessibilité visuelle pour les boutons, cartes, messages et badges.
    @Test("Les thèmes clair et sombre respectent le contraste WCAG AA")
    func lightAndDarkThemesHaveValidWcagAaContrast() {
        let light = electraLightColors()
        let dark = electraDarkColors()

        #expect(!light.isDark)
        #expect(dark.isDark)
        #expect(light.background.canvas != dark.background.canvas)

        verifyThemeContrast(light, label: "Light")
        verifyThemeContrast(dark, label: "Dark")
    }

    private func verifyThemeContrast(_ colors: ElectraColors, label: String) {
        let pairs: [(String, Color, Color)] = [
            ("content.primary on canvas", colors.content.primary, colors.background.canvas),
            ("content.primary on surface", colors.content.primary, colors.background.surface),
            ("content.secondary on surface", colors.content.secondary, colors.background.surface),
            ("content.onPrimary on action.primary", colors.content.onPrimary, colors.action.primary),
            ("action.onPrimaryContainer on action.primaryContainer", colors.action.onPrimaryContainer, colors.action.primaryContainer),
            ("action.onSecondaryContainer on action.secondaryContainer", colors.action.onSecondaryContainer, colors.action.secondaryContainer),
            ("action.onDestructive on action.destructive", colors.action.onDestructive, colors.action.destructive),
            ("feedback.onErrorContainer on feedback.errorContainer", colors.feedback.onErrorContainer, colors.feedback.errorContainer),
            ("feedback.success on feedback.successContainer", colors.feedback.success, colors.feedback.successContainer),
            ("feedback.warning on feedback.warningContainer", colors.feedback.warning, colors.feedback.warningContainer),
            ("accent.onHighlight on accent.highlight", colors.accent.onHighlight, colors.accent.highlight)
        ]

        for (name, fg, bg) in pairs {
            let ratio = contrastRatio(fg: fg, bg: bg)
            #expect(ratio >= 4.5, "\(label) \(name) contrast ratio was \(ratio) (< 4.5)")
        }
    }

    /// S'assure que le Design System reste neutre et ne contient aucun terme lié à un métier ou cas d'usage précis.
    /// Les écrans applicatifs gardent ainsi toute liberté d'adapter les composants à leur propre domaine.
    @Test("Les tokens du Design System sont strictement neutres vis-à-vis du métier")
    func designSystemTokensAreDomainAgnostic() throws {
        let tokenDir = try resolveDesignTokensDirectory()
        let lightObject = try parseJsonObject(at: tokenDir.appendingPathComponent("semantic.light.json"))
        let darkObject = try parseJsonObject(at: tokenDir.appendingPathComponent("semantic.dark.json"))

        let lightTokens = flattenDtcgTokens(lightObject)
        let darkTokens = flattenDtcgTokens(darkObject)
        let forbiddenPrefixes = ["color.charging.", "color.loyalty.", "color.rfid."]

        for key in Array(lightTokens.keys) + Array(darkTokens.keys) {
            for prefix in forbiddenPrefixes {
                #expect(
                    !key.hasPrefix(prefix),
                    "Business domain token '\(key)' must not live in ElectraDesignSystem"
                )
            }
        }
    }

    /// Contrôle que les règles de base du thème (espacements, tailles tactiles, animations, typographie) s'assemblent correctement pour les composants.
    /// On vérifie ainsi que les boutons et champs gardent une taille confortable au toucher et que les deux thèmes fonctionnent sans valeur manquante.
    @Test("Les fondations et tokens de composants s'assemblent sans erreur")
    func componentTokensAndFoundationsBuildCleanly() {
        let spacing = defaultElectraSpacing()
        let shapes = defaultElectraShapes()
        let elevation = defaultElectraElevation()
        let iconography = defaultElectraIconography()
        let typography = defaultElectraTypography()

        #expect(spacing.touchTargetMin >= 48)
        #expect(elevation.none == 0)

        let normalMotion = defaultElectraMotion(reducedMotion: false)
        let reducedMotion = defaultElectraMotion(reducedMotion: true)
        #expect(normalMotion.transitionEnterSec > 0)
        #expect(normalMotion.feedbackDurationSec > 0)
        #expect(!normalMotion.reducedMotion)
        #expect(normalMotion.feedbackAnimation != nil)
        #expect(reducedMotion.reducedMotion)
        #expect(reducedMotion.feedbackAnimation == nil)

        for colors in [electraLightColors(), electraDarkColors()] {
            let components = createElectraComponentTokens(
                colors: colors,
                spacing: spacing,
                shapes: shapes,
                elevation: elevation,
                iconography: iconography
            )
            #expect(components.button.minHeight >= 48)
            #expect(components.input.minHeight >= 48)
            #expect(components.badge.accent.background != .clear)
            #expect(components.navigation.barBackground != .clear)
        }

        #expect(typography.price.isTabularNumbers)
        #expect(typography.metric.isTabularNumbers)
        #expect(typography.mono.isTabularNumbers)
        #expect(!typography.bodyMedium.isTabularNumbers)
    }

    /// Vérifie que les fichiers de définition des styles sont cohérents, complets et ne contiennent aucune référence cassée ou en boucle.
    /// Cela évite qu'un changement de couleur ou de style casse un thème lors d'une mise à jour.
    @Test("Les fichiers DTCG JSON résolvent tous leurs alias sans cycle")
    func dtcgJsonTokenFilesResolveAllAliasesWithoutCycles() throws {
        let tokenDir = try resolveDesignTokensDirectory()
        let primitiveTokens = flattenDtcgTokens(try parseJsonObject(at: tokenDir.appendingPathComponent("primitives.json")))
        let lightTokens = flattenDtcgTokens(try parseJsonObject(at: tokenDir.appendingPathComponent("semantic.light.json")))
        let darkTokens = flattenDtcgTokens(try parseJsonObject(at: tokenDir.appendingPathComponent("semantic.dark.json")))
        let componentTokens = flattenDtcgTokens(try parseJsonObject(at: tokenDir.appendingPathComponent("components.json")))

        #expect(!primitiveTokens.isEmpty)
        #expect(!lightTokens.isEmpty)
        #expect(!darkTokens.isEmpty)
        #expect(!componentTokens.isEmpty)

        for key in darkTokens.keys {
            #expect(lightTokens[key] != nil, "Dark token '\(key)' missing from light tokens")
        }

        let lightGraph = primitiveTokens.merging(lightTokens) { _, new in new }
            .merging(componentTokens) { _, new in new }
        let darkGraph = primitiveTokens.merging(lightTokens) { _, new in new }
            .merging(darkTokens) { _, new in new }
            .merging(componentTokens) { _, new in new }

        for key in lightGraph.keys {
            var visiting: Set<String> = []
            try resolveAlias(key: key, graph: lightGraph, visiting: &visiting)
        }
        for key in darkGraph.keys {
            var visiting: Set<String> = []
            try resolveAlias(key: key, graph: darkGraph, visiting: &visiting)
        }
    }

    /// S'assure que les composants visuels utilisent uniquement les styles du thème et jamais de couleurs ou de dimensions figées en dur.
    /// Ainsi, une évolution globale du Design System se propage automatiquement à tous les composants.
    @Test("Les composants ne contiennent ni valeurs brutes ni imports de primitives")
    func componentsContainNoRawValuesOrPrimitiveImports() throws {
        let componentsDir = packageRootDirectory()
            .appendingPathComponent("Sources/ElectraDesignSystem/Components", isDirectory: true)
        let swiftFiles = try collectSwiftFiles(in: componentsDir)
        #expect(!swiftFiles.isEmpty, "Expected Swift component files under \(componentsDir.path)")

        let forbiddenPatterns: [(String, NSRegularExpression)] = try [
            (#"ElectraPrimitives"#, try NSRegularExpression(pattern: #"ElectraPrimitives"#)),
            (#"0x[0-9A-Fa-f]+"#, try NSRegularExpression(pattern: #"0x[0-9A-Fa-f]+"#)),
            (#"Color\((red|hue|white|\.sRGB|\.displayP3)"#, try NSRegularExpression(pattern: #"Color\((red:|hue:|white:|\.sRGB|\.displayP3)"#)),
            (#"\.padding\([^a-zA-Z]*[0-9]+"#, try NSRegularExpression(pattern: #"\.padding\([^a-zA-Z]*[0-9]+"#)),
            (#"\.frame\([^)]*(width|height|minWidth|minHeight):\s*[0-9]+"#, try NSRegularExpression(pattern: #"\.frame\([^)]*(width|height|minWidth|minHeight):\s*[0-9]+"#))
        ]

        for fileURL in swiftFiles {
            let content = try String(contentsOf: fileURL, encoding: .utf8)
            let range = NSRange(location: 0, length: content.utf16.count)
            for (description, regex) in forbiddenPatterns {
                let match = regex.firstMatch(in: content, options: [], range: range)
                #expect(
                    match == nil,
                    "Forbidden pattern '\(description)' found in \(fileURL.lastPathComponent)"
                )
            }
        }
    }

    // MARK: - Helpers

    private func packageRootDirectory() -> URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
    }

    private func resolveDesignTokensDirectory() throws -> URL {
        let tokenDir = packageRootDirectory()
            .appendingPathComponent("design-tokens", isDirectory: true)
        #expect(
            FileManager.default.fileExists(atPath: tokenDir.path),
            "Could not find standalone design-tokens directory at \(tokenDir.path)"
        )
        return tokenDir
    }

    private func collectSwiftFiles(in directory: URL) throws -> [URL] {
        guard let enumerator = FileManager.default.enumerator(
            at: directory,
            includingPropertiesForKeys: [.isRegularFileKey]
        ) else {
            return []
        }
        var files: [URL] = []
        for case let fileURL as URL in enumerator where fileURL.pathExtension == "swift" {
            files.append(fileURL)
        }
        return files
    }

    private func parseJsonObject(at url: URL) throws -> [String: Any] {
        let data = try Data(contentsOf: url)
        let raw = try JSONSerialization.jsonObject(with: data)
        guard let object = raw as? [String: Any] else {
            Issue.record("Expected JSON dictionary at \(url.path)")
            return [:]
        }
        return object
    }

    private func flattenDtcgTokens(_ node: [String: Any], prefix: String = "") -> [String: Any] {
        if let value = node["$value"] {
            return [prefix: value]
        }
        var result: [String: Any] = [:]
        for (key, value) in node {
            if key.hasPrefix("$") { continue }
            let nextPrefix = prefix.isEmpty ? key : "\(prefix).\(key)"
            if let nested = value as? [String: Any] {
                for (nestedKey, nestedValue) in flattenDtcgTokens(nested, prefix: nextPrefix) {
                    result[nestedKey] = nestedValue
                }
            }
        }
        return result
    }

    private enum AliasError: Error {
        case cycle(String)
        case unresolved(alias: String, from: String)
    }

    @discardableResult
    private func resolveAlias(
        key: String,
        graph: [String: Any],
        visiting: inout Set<String>
    ) throws -> Any {
        guard visiting.insert(key).inserted else {
            Issue.record("Cyclic token alias detected at '\(key)'")
            throw AliasError.cycle(key)
        }
        defer { visiting.remove(key) }

        guard let value = graph[key] else {
            Issue.record("Missing key '\(key)'")
            throw AliasError.unresolved(alias: key, from: key)
        }

        if let str = value as? String, str.hasPrefix("{"), str.hasSuffix("}") {
            let target = String(str.dropFirst().dropLast())
            guard graph[target] != nil else {
                Issue.record("Unresolved token alias '\(str)' from '\(key)'")
                throw AliasError.unresolved(alias: str, from: key)
            }
            return try resolveAlias(key: target, graph: graph, visiting: &visiting)
        }
        return value
    }

    private func contrastRatio(fg: Color, bg: Color) -> Double {
        let l1 = relativeLuminance(fg)
        let l2 = relativeLuminance(bg)
        let lighter = max(l1, l2)
        let darker = min(l1, l2)
        return (lighter + 0.05) / (darker + 0.05)
    }

    private func relativeLuminance(_ color: Color) -> Double {
        let resolved = color.resolve(in: EnvironmentValues())
        func linearize(_ channel: Float) -> Double {
            let c = Double(channel)
            return c <= 0.03928 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linearize(resolved.red)
            + 0.7152 * linearize(resolved.green)
            + 0.0722 * linearize(resolved.blue)
    }
}
