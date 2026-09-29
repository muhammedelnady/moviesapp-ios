/**
 * File: AppThemeViewModel.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

@Observable @MainActor
public final class AppThemeViewModel {
    public var appSettings = AppSettings()

    private let prefsRepo: any UserPreferencesRepository

    public init(repo: any UserPreferencesRepository) {
        self.prefsRepo = repo
    }

    public static func preview() -> AppThemeViewModel {
        AppThemeViewModel(repo: PreviewUserPreferencesRepository())
    }

    public var isRtl: Bool {
        appSettings.language.isRtl
    }

    public func load() async {
        if let settings = (await GetAppSettings(repo: prefsRepo).call()).data {
            appSettings = settings
        }
    }

    public func setThemeMode(_ mode: AppThemeMode) {
        Task {
            await UpdateAppSettings(repo: prefsRepo).call(themeMode: mode)
            await load()
        }
    }

    public func setLanguage(_ language: SupportedLanguage) {
        Task {
            await UpdateAppSettings(repo: prefsRepo).call(language: language)
            await load()
        }
    }

    public func toggleSpatialAudio(enabled: Bool) {
        Task {
            await UpdateAppSettings(repo: prefsRepo).call(spatialAudioEnabled: enabled)
            await load()
        }
    }
}
