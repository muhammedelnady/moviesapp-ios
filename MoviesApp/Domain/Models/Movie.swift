/**
 * File: Movie.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

public struct Movie: Identifiable, Hashable, Sendable {
    public let id: String
    public let title: String
    public var subtitle: String
    public var synopsis: String
    public let posterUrl: String
    public var backdropUrl: String
    public var heroBadge: String
    public var audioSpec: String
    public var genres: [String]
    public var matchPercentage: Int
    public var releaseYear: String
    public var ageRating: String
    public var seasonsCount: String
    public var isSpatialAudioEnabled: Bool
    public var isSpatial3D: Bool
    public var durationText: String
    public var ratingScore: Double
    public var cast: [CastMember]
    public var director: String
    public var composer: String
    public var episodes: [Episode]
    public var rank: Int
    public var rankChange: String
    public var isTrending: Bool
    public var isHero: Bool
    public var isInWatchlist: Bool

    public init(
        id: String,
        title: String,
        subtitle: String = "",
        synopsis: String = "",
        posterUrl: String,
        backdropUrl: String = "",
        heroBadge: String = "",
        audioSpec: String = "Dolby Vision • Spatial Audio • Ultra HD 4K",
        genres: [String] = [],
        matchPercentage: Int = 95,
        releaseYear: String = "2027",
        ageRating: String = "TV-MA",
        seasonsCount: String = "1 Season",
        isSpatialAudioEnabled: Bool = true,
        isSpatial3D: Bool = true,
        durationText: String = "54m",
        ratingScore: Double = 9.8,
        cast: [CastMember] = [],
        director: String = "Elara Vance",
        composer: String = "Gavin Ross",
        episodes: [Episode] = [],
        rank: Int = 0,
        rankChange: String = "+0",
        isTrending: Bool = false,
        isHero: Bool = false,
        isInWatchlist: Bool = false
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.synopsis = synopsis
        self.posterUrl = posterUrl
        self.backdropUrl = backdropUrl
        self.heroBadge = heroBadge
        self.audioSpec = audioSpec
        self.genres = genres
        self.matchPercentage = matchPercentage
        self.releaseYear = releaseYear
        self.ageRating = ageRating
        self.seasonsCount = seasonsCount
        self.isSpatialAudioEnabled = isSpatialAudioEnabled
        self.isSpatial3D = isSpatial3D
        self.durationText = durationText
        self.ratingScore = ratingScore
        self.cast = cast
        self.director = director
        self.composer = composer
        self.episodes = episodes
        self.rank = rank
        self.rankChange = rankChange
        self.isTrending = isTrending
        self.isHero = isHero
        self.isInWatchlist = isInWatchlist
    }
}

public struct Episode: Hashable, Sendable {
    public var episodeNumber: Int
    public var seasonNumber: Int
    public var title: String
    public var durationText: String
    public var audioSpecText: String
    public var synopsis: String
    public var thumbnailUrl: String
    public var progressFraction: Float
    public var resumeTimestamp: String?
    public var isDownloaded: Bool

    public init(
        episodeNumber: Int,
        seasonNumber: Int = 1,
        title: String,
        durationText: String,
        audioSpecText: String = "360° Atmos",
        synopsis: String,
        thumbnailUrl: String,
        progressFraction: Float = 0,
        resumeTimestamp: String? = nil,
        isDownloaded: Bool = false
    ) {
        self.episodeNumber = episodeNumber
        self.seasonNumber = seasonNumber
        self.title = title
        self.durationText = durationText
        self.audioSpecText = audioSpecText
        self.synopsis = synopsis
        self.thumbnailUrl = thumbnailUrl
        self.progressFraction = progressFraction
        self.resumeTimestamp = resumeTimestamp
        self.isDownloaded = isDownloaded
    }
}

public struct CastMember: Identifiable, Hashable, Sendable {
    public let id: String
    public var name: String
    public var characterName: String
    public var avatarUrl: String

    public init(id: String, name: String, characterName: String, avatarUrl: String) {
        self.id = id
        self.name = name
        self.characterName = characterName
        self.avatarUrl = avatarUrl
    }
}

public struct SpatialAudioTrack: Identifiable, Hashable, Sendable {
    public let id: String
    public var title: String
    public var subtitle: String
    public var description: String
    public var coverUrl: String
    public var durationText: String
    public var channels: String
    public var formatBadge: String
    public var deviceCompatibility: String

    public init(
        id: String,
        title: String,
        subtitle: String,
        description: String,
        coverUrl: String,
        durationText: String,
        channels: String = "128-CH",
        formatBadge: String = "4K HDR",
        deviceCompatibility: String = "AirPods Max"
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.description = description
        self.coverUrl = coverUrl
        self.durationText = durationText
        self.channels = channels
        self.formatBadge = formatBadge
        self.deviceCompatibility = deviceCompatibility
    }
}

public struct CategoryGenre: Identifiable, Hashable, Sendable {
    public let id: String
    public var name: String
    public var subtitle: String
    public var imageUrl: String
    public var matchRate: String
    public var formatBadge: String
    public var titlesCount: String
    public var isWide: Bool

    public init(
        id: String,
        name: String,
        subtitle: String,
        imageUrl: String,
        matchRate: String = "98% Match",
        formatBadge: String = "HDR",
        titlesCount: String = "140+ Titles",
        isWide: Bool = false
    ) {
        self.id = id
        self.name = name
        self.subtitle = subtitle
        self.imageUrl = imageUrl
        self.matchRate = matchRate
        self.formatBadge = formatBadge
        self.titlesCount = titlesCount
        self.isWide = isWide
    }
}

public struct SearchTrend: Hashable, Sendable {
    public var rank: Int
    public var query: String
    public var isHot: Bool
    public var trendIcon: String

    public init(rank: Int, query: String, isHot: Bool = false, trendIcon: String = "up") {
        self.rank = rank
        self.query = query
        self.isHot = isHot
        self.trendIcon = trendIcon
    }
}

public struct DownloadItem: Identifiable, Hashable, Sendable {
    public let id: String
    public var movieId: String
    public var title: String
    public var subtitle: String
    public var formatBadge: String
    public var fileSizeText: String
    public var posterUrl: String
    public var expiryText: String
    public var progress: Float

    public init(
        id: String,
        movieId: String,
        title: String,
        subtitle: String,
        formatBadge: String,
        fileSizeText: String,
        posterUrl: String,
        expiryText: String,
        progress: Float = 1
    ) {
        self.id = id
        self.movieId = movieId
        self.title = title
        self.subtitle = subtitle
        self.formatBadge = formatBadge
        self.fileSizeText = fileSizeText
        self.posterUrl = posterUrl
        self.expiryText = expiryText
        self.progress = progress
    }
}

public struct UserProfile: Hashable, Sendable {
    public var name: String
    public var tier: String
    public var avatarUrl: String
    public var connectedDevice: String
    public var streamHours: String
    public var sciFiAffinity: String
    public var losslessAudioQuality: String

    public init(
        name: String = "Alex Vance",
        tier: String = "VIP • Spatial Cinema Tier",
        avatarUrl: String,
        connectedDevice: String = "VisionPro Spatial Hub",
        streamHours: String = "142h",
        sciFiAffinity: String = "89%",
        losslessAudioQuality: String = "96k"
    ) {
        self.name = name
        self.tier = tier
        self.avatarUrl = avatarUrl
        self.connectedDevice = connectedDevice
        self.streamHours = streamHours
        self.sciFiAffinity = sciFiAffinity
        self.losslessAudioQuality = losslessAudioQuality
    }
}

public enum AppThemeMode: String, Sendable, CaseIterable, Hashable {
    case system = "SYSTEM"
    case dark = "DARK"
    case light = "LIGHT"
}

public enum SupportedLanguage: String, Sendable, CaseIterable, Hashable {
    case english = "en"
    case arabic = "ar"
    case greek = "el"
    case spanish = "es"
    case french = "fr"
    case german = "de"
    case japanese = "ja"

    public var code: String { rawValue }

    public var displayName: String {
        switch self {
        case .english: return "English"
        case .arabic: return "Arabic"
        case .greek: return "Greek"
        case .spanish: return "Spanish"
        case .french: return "French"
        case .german: return "German"
        case .japanese: return "Japanese"
        }
    }

    public var nativeName: String {
        switch self {
        case .english: return "English"
        case .arabic: return "العربية"
        case .greek: return "Ελληνικά"
        case .spanish: return "Español"
        case .french: return "Français"
        case .german: return "Deutsch"
        case .japanese: return "日本語"
        }
    }

    public var isRtl: Bool { self == .arabic }

    public static func from(code: String) -> SupportedLanguage {
        allCases.first { $0.code.caseInsensitiveCompare(code) == .orderedSame } ?? .english
    }
}

public struct AppSettings: Hashable, Sendable {
    public var themeMode: AppThemeMode
    public var language: SupportedLanguage
    public var isSpatialAudioActive: Bool
    public var playbackSpeed: Float
    public var holographicPriority: Bool

    public init(
        themeMode: AppThemeMode = .dark,
        language: SupportedLanguage = .english,
        isSpatialAudioActive: Bool = true,
        playbackSpeed: Float = 1.0,
        holographicPriority: Bool = true
    ) {
        self.themeMode = themeMode
        self.language = language
        self.isSpatialAudioActive = isSpatialAudioActive
        self.playbackSpeed = playbackSpeed
        self.holographicPriority = holographicPriority
    }
}
