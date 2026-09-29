/**
 * File: LanguageThemeDialog.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct LanguageThemeDialog: View {
    public var currentTheme: AppThemeMode
    public var currentLanguage: SupportedLanguage
    public var onSelectTheme: (AppThemeMode) -> Void
    public var onSelectLanguage: (SupportedLanguage) -> Void
    public var onDismiss: () -> Void

    public init(
        currentTheme: AppThemeMode,
        currentLanguage: SupportedLanguage,
        onSelectTheme: @escaping (AppThemeMode) -> Void,
        onSelectLanguage: @escaping (SupportedLanguage) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.currentTheme = currentTheme
        self.currentLanguage = currentLanguage
        self.onSelectTheme = onSelectTheme
        self.onSelectLanguage = onSelectLanguage
        self.onDismiss = onDismiss
    }

    @State private var selectedTab = 0

    public var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("", selection: $selectedTab) {
                    Text("Language").tag(0)
                    Text("Theme").tag(1)
                }
                .pickerStyle(.segmented)
                .padding()

                if selectedTab == 0 {
                    List(SupportedLanguage.allCases, id: \.self) { language in
                        Button {
                            onSelectLanguage(language)
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(language.displayName)
                                        .foregroundStyle(.primary)
                                    Text(language.nativeName + (language.isRtl ? " • RTL" : ""))
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                if language == currentLanguage {
                                    Image(systemName: "checkmark")
                                        .foregroundStyle(brandAccent)
                                        .fontWeight(.bold)
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    .listStyle(.plain)
                } else {
                    List(AppThemeMode.allCases, id: \.self) { mode in
                        Button {
                            onSelectTheme(mode)
                        } label: {
                            HStack {
                                Image(systemName: mode == .dark ? "moon.fill" : mode == .light ? "sun.max.fill" : "circle.lefthalf.filled")
                                    .foregroundStyle(.secondary)
                                    .frame(width: 24)
                                Text(mode.rawValue.capitalized)
                                    .foregroundStyle(.primary)
                                Spacer()
                                if mode == currentTheme {
                                    Image(systemName: "checkmark")
                                        .foregroundStyle(brandAccent)
                                        .fontWeight(.bold)
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Quick Settings")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done", action: onDismiss)
                }
            }
        }
        .accessibilityIdentifier("dialog_language_theme")
    }
}

#Preview {
    LanguageThemeDialog(
        currentTheme: .dark,
        currentLanguage: .english,
        onSelectTheme: { _ in },
        onSelectLanguage: { _ in },
        onDismiss: {}
    )
}
