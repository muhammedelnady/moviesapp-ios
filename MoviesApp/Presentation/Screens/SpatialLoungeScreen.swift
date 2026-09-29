/**
 * File: SpatialLoungeScreen.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct SpatialLoungeScreen: View {
    @Bindable public var viewModel: HomeViewModel
    public var onPlayTrack: (String) -> Void

    public init(viewModel: HomeViewModel, onPlayTrack: @escaping (String) -> Void) {
        self.viewModel = viewModel
        self.onPlayTrack = onPlayTrack
    }

    @State private var activeTrackId: String? = "sp_1"
    @State private var isAuditionPlaying = true

    private var activeTrack: SpatialAudioTrack? {
        viewModel.spatialAudioTracks.first { $0.id == activeTrackId }
            ?? viewModel.spatialAudioTracks.first
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Spatial Lounge")
                            .font(.system(size: SpatialTypography.headlineLargeSize, weight: .black))
                        Text("128-channel audition room")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    HStack(spacing: 4) {
                        Circle().fill(.green).frame(width: 8, height: 8)
                        Text("LIVE")
                            .font(.system(size: 10, weight: .heavy))
                            .foregroundStyle(spatialCyan)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(spatialCyan.opacity(0.15), in: Capsule())
                    .overlay(Capsule().stroke(spatialCyan, lineWidth: 0.5))
                }
                .padding(.horizontal, 16)

                if let track = activeTrack {
                    auditionCard(track: track)
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Audition Queue")
                        .font(.headline)
                        .padding(.horizontal, 16)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(viewModel.spatialAudioTracks) { track in
                                SpatialAudioCard(track: track) {
                                    activeTrackId = track.id
                                    isAuditionPlaying = true
                                    onPlayTrack(track.id)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
            }
            .padding(.top, 16)
            .padding(.bottom, 100)
        }
        .accessibilityIdentifier("spatial_lounge_screen")
        .task { await viewModel.load() }
    }

    private func auditionCard(track: SpatialAudioTrack) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                RemotePosterImage(url: track.coverUrl)
                    .frame(width: 72, height: 72)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 4) {
                    Text(track.title)
                        .font(.headline)
                    Text(track.subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text("\(track.channels) • \(track.formatBadge)")
                        .font(.caption)
                        .foregroundStyle(spatialCyan)
                }
                Spacer()
                Button { isAuditionPlaying.toggle() } label: {
                    Image(systemName: isAuditionPlaying ? "pause.fill" : "play.fill")
                        .foregroundStyle(.white)
                        .frame(width: 48, height: 48)
                        .background(brandAccent, in: Circle())
                }
                .buttonStyle(.plain)
            }
            EqualizerWaveBar(isAnimating: isAuditionPlaying, barCount: 24, barColor: spatialCyan)
                .frame(height: 24)
            Text(track.description)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("Best on \(track.deviceCompatibility)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(
                    LinearGradient(colors: [spatialCyan.opacity(0.5), spatialPurple.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing),
                    lineWidth: 1
                )
        )
        .padding(.horizontal, 16)
    }
}

#Preview {
    SpatialLoungeScreen(viewModel: HomeViewModel.preview(), onPlayTrack: { _ in })
        .moviesAppTheme(.dark)
}
