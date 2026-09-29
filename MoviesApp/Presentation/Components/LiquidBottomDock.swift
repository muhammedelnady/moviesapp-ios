/**
 * File: LiquidBottomDock.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct LiquidBottomDock: View {
    public var selected: Route
    public var onSelect: (Route) -> Void

    public init(selected: Route, onSelect: @escaping (Route) -> Void) {
        self.selected = selected
        self.onSelect = onSelect
    }

    private struct Tab: Hashable {
        var route: Route
        var symbol: String
        var selectedSymbol: String
        var label: String
        var testTag: String
    }

    private var tabs: [Tab] {
        [
            Tab(route: .home, symbol: "house", selectedSymbol: "house.fill", label: "Home", testTag: "nav_home"),
            Tab(route: .explore, symbol: "magnifyingglass", selectedSymbol: "magnifyingglass", label: "Explore", testTag: "nav_explore"),
            Tab(route: .spatialLounge, symbol: "headphones", selectedSymbol: "headphones", label: "Spatial", testTag: "nav_spatial"),
            Tab(route: .mySpace, symbol: "person", selectedSymbol: "person.fill", label: "MySpace", testTag: "nav_myspace"),
        ]
    }

    public var body: some View {
        HStack(spacing: 16) {
            ForEach(tabs, id: \.route) { tab in
                let isSelected = selected == tab.route
                Button {
                    onSelect(tab.route)
                } label: {
                    ZStack(alignment: .bottom) {
                        if tab.route == .mySpace, isSelected {
                            RemotePosterImage(url: MovieStaticDataSource.avatarAlexAlt)
                                .scaledToFill()
                                .frame(width: 28, height: 28)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(brandAccent, lineWidth: 1.5))
                        } else {
                            Image(systemName: isSelected ? tab.selectedSymbol : tab.symbol)
                                .font(.system(size: 24))
                                .foregroundStyle(isSelected ? brandAccent : Color.primary.opacity(0.6))
                        }
                        if isSelected {
                            Circle()
                                .fill(brandAccentGlow)
                                .frame(width: 4, height: 4)
                                .offset(y: 8)
                        }
                    }
                    .frame(width: 44, height: 44)
                    .background(isSelected ? brandAccent.opacity(0.12) : Color.clear, in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(tab.label)
                .accessibilityIdentifier(tab.testTag)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 32))
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .strokeBorder(
                    LinearGradient(
                        colors: [Color.white.opacity(0.22), Color.white.opacity(0.06)],
                        startPoint: .top,
                        endPoint: .bottom
                    ),
                    lineWidth: 1
                )
        )
        .shadow(color: .black.opacity(0.5), radius: 20)
    }
}

#Preview("Dark") {
    LiquidBottomDock(selected: .home, onSelect: { _ in })
        .moviesAppTheme(.dark)
        .padding()
        .background(darkSurfaceLowest)
}

#Preview("Light") {
    LiquidBottomDock(selected: .mySpace, onSelect: { _ in })
        .moviesAppTheme(.light)
        .padding()
        .background(lightSurface)
}
