/**
 * File: ContentView.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct ContentView: View {
    @Binding public var path: [Route]
    @State private var container: DIContainer
    @State private var homeViewModel: HomeViewModel
    @State private var exploreViewModel: ExploreViewModel
    @State private var detailsViewModel: MovieDetailsViewModel
    @State private var playerViewModel: PlayerViewModel
    @State private var mySpaceViewModel: MySpaceViewModel
    @State private var appThemeViewModel: AppThemeViewModel
    @State private var showLanguageTheme = false
    @State private var showWidgets = false

    public init(
        path: Binding<[Route]>,
        themeMode: AppThemeMode = .dark,
        container: DIContainer? = nil
    ) {
        self._path = path
        let resolved = container ?? DIContainer.preview()
        self._container = State(initialValue: resolved)
        self._homeViewModel = State(initialValue: resolved.makeHomeViewModel())
        self._exploreViewModel = State(initialValue: resolved.makeExploreViewModel())
        self._detailsViewModel = State(initialValue: resolved.makeMovieDetailsViewModel())
        self._playerViewModel = State(initialValue: resolved.makePlayerViewModel())
        self._mySpaceViewModel = State(initialValue: resolved.makeMySpaceViewModel())
        let themeVM = resolved.makeAppThemeViewModel()
        themeVM.appSettings.themeMode = themeMode
        self._appThemeViewModel = State(initialValue: themeVM)
    }

    private var current: Route { path.last ?? .home }

    public var body: some View {
        ZStack(alignment: .bottom) {
            NavigationStack(path: $path) {
                destination(.home)
                    .navigationDestination(for: Route.self, destination: destination)
            }
            if current.isTopLevel {
                LiquidBottomDock(selected: current, onSelect: select)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 16)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.45), value: current.isTopLevel)
        .moviesAppTheme(appThemeViewModel.appSettings.themeMode)
        .onOpenURL(perform: handleURL)
        .task { await appThemeViewModel.load() }
        .sheet(isPresented: $showLanguageTheme) {
            LanguageThemeDialog(
                currentTheme: appThemeViewModel.appSettings.themeMode,
                currentLanguage: appThemeViewModel.appSettings.language,
                onSelectTheme: { appThemeViewModel.setThemeMode($0) },
                onSelectLanguage: { appThemeViewModel.setLanguage($0) },
                onDismiss: { showLanguageTheme = false }
            )
        }
        .sheet(isPresented: $showWidgets) {
            WidgetsPreviewModal(
                onMovieClick: { select(.details(id: $0)); showWidgets = false },
                onClose: { showWidgets = false }
            )
        }
    }

    private func select(_ route: Route) {
        guard route != current else { return }

        if route.isTopLevel {
            path = route == .home ? [] : [route]
        } else {
            path.append(route)
        }
    }

    private func handleURL(_ url: URL) {
        guard let route = parseDeepLink(url.absoluteString) else {
            NSLog("[MoviesApp] onOpenURL: unknown link, falling back to Home: %@", url.absoluteString)
            path = []
            return
        }
        if route.isTopLevel {
            path = route == .home ? [] : [route]
        } else {
            path.append(route)
        }
    }

    @ViewBuilder
    private func destination(_ route: Route) -> some View {
        switch route {
        case .home:
            HomeScreen(
                viewModel: homeViewModel,
                onMovieClick: { select(.details(id: $0)) },
                onPlayMovie: { select(.player(id: $0, episode: 1)) },
                onOpenLanguageTheme: { showLanguageTheme = true },
                onOpenWidgets: { showWidgets = true }
            )
        case .explore:
            ExploreScreen(
                viewModel: exploreViewModel,
                onMovieClick: { select(.details(id: $0)) }
            )
        case .spatialLounge:
            SpatialLoungeScreen(viewModel: homeViewModel) { _ in }
        case .mySpace:
            MySpaceScreen(
                viewModel: mySpaceViewModel,
                onMovieClick: { select(.details(id: $0)) },
                onPlayMovie: { select(.player(id: $0, episode: 1)) },
                onOpenLanguageTheme: { showLanguageTheme = true },
                onOpenWidgets: { showWidgets = true }
            )
        case .details(let id):
            MovieDetailsScreen(
                movieId: id,
                viewModel: detailsViewModel,
                onBack: { if !path.isEmpty { path.removeLast() } },
                onPlayEpisode: { select(.player(id: $0, episode: $1)) }
            )
        case .player(let id, let episode):
            PlayerScreen(
                movieId: id,
                episodeNumber: episode,
                viewModel: playerViewModel,
                onBack: { if !path.isEmpty { path.removeLast() } }
            )
        }
    }
}

#Preview {
    ContentView(path: .constant([]))
}
