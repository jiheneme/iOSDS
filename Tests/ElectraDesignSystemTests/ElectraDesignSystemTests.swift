import Foundation
import SwiftUI
import Testing
@testable import ElectraDesignSystem

@Suite("ElectraDesignSystem")
struct ElectraDesignSystemTests {

    /// Verifies that text remains readable on its background in both light and dark themes.
    /// Ensures visual accessibility compliance (>= 4.5:1 contrast ratio) across buttons, cards, banners, and badges.
    @Test("Light and dark themes meet >= 4.5:1 text contrast")
    func lightAndDarkThemesMeetMinimumContrast() {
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

    /// Ensures the design system remains domain-neutral and contains no business-specific terms.
    /// Feature screens remain free to adapt generic components to their own domain.
    @Test("Design system tokens are strictly domain-agnostic")
    func designSystemTokensAreDomainAgnostic() throws {
        let tokenDir = try resolveDesignTokensDirectory()
        let lightObject = try parseJsonObject(at: tokenDir.appendingPathComponent("semantic.light.json"))
        let darkObject = try parseJsonObject(at: tokenDir.appendingPathComponent("semantic.dark.json"))

        let lightTokens = flattenJsonTokens(lightObject)
        let darkTokens = flattenJsonTokens(darkObject)
        let forbiddenPrefixes = ["color.charging.", "color.loyalty.", "color.access."]

        for key in Array(lightTokens.keys) + Array(darkTokens.keys) {
            for prefix in forbiddenPrefixes {
                #expect(
                    !key.hasPrefix(prefix),
                    "Business domain token '\(key)' must not live in ElectraDesignSystem"
                )
            }
        }
    }

    /// Verifies that core theme rules (spacing, touch targets, animations, typography) assemble cleanly for components.
    /// Ensures buttons and inputs maintain comfortable touch targets and both themes build with no missing values.
    @Test("Foundations and component tokens assemble cleanly")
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

    /// Verifies that JSON token definition files are consistent, complete, and contain no broken or circular references.
    /// Prevents color or style updates from breaking a theme during token changes.
    @Test("JSON token files resolve all aliases without cycles")
    func jsonTokenFilesResolveAllAliasesWithoutCycles() throws {
        let tokenDir = try resolveDesignTokensDirectory()
        let primitiveTokens = flattenJsonTokens(try parseJsonObject(at: tokenDir.appendingPathComponent("primitives.json")))
        let lightTokens = flattenJsonTokens(try parseJsonObject(at: tokenDir.appendingPathComponent("semantic.light.json")))
        let darkTokens = flattenJsonTokens(try parseJsonObject(at: tokenDir.appendingPathComponent("semantic.dark.json")))
        let componentTokens = flattenJsonTokens(try parseJsonObject(at: tokenDir.appendingPathComponent("components.json")))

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

    /// Ensures visual components rely strictly on theme tokens and never on hardcoded colors or dimensions.
    /// Guarantees that global design system updates propagate automatically to every component.
    @Test("Components contain no raw values or primitive imports")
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

    private func flattenJsonTokens(_ node: [String: Any], prefix: String = "") -> [String: Any] {
        if let value = node["$value"] {
            return [prefix: value]
        }
        var result: [String: Any] = [:]
        for (key, value) in node {
            if key.hasPrefix("$") { continue }
            let nextPrefix = prefix.isEmpty ? key : "\(prefix).\(key)"
            if let nested = value as? [String: Any] {
                for (nestedKey, nestedValue) in flattenJsonTokens(nested, prefix: nextPrefix) {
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
