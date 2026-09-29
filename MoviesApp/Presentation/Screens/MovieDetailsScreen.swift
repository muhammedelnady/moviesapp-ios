/**
 * File: MovieDetailsScreen.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct MovieDetailsScreen: View {
    public var movieId: String
    @Bindable public var viewModel: MovieDetailsViewModel
    public var onBack: () -> Void
    public var onPlayEpisode: (String, Int) -> Void

    public init(
        movieId: String,
        viewModel: MovieDetailsViewModel,
        onBack: @escaping () -> Void,
        onPlayEpisode: @escaping (String, Int) -> Void
    ) {
        self.movieId = movieId
        self.viewModel = viewModel
        self.onBack = onBack
        self.onPlayEpisode = onPlayEpisode
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                if let movie = viewModel.movie {
                    banner(movie: movie)
                    VStack(alignment: .leading, spacing: 12) {
                        titleBlock(movie: movie)
                        actions(movie: movie)
                        tabs
                        tabContent(movie: movie)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity, minHeight: 300)
                }
            }
            .padding(.bottom, 90)
        }
        .ignoresSafeArea(edges: .top)
        .accessibilityIdentifier("movie_details_screen")
        .task { await viewModel.load() }
        .onChange(of: movieId) { _, newId in viewModel.loadMovie(movieId: newId) }
    }

    private func banner(movie: Movie) -> some View {
        ZStack(alignment: .topLeading) {
            RemotePosterImage(url: movie.backdropUrl.isEmpty ? movie.posterUrl : movie.backdropUrl)
                .aspectRatio(1.2, contentMode: .fill)
                .clipped()
            LinearGradient(
                colors: [.black.opacity(0.5), .clear, .black.opacity(0.7)],
                startPoint: .top,
                endPoint: .bottom
            )
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.white)
                        .frame(width: 42, height: 42)
                        .background(.black.opacity(0.6), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("btn_details_back")
                Spacer()
                if movie.isSpatialAudioEnabled {
                    Text("SPATIAL")
                        .font(.system(size: 9, weight: .heavy))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(spatialCyan.opacity(0.8), in: Capsule())
                }
                Button {} label: {
                    Image(systemName: "tv")
                        .foregroundStyle(.white)
                        .frame(width: 42, height: 42)
                        .background(.black.opacity(0.6), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("btn_details_cast")
            }
            .padding(.horizontal, 16)
            .padding(.top, 60)
        }
    }

    private func titleBlock(movie: Movie) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(movie.title)
                .font(.system(size: SpatialTypography.headlineLargeSize, weight: .black))
            Text("\(movie.matchPercentage)% Match • \(movie.releaseYear) • \(movie.ageRating) • \(movie.seasonsCount)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(movie.audioSpec)
                .font(.caption)
                .foregroundStyle(spatialCyan)
            Text(movie.synopsis)
                .font(.body)
                .foregroundStyle(.secondary)
            if !movie.cast.isEmpty {
                Text("Starring: " + movie.cast.prefix(3).map(\.name).joined(separator: ", "))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private func actions(movie: Movie) -> some View {
        HStack(spacing: 10) {
            Button { onPlayEpisode(movie.id, 1) } label: {
                Label("Play", systemImage: "play.fill")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(brandAccent, in: RoundedRectangle(cornerRadius: 12))
                    .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("btn_details_play_primary")
            Button { viewModel.toggleWatchlist() } label: {
                Image(systemName: movie.isInWatchlist ? "bookmark.fill" : "bookmark")
                    .foregroundStyle(movie.isInWatchlist ? brandAccent : .primary)
                    .frame(width: 46, height: 46)
                    .background(Color.gray.opacity(0.2), in: RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("btn_details_watchlist")
            Button { viewModel.downloadEpisode(episodeTitle: "S1 E1") } label: {
                Image(systemName: "arrow.down.to.line")
                    .frame(width: 46, height: 46)
                    .background(Color.gray.opacity(0.2), in: RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("btn_details_download")
        }
    }

    private var tabs: some View {
        HStack(spacing: 8) {
            ForEach(MovieDetailsViewModel.tabs, id: \.self) { tab in
                Button { viewModel.selectTab(tab) } label: {
                    Text(tab)
                        .font(.caption)
                        .fontWeight(viewModel.selectedTab == tab ? .bold : .medium)
                        .foregroundStyle(viewModel.selectedTab == tab ? .white : .primary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(viewModel.selectedTab == tab ? brandAccent : Color.gray.opacity(0.2), in: Capsule())
                }
                .buttonStyle(.plain)
            }
        }
    }

    @ViewBuilder
    private func tabContent(movie: Movie) -> some View {
        if viewModel.selectedTab == "Episodes" {
            Text(viewModel.selectedSeason)
                .font(.subheadline)
                .fontWeight(.semibold)
            ForEach(movie.episodes, id: \.episodeNumber) { episode in
                HStack(alignment: .top, spacing: 12) {
                    RemotePosterImage(url: episode.thumbnailUrl)
                        .frame(width: 130, height: 74)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("E\(episode.episodeNumber) • \(episode.title)")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .lineLimit(1)
                            Spacer()
                            Button { viewModel.downloadEpisode(episodeTitle: episode.title) } label: {
                                Image(systemName: episode.isDownloaded ? "checkmark.circle.fill" : "arrow.down.circle")
                                    .foregroundStyle(.secondary)
                            }
                            .buttonStyle(.plain)
                        }
                        Text(episode.durationText + " • " + episode.audioSpecText)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(episode.synopsis)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                        if episode.progressFraction > 0 {
                            ProgressView(value: Double(episode.progressFraction))
                                .tint(brandAccent)
                        }
                    }
                }
                .contentShape(Rectangle())
                .onTapGesture { onPlayEpisode(movie.id, episode.episodeNumber) }
                .padding(.vertical, 6)
            }
        } else if viewModel.selectedTab == "More Like This" {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 110), spacing: 12)], spacing: 12) {
                ForEach(viewModel.recommendations) { rec in
                    StandardMovieCard(
                        movie: rec,
                        onClick: { viewModel.loadMovie(movieId: rec.id) },
                        onToggleWatchlist: {}
                    )
                }
            }
        } else {
            VStack(alignment: .leading, spacing: 8) {
                Text("Trailers & Extras")
                    .font(.headline)
                Text("Behind-the-scenes spatial mixes and teaser trailers land here.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 8)
        }
    }
}

#Preview {
    MovieDetailsScreen(
        movieId: "solaris_echo",
        viewModel: MovieDetailsViewModel.preview(),
        onBack: {},
        onPlayEpisode: { _, _ in }
    )
    .moviesAppTheme(.dark)
}
