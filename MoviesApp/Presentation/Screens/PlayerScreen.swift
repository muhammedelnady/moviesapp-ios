/**
 * File: PlayerScreen.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import AVKit
import SwiftUI

public struct PlayerScreen: View {
    public var movieId: String
    public var episodeNumber: Int
    @Bindable public var viewModel: PlayerViewModel
    public var onBack: () -> Void

    public init(
        movieId: String,
        episodeNumber: Int,
        viewModel: PlayerViewModel,
        onBack: @escaping () -> Void
    ) {
        self.movieId = movieId
        self.episodeNumber = episodeNumber
        self.viewModel = viewModel
        self.onBack = onBack
    }

    @State private var areControlsVisible = true

    public var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            if let player = viewModel.player {
                VideoPlayer(player: player)
                    .ignoresSafeArea()
            } else if let movie = viewModel.movie {
                RemotePosterImage(url: movie.backdropUrl.isEmpty ? movie.posterUrl : movie.posterUrl)
                    .ignoresSafeArea()
            }
            LinearGradient(colors: [.black.opacity(0.85), .clear, .black.opacity(0.92)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
                .allowsHitTesting(false)

            VStack {
                HStack {
                    Spacer()
                    Text("360° ATMOS")
                        .font(.system(size: 10, weight: .heavy))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(spatialPurple.opacity(0.85), in: Capsule())
                        .padding(.trailing, 16)
                        .padding(.top, 60)
                }
                Spacer()
            }
            .allowsHitTesting(false)

            if viewModel.isCasting {
                castOverlay
            }

            if areControlsVisible || viewModel.isLocked {
                controlsOverlay
            }
        }
        .accessibilityIdentifier("player_screen")
        .task {
            viewModel.setMovieAndEpisode(movieId: movieId, episode: episodeNumber)
            await viewModel.load()
            viewModel.setupPlayer()
        }
        .onDisappear {
            viewModel.pauseEngine()
            Task { await viewModel.persistProgress() }
        }
        .onTapGesture { areControlsVisible.toggle() }
    }

    private var castOverlay: some View {
        VStack(spacing: 14) {
            Image(systemName: "tv.fill")
                .font(.system(size: 40))
                .foregroundStyle(spatialCyan)
                .frame(width: 80, height: 80)
                .background(spatialCyan.opacity(0.15), in: Circle())
                .overlay(Circle().stroke(spatialCyan, lineWidth: 1.5))
            Text("STREAMING VIA GOOGLE CAST")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(spatialCyan)
            Text(viewModel.castDeviceName ?? "Google Cast Receiver")
                .font(.system(size: 20, weight: .heavy))
                .foregroundStyle(.white)
            EqualizerWaveBar(isAnimating: viewModel.isPlaying, barColor: spatialCyan)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black.opacity(0.88))
        .accessibilityIdentifier("cast_active_overlay")
    }

    private var controlsOverlay: some View {
        VStack {
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.white)
                        .frame(width: 42, height: 42)
                        .background(.black.opacity(0.6), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("btn_player_back")
                Spacer()
                Text(viewModel.movie?.title ?? "")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .lineLimit(1)
                Spacer()
                Button { viewModel.toggleCast() } label: {
                    Image(systemName: viewModel.isCasting ? "tv.fill" : "tv")
                        .foregroundStyle(viewModel.isCasting ? spatialCyan : .white)
                        .frame(width: 42, height: 42)
                        .background(.black.opacity(0.6), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("btn_player_cast")
            }
            .padding(.horizontal, 16)
            .padding(.top, 60)

            Spacer()

            if viewModel.showXRay, let movie = viewModel.movie {
                xrayPanel(movie: movie)
            }

            VStack(spacing: 10) {
                Text(viewModel.formatRemainingTime())
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
                Slider(
                    value: Binding(
                        get: { viewModel.progressFraction },
                        set: { viewModel.seekToFraction($0) }
                    ),
                    in: 0...1
                )
                .tint(brandAccent)
                .accessibilityIdentifier("player_scrubber")
                HStack {
                    Text(viewModel.formatTime(viewModel.currentSeconds))
                    Spacer()
                    Text(viewModel.formatTime(viewModel.totalSeconds))
                }
                .font(.caption)
                .foregroundStyle(.white.opacity(0.7))
                HStack(spacing: 24) {
                    Button { viewModel.seekRelative(secondsDelta: -10) } label: {
                        Image(systemName: "gobackward.10")
                            .font(.title2)
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("btn_player_replay10")
                    Button { viewModel.togglePlayPause() } label: {
                        Image(systemName: viewModel.isPlaying ? "pause.fill" : "play.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                            .frame(width: 64, height: 64)
                            .background(brandAccent, in: Circle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("btn_player_toggle")
                    Button { viewModel.seekRelative(secondsDelta: 10) } label: {
                        Image(systemName: "goforward.10")
                            .font(.title2)
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("btn_player_forward10")
                }
                HStack(spacing: 16) {
                    Button { viewModel.cyclePlaybackSpeed() } label: {
                        Text(String(format: "%.2gx", viewModel.playbackSpeed))
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(.white.opacity(0.2), in: Capsule())
                    }
                    .buttonStyle(.plain)
                    Button { viewModel.toggleHeadTracking() } label: {
                        Image(systemName: "headphones")
                            .foregroundStyle(viewModel.isHeadTrackingOn ? spatialCyan : .white.opacity(0.5))
                    }
                    .buttonStyle(.plain)
                    Button { viewModel.toggleXRay() } label: {
                        Image(systemName: viewModel.showXRay ? "eye.fill" : "eye.slash")
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                    Button { viewModel.playNextEpisode() } label: {
                        Image(systemName: "forward.fill")
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("btn_player_next_ep")
                    Button { viewModel.toggleLock() } label: {
                        Image(systemName: viewModel.isLocked ? "lock.fill" : "lock.open")
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("btn_player_lock")
                }
                .padding(.top, 4)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
    }

    private func xrayPanel(movie: Movie) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("X-RAY • E\(viewModel.episodeNumber)")
                .font(.system(size: 10, weight: .heavy))
                .foregroundStyle(spatialCyan)
            Text(movie.title)
                .font(.headline)
                .foregroundStyle(.white)
            if let first = movie.cast.first {
                Text("With \(first.name) as \(first.characterName)")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
            }
            EqualizerWaveBar(isAnimating: viewModel.isPlaying, maxHeight: 12, barColor: spatialCyan)
        }
        .padding(12)
        .background(.black.opacity(0.65), in: RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal, 16)
    }
}

#Preview {
    PlayerScreen(
        movieId: "solaris_echo",
        episodeNumber: 1,
        viewModel: PlayerViewModel.preview(),
        onBack: {}
    )
}
