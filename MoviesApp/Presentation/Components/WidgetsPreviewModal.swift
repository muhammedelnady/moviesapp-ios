/**
 * File: WidgetsPreviewModal.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct WidgetsPreviewModal: View {
    public var onMovieClick: (String) -> Void
    public var onClose: () -> Void

    public init(onMovieClick: @escaping (String) -> Void, onClose: @escaping () -> Void) {
        self.onMovieClick = onMovieClick
        self.onClose = onClose
    }

    @State private var isSmallPlaying = true
    @State private var isMediumPlaying = false

    private var solaris: Movie {
        MovieStaticDataSource.movie(id: "solaris_echo") ?? MovieStaticDataSource.allMovies[0]
    }

    private var continueItems: [Movie] {
        Array(MovieStaticDataSource.allMovies.prefix(3))
    }

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Widgets Showcase")
                        .font(.system(size: SpatialTypography.headlineLargeSize, weight: .black))
                    Text("Glanceable playback, everywhere.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    previewSection(title: "Small — Now Playing", identifier: "widget_preview_small") {
                        HStack(spacing: 12) {
                            RemotePosterImage(url: solaris.posterUrl)
                                .frame(width: 56, height: 56)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            VStack(alignment: .leading, spacing: 2) {
                                Text(solaris.title)
                                    .font(.headline)
                                    .lineLimit(1)
                                Text("S1 E1 • 38:14")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                EqualizerWaveBar(isAnimating: isSmallPlaying, maxHeight: 12)
                            }
                            Spacer()
                            Button { isSmallPlaying.toggle() } label: {
                                Image(systemName: isSmallPlaying ? "pause.fill" : "play.fill")
                                    .foregroundStyle(.white)
                                    .frame(width: 40, height: 40)
                                    .background(brandAccent, in: Circle())
                            }
                            .buttonStyle(.plain)
                        }
                        .padding()
                    }

                    previewSection(title: "Medium — Continue Watching", identifier: "widget_preview_medium") {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text("Continue Watching")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                Spacer()
                                Button { isMediumPlaying.toggle() } label: {
                                    Image(systemName: isMediumPlaying ? "pause.fill" : "play.fill")
                                        .font(.caption)
                                }
                                .buttonStyle(.plain)
                            }
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    ForEach(continueItems) { item in
                                        VStack(alignment: .leading, spacing: 4) {
                                            RemotePosterImage(url: item.posterUrl)
                                                .frame(width: 110, height: 62)
                                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                            Text(item.title)
                                                .font(.caption)
                                                .lineLimit(1)
                                        }
                                        .contentShape(Rectangle())
                                        .onTapGesture { onMovieClick(item.id) }
                                    }
                                }
                            }
                        }
                        .padding()
                    }

                    previewSection(title: "Large — Spatial Hero", identifier: "widget_preview_large") {
                        ZStack(alignment: .bottomLeading) {
                            RemotePosterImage(url: solaris.backdropUrl.isEmpty ? solaris.posterUrl : solaris.backdropUrl)
                                .frame(height: 190)
                                .clipped()
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                            LinearGradient(colors: [.clear, .black.opacity(0.85)], startPoint: .top, endPoint: .bottom)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                            VStack(alignment: .leading, spacing: 4) {
                                Text("SPATIAL HERO")
                                    .font(.system(size: 10, weight: .heavy))
                                    .foregroundStyle(spatialCyan)
                                Text(solaris.title)
                                    .font(.title3)
                                    .fontWeight(.black)
                                    .foregroundStyle(.white)
                                Button { onMovieClick(solaris.id) } label: {
                                    Label("Play S1 E1", systemImage: "play.fill")
                                        .font(.subheadline)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 8)
                                        .background(brandAccent, in: Capsule())
                                }
                                .buttonStyle(.plain)
                            }
                            .padding()
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Widgets")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(action: onClose) {
                        Image(systemName: "xmark")
                    }
                    .accessibilityIdentifier("btn_close_widgets")
                }
            }
        }
        .accessibilityIdentifier("widgets_showcase_modal")
    }

    private func previewSection<Content: View>(
        title: String,
        identifier: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
            content()
                .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.12), lineWidth: 1)
                )
        }
        .accessibilityIdentifier(identifier)
    }
}

#Preview {
    WidgetsPreviewModal(onMovieClick: { _ in }, onClose: {})
}
