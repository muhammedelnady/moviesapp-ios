/**
 * File: HomeScreen.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct HomeScreen: View {
    @Bindable public var viewModel: HomeViewModel
    public var onMovieClick: (String) -> Void
    public var onPlayMovie: (String) -> Void
    public var onOpenLanguageTheme: () -> Void
    public var onOpenWidgets: () -> Void

    public init(
        viewModel: HomeViewModel,
        onMovieClick: @escaping (String) -> Void,
        onPlayMovie: @escaping (String) -> Void,
        onOpenLanguageTheme: @escaping () -> Void,
        onOpenWidgets: @escaping () -> Void
    ) {
        self.viewModel = viewModel
        self.onMovieClick = onMovieClick
        self.onPlayMovie = onPlayMovie
        self.onOpenLanguageTheme = onOpenLanguageTheme
        self.onOpenWidgets = onOpenWidgets
    }

    public var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                topBar
                if let hero = viewModel.currentHero {
                    heroCarousel(hero: hero)
                }
                movieRow(title: "Continue Watching") {
                    ForEach(viewModel.continueWatching) { movie in
                        ContinueWatchingCard(
                            movie: movie,
                            progressFraction: 0.65,
                            onClick: { onMovieClick(movie.id) }
                        )
                    }
                }
                movieRow(title: "Trending Now") {
                    ForEach(Array(viewModel.trendingRanked.enumerated()), id: \.element.id) { index, movie in
                        HolographicRankCard(movie: movie, rank: index + 1) {
                            onMovieClick(movie.id)
                        }
                    }
                }
                movieRow(title: "Spatial Audio") {
                    ForEach(viewModel.spatialAudioTracks) { track in
                        SpatialAudioCard(track: track) {
                            onPlayMovie(viewModel.heroMovies.first?.id ?? "")
                        }
                    }
                }
                movieRow(title: "Recommended") {
                    ForEach(viewModel.recommendedMovies) { movie in
                        StandardMovieCard(
                            movie: movie,
                            onClick: { onMovieClick(movie.id) },
                            onToggleWatchlist: { viewModel.toggleWatchlist(movieId: movie.id) }
                        )
                    }
                }
            }
            .padding(.bottom, 100)
        }
        .accessibilityIdentifier("home_screen")
        .task { await viewModel.load() }
    }

    private var topBar: some View {
        HStack {
            HStack(spacing: 8) {
                Text("N")
                    .font(.system(size: 22, weight: .black))
                    .foregroundStyle(.white)
                    .frame(width: 34, height: 34)
                    .background(brandAccent, in: RoundedRectangle(cornerRadius: 8))
                VStack(alignment: .leading, spacing: 0) {
                    Text("MOVIES APP")
                        .font(.system(size: 12, weight: .black))
                    Text("SHOWCASE • SPATIAL")
                        .font(.system(size: 8, weight: .bold))
                        .foregroundStyle(brandAccentGlow)
                }
            }
            Spacer()
            Button(action: onOpenWidgets) {
                Image(systemName: "widget.small")
                    .frame(width: 38, height: 38)
                    .background(Color.gray.opacity(0.25), in: Circle())
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("btn_home_widgets")
            Button(action: onOpenLanguageTheme) {
                Image(systemName: "translate")
                    .frame(width: 38, height: 38)
                    .background(Color.gray.opacity(0.25), in: Circle())
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("btn_home_language_theme")
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }

    private func heroCarousel(hero: Movie) -> some View {
        ZStack(alignment: .bottom) {
            RemotePosterImage(url: hero.backdropUrl.isEmpty ? hero.posterUrl : hero.backdropUrl)
                .aspectRatio(0.82, contentMode: .fill)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 28))
            LinearGradient(colors: [.clear, .black.opacity(0.9)], startPoint: .top, endPoint: .bottom)
                .clipShape(RoundedRectangle(cornerRadius: 28))
            VStack(spacing: 10) {
                if !hero.heroBadge.isEmpty {
                    Text(hero.heroBadge)
                        .font(.system(size: 10, weight: .heavy))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(spatialPurple, in: Capsule())
                }
                Text(hero.title)
                    .font(.system(size: 30, weight: .black))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                Text(hero.audioSpec)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.75))
                HStack(spacing: 12) {
                    Button { onPlayMovie(hero.id) } label: {
                        Label("Play", systemImage: "play.fill")
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 10)
                            .background(brandAccent, in: Capsule())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("btn_hero_play")
                    Button { onMovieClick(hero.id) } label: {
                        Label("Details", systemImage: "info.circle")
                            .foregroundStyle(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(.white.opacity(0.2), in: Capsule())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("btn_hero_details")
                    Button { viewModel.toggleWatchlist(movieId: hero.id) } label: {
                        Image(systemName: hero.isInWatchlist ? "bookmark.fill" : "bookmark")
                            .foregroundStyle(.white)
                            .padding(10)
                            .background(.white.opacity(0.2), in: Circle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("btn_hero_watchlist")
                }
                HStack(spacing: 6) {
                    ForEach(viewModel.heroMovies.indices, id: \.self) { index in
                        Circle()
                            .fill(index == viewModel.heroIndex ? brandAccent : .white.opacity(0.4))
                            .frame(width: 6, height: 6)
                            .onTapGesture { viewModel.selectHero(index: index) }
                    }
                }
            }
            .padding(.bottom, 20)
            .padding(.horizontal, 16)
        }
        .padding(.horizontal, 0)
    }

    private func movieRow<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: SpatialTypography.headlineSmallSize, weight: .bold))
                .padding(.horizontal, 16)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    content()
                }
                .padding(.horizontal, 16)
            }
        }
        .padding(.top, 20)
    }
}

#Preview {
    HomeScreen(
        viewModel: HomeViewModel.preview(),
        onMovieClick: { _ in },
        onPlayMovie: { _ in },
        onOpenLanguageTheme: {},
        onOpenWidgets: {}
    )
    .moviesAppTheme(.dark)
}
