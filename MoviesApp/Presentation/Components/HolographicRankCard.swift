/**
 * File: HolographicRankCard.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct HolographicRankCard: View {
    public var movie: Movie
    public var rank: Int
    public var onClick: () -> Void

    public init(movie: Movie, rank: Int, onClick: @escaping () -> Void) {
        self.movie = movie
        self.rank = rank
        self.onClick = onClick
    }

    public var body: some View {
        ZStack(alignment: .bottomLeading) {
            Text("\(rank)")
                .font(.system(size: 110, weight: .black))
                .foregroundStyle(Color.primary.opacity(0.22))
                .offset(x: -10, y: 14)
            VStack(alignment: .leading, spacing: 6) {
                ZStack(alignment: .topTrailing) {
                    RemotePosterImage(url: movie.posterUrl)
                        .aspectRatio(2 / 3, contentMode: .fill)
                        .clipped()
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .strokeBorder(
                                    LinearGradient(
                                        colors: [brandAccentGlow.opacity(0.6), Color.white.opacity(0.12)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    ),
                                    lineWidth: 1
                                )
                        )
                    Text("TOP \(rank)")
                        .font(.system(size: 8, weight: .heavy))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(brandAccent, in: RoundedRectangle(cornerRadius: 4))
                        .padding(6)
                }
                .overlay(alignment: .bottomLeading) {
                    LinearGradient(colors: [.clear, .black.opacity(0.85)], startPoint: .top, endPoint: .bottom)
                        .frame(height: 38)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    Text("\(movie.matchPercentage)% MATCH")
                        .font(.system(size: 9, weight: .heavy))
                        .foregroundStyle(Color(red: 0.27, green: 0.83, blue: 0.41))
                        .padding(.leading, 6)
                        .padding(.bottom, 6)
                }
                Text(movie.title)
                    .font(.system(size: SpatialTypography.titleSmallSize, weight: .medium))
                    .lineLimit(1)
                Text(movie.subtitle.isEmpty ? "Trending Worldwide" : movie.subtitle)
                    .font(.system(size: SpatialTypography.bodySmallSize))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .padding(.leading, 48)
        }
        .frame(width: 180)
        .contentShape(Rectangle())
        .onTapGesture(perform: onClick)
        .accessibilityIdentifier("rank_card_\(rank)")
    }
}
