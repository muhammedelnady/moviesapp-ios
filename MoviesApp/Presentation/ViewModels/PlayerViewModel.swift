/**
 * File: PlayerViewModel.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import AVFoundation
import Foundation

@Observable @MainActor
public final class PlayerViewModel {

    // Public Google sample clip ("Big Buck Bunny", Blender Foundation, CC-BY 3.0).
    // Attribution: www.bigbuckbunny.org. Used as a stand-in for a licensed stream.
    public static let defaultVideoURL = URL(
        string: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
    )!

    /// Non-optional form for call sites that need a value, trapping on the
    /// compile-time-constant URL above rather than an implicitly unwrapped one.
    public static var defaultVideoURLValue: URL { defaultVideoURL }

    public static let speeds: [Float] = [1.0, 1.25, 1.5, 2.0]

    public var movieId = "solaris_echo"
    public var episodeNumber = 1
    public var movie: Movie?
    public var isPlaying = true
    public var currentSeconds: Int64 = 2294
    public var totalSeconds: Int64 = 3260
    public var playbackSpeed: Float = 1.0
    public var isHeadTrackingOn = true
    public var isLocked = false
    public var showXRay = true
    public var isCasting = false
    public var castDeviceName: String?

    public var player: AVPlayer?

    private let movieRepo: any MovieRepository
    private var timerRunning = false

    public init(repo: any MovieRepository) {
        self.movieRepo = repo
    }

    public static func preview(movieId: String = "solaris_echo", episode: Int = 1) -> PlayerViewModel {
        let vm = PlayerViewModel(repo: PreviewMovieRepository())
        vm.movieId = movieId
        vm.episodeNumber = episode
        vm.movie = MovieStaticDataSource.movie(id: movieId)
        return vm
    }

    public var progressFraction: Double {
        guard totalSeconds > 0 else { return 0 }
        return min(1, max(0, Double(currentSeconds) / Double(totalSeconds)))
    }

    public func load() async {
        movie = (await GetMovieDetails(repo: movieRepo).call(movieId: movieId)).data ?? nil
        startPlaybackTimer()
    }

    public func setMovieAndEpisode(movieId: String, episode: Int) {
        var changed = false
        if self.movieId != movieId { self.movieId = movieId; changed = true }
        if episodeNumber != episode { episodeNumber = episode; changed = true }
        if changed {
            Task { await load() }
        } else {
            startPlaybackTimer()
        }
    }

    public func setupPlayer() {
        guard player == nil else { return }
        let item = AVPlayerItem(url: Self.defaultVideoURLValue)
        let av = AVPlayer(playerItem: item)
        av.rate = isPlaying ? playbackSpeed : 0
        #if os(iOS)
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        #endif
        player = av
    }

    public func togglePlayPause() {
        guard !isLocked else { return }
        isPlaying.toggle()
        syncEnginePlaying()
    }

    public func seekRelative(secondsDelta: Int64) {
        guard !isLocked else { return }
        seek(to: currentSeconds + secondsDelta)
    }

    public func seekToFraction(_ fraction: Double) {
        guard !isLocked else { return }
        seek(to: Int64((min(1, max(0, fraction))) * Double(totalSeconds)))
    }

    public func cyclePlaybackSpeed() {
        guard !isLocked else { return }
        let currentIndex = Self.speeds.firstIndex(of: playbackSpeed) ?? 0
        playbackSpeed = Self.speeds[(currentIndex + 1) % Self.speeds.count]
        player?.rate = isPlaying ? playbackSpeed : 0
    }

    public func toggleHeadTracking() {
        guard !isLocked else { return }
        isHeadTrackingOn.toggle()
    }

    public func toggleLock() {
        isLocked.toggle()
    }

    public func toggleXRay() {
        showXRay.toggle()
    }

    public func toggleCast() {
        if isCasting {
            isCasting = false
            castDeviceName = nil
            if isPlaying { player?.play() }
        } else {
            isCasting = true
            castDeviceName = "Living Room TV"
            player?.pause()
        }
    }

    public func playNextEpisode() {
        episodeNumber += 1
        currentSeconds = 0
        isPlaying = true
        seek(to: 0)
        syncEnginePlaying()
    }

    public func formatTime(_ seconds: Int64) -> String {
        String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }

    public func formatRemainingTime() -> String {
        let remaining = max(0, totalSeconds - currentSeconds)
        return String(format: "%02d:%02d REMAINING", remaining / 60, remaining % 60)
    }

    public func persistProgress() async {
        guard totalSeconds > 0 else { return }
        await UpdatePlaybackProgress(repo: movieRepo).call(
            movieId: movieId,
            episodeNumber: episodeNumber,
            progress: Float(currentSeconds) / Float(totalSeconds),
            timestamp: formatTime(currentSeconds)
        )
    }

    public func pauseEngine() {
        player?.pause()
    }

    private func seek(to seconds: Int64) {
        let clamped = min(max(0, seconds), totalSeconds)
        currentSeconds = clamped
        player?.seek(to: CMTime(seconds: Double(clamped), preferredTimescale: 1))
    }

    private func syncEnginePlaying() {
        if isCasting { return }
        if isPlaying {
            player?.rate = playbackSpeed
            if player?.rate == 0 { player?.play() }
        } else {
            player?.pause()
        }
    }

    private func startPlaybackTimer() {
        guard !timerRunning else { return }
        timerRunning = true
        Task { [weak self] in
            while true {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                if Task.isCancelled { return }
                guard let self else { return }
                await self.tickPlayback()
            }
        }
    }

    private func tickPlayback() {
        guard isPlaying, !isLocked else { return }
        let next = currentSeconds + 1
        if next <= totalSeconds {
            currentSeconds = next
        } else {
            isPlaying = false
            player?.pause()
        }
    }
}
