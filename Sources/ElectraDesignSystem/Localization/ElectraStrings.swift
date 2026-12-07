import Foundation

/// Loads localized default accessibility labels and preview/showcase strings from the package's `Bundle.module`.
/// Keeps components and previews self-contained without depending on the host app's localization files.
internal enum ElectraStrings {
    static func string(_ key: String) -> String {
        NSLocalizedString(key, tableName: nil, bundle: .module, comment: "")
    }

    static func progressPercentage(_ percent: Int) -> String {
        let format = NSLocalizedString("electra_ds_progress_percentage", tableName: nil, bundle: .module, comment: "")
        return String(format: format, locale: Locale.current, percent)
    }
}
