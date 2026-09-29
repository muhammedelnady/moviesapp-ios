/**
 * File: ExploreScreen.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct ExploreScreen: View {
    @Bindable public var viewModel: ExploreViewModel
    public var onMovieClick: (String) -> Void

    public init(viewModel: ExploreViewModel, onMovieClick: @escaping (String) -> Void) {
        self.viewModel = viewModel
        self.onMovieClick = onMovieClick
    }

    private let grid = [GridItem(.adaptive(minimum: 110), spacing: 12)]

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Search")
                        .font(.system(size: SpatialTypography.headlineLargeSize, weight: .bold))
                    Text("Spatial universes, tracks and genres")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 16)

                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    TextField("Search titles, genres…", text: queryBinding)
                        #if os(iOS)
                        .textInputAutocapitalization(.never)
                        #endif
                    if !viewModel.searchQuery.isEmpty {
                        Button { viewModel.onQueryChange("") } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.secondary)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(12)
                .background(Color.gray.opacity(0.18), in: RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.12), lineWidth: 1)
                )
                .padding(.horizontal, 16)
                .accessibilityIdentifier("search_input_field")

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(ExploreViewModel.filters, id: \.self) { filter in
                            let isSelected = filter.caseInsensitiveCompare(viewModel.selectedFilter) == .orderedSame
                            Button { viewModel.onFilterSelect(filter) } label: {
                                Text(filter)
                                    .font(.caption)
                                    .fontWeight(isSelected ? .bold : .medium)
                                    .foregroundStyle(isSelected ? .white : .primary)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(isSelected ? brandAccent : Color.gray.opacity(0.2), in: Capsule())
                                    .overlay(
                                        Capsule()
                                            .strokeBorder(isSelected ? brandAccent : Color.white.opacity(0.12), lineWidth: 1)
                                    )
                            }
                            .buttonStyle(.plain)
                            .accessibilityIdentifier("filter_pill_\(filter)")
                        }
                    }
                    .padding(.horizontal, 16)
                }

                if viewModel.searchQuery.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Trending Searches", systemImage: "chart.line.uptrend.xyaxis")
                            .font(.headline)
                            .foregroundStyle(brandAccent)
                        ForEach(viewModel.searchTrends, id: \.rank) { trend in
                            Button { viewModel.onTrendClick(trend.query) } label: {
                                HStack {
                                    Text("\(trend.rank)")
                                        .fontWeight(.black)
                                        .foregroundStyle(.secondary)
                                        .frame(width: 24)
                                    Text(trend.query)
                                    Spacer()
                                    if trend.isHot {
                                        Text("HOT")
                                            .font(.system(size: 9, weight: .heavy))
                                            .foregroundStyle(brandAccent)
                                    }
                                }
                                .padding(.vertical, 6)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 16)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Browse Genres")
                            .font(.headline)
                        LazyVGrid(columns: grid, spacing: 12) {
                            ForEach(viewModel.genreCategories) { genre in
                                ZStack(alignment: .bottomLeading) {
                                    RemotePosterImage(url: genre.imageUrl)
                                        .frame(height: genre.isWide ? 110 : 140)
                                        .clipped()
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                    LinearGradient(colors: [.clear, .black.opacity(0.85)], startPoint: .top, endPoint: .bottom)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(genre.name)
                                            .fontWeight(.bold)
                                            .foregroundStyle(.white)
                                        Text(genre.titlesCount)
                                            .font(.caption)
                                            .foregroundStyle(.white.opacity(0.7))
                                    }
                                    .padding(10)
                                }
                                .accessibilityIdentifier("genre_bento_\(genre.id)")
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                } else {
                    LazyVGrid(columns: grid, spacing: 12) {
                        ForEach(viewModel.searchResults) { movie in
                            StandardMovieCard(
                                movie: movie,
                                onClick: { onMovieClick(movie.id) },
                                onToggleWatchlist: {}
                            )
                        }
                    }
                    .padding(.horizontal, 16)
                }
            }
            .padding(.top, 16)
            .padding(.bottom, 100)
        }
        .accessibilityIdentifier("explore_screen")
        .task { await viewModel.load() }
    }

    private var queryBinding: Binding<String> {
        Binding(
            get: { viewModel.searchQuery },
            set: { viewModel.onQueryChange($0) }
        )
    }
}

#Preview {
    ExploreScreen(viewModel: ExploreViewModel.preview(), onMovieClick: { _ in })
        .moviesAppTheme(.dark)
}
