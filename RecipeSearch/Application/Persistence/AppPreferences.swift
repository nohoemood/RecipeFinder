// AppPreferences.swift by mac 24.11.2026 

import Foundation

struct AppPreferences {

    private let defaults: UserDefaults
    
    private static let demoModeKey = "isDemoModeEnabled"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    // MARK: demoModeKey -
    var isDemoModeEnabled: Bool {
        get { return defaults.bool(forKey: Self.demoModeKey) }
    }

    func enableDemoMode() { defaults.set(true, forKey: Self.demoModeKey) }
    func disableDemoMode() { defaults.set(false, forKey: Self.demoModeKey) }
    
}
