import Foundation

enum PreferencesMigration {
    private static let legacyBundleIdentifier = "com.johefernan.clawbar"
    private static let migrationKey = "legacyPreferencesMigrated"

    static func migrateLegacyPreferences() {
        let legacy = UserDefaults.standard.persistentDomain(forName: legacyBundleIdentifier) ?? [:]
        migrateLegacyPreferences(from: legacy, to: .standard)
    }

    static func migrateLegacyPreferences(from legacy: [String: Any], to defaults: UserDefaults) {
        guard defaults.object(forKey: migrationKey) == nil else { return }
        for key in ["gatewayURL", "showTouchBarBrightnessControl", "showTouchBarVolumeControl"] {
            if defaults.object(forKey: key) == nil, let value = legacy[key] {
                defaults.set(value, forKey: key)
            }
        }
        defaults.set(true, forKey: migrationKey)
    }
}
