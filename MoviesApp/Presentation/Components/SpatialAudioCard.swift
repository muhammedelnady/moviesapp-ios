/**
 * File: SpatialAudioCard.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct SpatialAudioCard: View {
    public var track: SpatialAudioTrack
    public var onClick: () -> Void

    public init(track: SpatialAudioTrack, onClick: @escaping () -> Void) {
        self.track = track
        self.onClick = onClick
    }

    public var body: some View {
        ZStack(alignment: .bottomLeading) {
            RemotePosterImage(url: track.coverUrl)
                .frame(width: 260, height: 140)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 16))
            LinearGradient(colors: [.black.opacity(0.45), .black.opacity(0.88)], startPoint: .top, endPoint: .bottom)
                .clipShape(RoundedRectangle(cornerRadius: 16))
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(track.formatBadge)
                        .font(.system(size: 9, weight: .heavy))
                        .foregroundStyle(spatialCyan)
                    Text(track.title)
                        .font(.system(size: SpatialTypography.titleMediumSize, weight: .bold))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                    Text(track.subtitle)
                        .font(.system(size: SpatialTypography.bodySmallSize))
                        .foregroundStyle(.white.opacity(0.7))
                        .lineLimit(1)
                    Text("\(track.durationText) • \(track.channels)")
                        .font(.system(size: 10))
                        .foregroundStyle(.white.opacity(0.55))
                }
                Spacer()
                Image(systemName: "play.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(brandAccent, in: Circle())
            }
            .padding(12)
        }
        .frame(width: 260, height: 140)
        .background(
            LinearGradient(colors: [Color.gray.opacity(0.3), spatialPurple.opacity(0.15)], startPoint: .leading, endPoint: .trailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(Color.white.opacity(0.14), lineWidth: 1)
        )
        .contentShape(Rectangle())
        .onTapGesture(perform: onClick)
        .accessibilityIdentifier("spatial_track_\(track.id)")
    }
}
