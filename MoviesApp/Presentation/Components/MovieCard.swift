/**
 * File: MovieCard.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

#if canImport(Kingfisher)
import Kingfisher
#endif

#if os(iOS)
/**
 * Resolves a plain resource name against the bundled Resources/ImageAssets
 * folder. JPEG files need the explicit extension for UIImage(named:) lookups,
 * so both extensions are probed.
 */
public enum AppImageResolver {
    public static func uiImage(named name: String) -> UIImage? {
        guard !name.contains("://") else { return nil }
        return UIImage(named: "\(name).jpg")
            ?? UIImage(named: "\(name).png")
            ?? UIImage(named: name)
    }
}
#endif

/**
 * Renders a local bundled image (Resources/ImageAssets) when the value is a
 * plain resource name, and falls back to remote loading (Kingfisher when
 * available, otherwise AsyncImage) when the value is an absolute URL.
 */
public struct RemotePosterImage: View {
    public var url: String

    public init(url: String) {
        self.url = url
    }

    public var body: some View {
#if os(iOS)
        if let uiImage = AppImageResolver.uiImage(named: url) {
            Image(uiImage: uiImage)
                .resizable()
        } else {
            remoteImage
        }
#else
        remoteImage
#endif
    }

    @ViewBuilder
    private var remoteImage: some View {
#if canImport(Kingfisher)
        KFImage(URL(string: url))
            .resizable()
            .placeholder { Color.gray.opacity(0.2) }
            .fade(duration: 0.25)
            .cancelOnDisappear(true)
#else
        AsyncImage(url: URL(string: url)) { phase in
            if let image = phase.image {
                image.resizable()
            } else {
                Color.gray.opacity(0.2)
            }
        }
#endif
    }
}

public struct ContinueWatchingCard: View {
    public var movie: Movie
    public var progressFraction: Double
    public var onClick: () -> Void

    public init(movie: Movie, progressFraction: Double = 0.65, onClick: @escaping () -> Void) {
        self.movie = movie
        self.progressFraction = progressFraction
        self.onClick = onClick
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack {
                RemotePosterImage(url: movie.posterUrl)
                    .aspectRatio(16 / 9, contentMode: .fill)
                    .frame(width: 200)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .strokeBorder(Color.white.opacity(0.12), lineWidth: 1)
                    )
                Circle()
                    .fill(.black.opacity(0.6))
                    .frame(width: 40, height: 40)
                    .overlay(Circle().stroke(Color.white.opacity(0.25), lineWidth: 1))
                    .overlay(
                        Image(systemName: "play.fill")
                            .foregroundStyle(.white)
                            .font(.system(size: 16))
                    )
                VStack {
                    Spacer()
                    ProgressView(value: progressFraction)
                        .tint(brandAccent)
                        .background(Color.white.opacity(0.2))
                        .frame(height: 3)
                        .clipShape(Capsule())
                }
                .padding(.bottom, 0)
            }
            .frame(width: 200)
            Text(movie.title)
                .font(.system(size: SpatialTypography.titleMediumSize, weight: .medium))
                .lineLimit(1)
        }
        .frame(width: 200)
        .contentShape(Rectangle())
        .onTapGesture(perform: onClick)
        .accessibilityIdentifier("continue_card_\(movie.id)")
    }
}

public struct StandardMovieCard: View {
    public var movie: Movie
    public var onClick: () -> Void
    public var onToggleWatchlist: () -> Void

    public init(movie: Movie, onClick: @escaping () -> Void, onToggleWatchlist: @escaping () -> Void) {
        self.movie = movie
        self.onClick = onClick
        self.onToggleWatchlist = onToggleWatchlist
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ZStack(alignment: .topTrailing) {
                RemotePosterImage(url: movie.posterUrl)
                    .aspectRatio(2 / 3, contentMode: .fill)
                    .frame(width: 120)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder(Color.white.opacity(0.12), lineWidth: 1)
                    )
                Button(action: onToggleWatchlist) {
                    Image(systemName: movie.isInWatchlist ? "bookmark.fill" : "bookmark")
                        .font(.system(size: 14))
                        .foregroundStyle(movie.isInWatchlist ? brandAccent : .white)
                        .padding(8)
                        .background(.black.opacity(0.6), in: Circle())
                }
                .buttonStyle(.plain)
                .padding(6)
                .accessibilityIdentifier("watchlist_toggle_\(movie.id)")
            }
            Text(movie.title)
                .font(.system(size: SpatialTypography.titleSmallSize, weight: .medium))
                .lineLimit(1)
            Text("\(movie.matchPercentage)% Match")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(.green)
        }
        .frame(width: 120)
        .contentShape(Rectangle())
        .onTapGesture(perform: onClick)
        .accessibilityIdentifier("movie_card_\(movie.id)")
    }
}

#Preview {
    StandardMovieCard(
        movie: MovieStaticDataSource.allMovies[0],
        onClick: {},
        onToggleWatchlist: {}
    )
    .moviesAppTheme(.dark)
    .padding()
}
