/**
 * File: MySpaceScreen.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct MySpaceScreen: View {
    @Bindable public var viewModel: MySpaceViewModel
    public var onMovieClick: (String) -> Void
    public var onPlayMovie: (String) -> Void
    public var onOpenLanguageTheme: () -> Void
    public var onOpenWidgets: () -> Void

    public init(
        viewModel: MySpaceViewModel,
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
            VStack(alignment: .leading, spacing: 20) {
                profileHeader
                statsRow
                shortcutsRow
                savedSection
                downloadsSection
                mirrorToggle
            }
            .padding(.top, 20)
            .padding(.bottom, 100)
        }
        .accessibilityIdentifier("myspace_screen")
        .task { await viewModel.load() }
    }

    private var profileHeader: some View {
        HStack(spacing: 14) {
            RemotePosterImage(url: viewModel.userProfile.avatarUrl)
                .frame(width: 64, height: 64)
                .clipShape(Circle())
                .overlay(Circle().stroke(brandAccent, lineWidth: 2))
            VStack(alignment: .leading, spacing: 2) {
                Text(viewModel.userProfile.name)
                    .font(.title2)
                    .fontWeight(.bold)
                Text(viewModel.userProfile.tier)
                    .font(.caption)
                    .foregroundStyle(brandAccentGlow)
                Text(viewModel.userProfile.connectedDevice)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Button(action: onOpenLanguageTheme) {
                Image(systemName: "gearshape")
                    .frame(width: 42, height: 42)
                    .background(Color.gray.opacity(0.2), in: Circle())
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("btn_myspace_settings")
        }
        .padding(.horizontal, 16)
    }

    private var statsRow: some View {
        HStack(spacing: 12) {
            statCell(value: viewModel.userProfile.streamHours, label: "Streamed")
            statCell(value: viewModel.userProfile.sciFiAffinity, label: "Sci-Fi Affinity")
            statCell(value: viewModel.userProfile.losslessAudioQuality, label: "Lossless")
        }
        .padding(.horizontal, 16)
    }

    private func statCell(value: String, label: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.headline)
                .fontWeight(.black)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
    }

    private var shortcutsRow: some View {
        HStack(spacing: 10) {
            Button(action: onOpenWidgets) {
                Label("Widgets", systemImage: "widget.small")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(brandAccent, in: RoundedRectangle(cornerRadius: 12))
                    .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
            Button(action: onOpenLanguageTheme) {
                Label("Language", systemImage: "translate")
                    .font(.subheadline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(Color.gray.opacity(0.2), in: RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
    }

    private var savedSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Saved Universes")
                .font(.headline)
                .padding(.horizontal, 16)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(["All Formats", "8K Spatial", "4K HDR", "Dolby Atmos"], id: \.self) { filter in
                        Button { viewModel.selectSavedFilter(filter) } label: {
                            Text(filter)
                                .font(.caption)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(
                                    viewModel.selectedSavedFilter == filter ? brandAccent : Color.gray.opacity(0.2),
                                    in: Capsule()
                                )
                                .foregroundStyle(viewModel.selectedSavedFilter == filter ? .white : .primary)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(viewModel.filteredSavedUniverses) { movie in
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
    }

    private var downloadsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Downloads")
                    .font(.headline)
                Spacer()
                Text(String(format: "%.1f / %.0f GB", viewModel.usedStorageGB, viewModel.totalStorageGB))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 16)
            ProgressView(value: viewModel.storageFraction)
                .tint(spatialCyan)
                .padding(.horizontal, 16)
            ForEach(viewModel.downloads) { item in
                HStack(spacing: 12) {
                    RemotePosterImage(url: item.posterUrl)
                        .frame(width: 64, height: 64)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.title)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .lineLimit(1)
                        Text(item.subtitle)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                        Text("\(item.formatBadge) • \(item.fileSizeText)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button { onPlayMovie(item.movieId) } label: {
                        Image(systemName: "play.fill")
                            .foregroundStyle(.white)
                            .frame(width: 36, height: 36)
                            .background(brandAccent, in: Circle())
                    }
                    .buttonStyle(.plain)
                    Button { viewModel.deleteDownload(id: item.id) } label: {
                        Image(systemName: "trash")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 4)
            }
        }
    }

    private var mirrorToggle: some View {
        Toggle(isOn: Binding(
            get: { viewModel.isVisionProMirrored },
            set: { _ in viewModel.toggleVisionProMirror() }
        )) {
            Label("Mirror to Vision Pro", systemImage: "visionpro")
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    MySpaceScreen(
        viewModel: MySpaceViewModel.preview(),
        onMovieClick: { _ in },
        onPlayMovie: { _ in },
        onOpenLanguageTheme: {},
        onOpenWidgets: {}
    )
    .moviesAppTheme(.dark)
}
