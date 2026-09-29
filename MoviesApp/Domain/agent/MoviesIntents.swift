/**
 * File: MoviesIntents.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import AppIntents
import Foundation

struct SearchTitlesIntent: AppIntent {
    static let title: LocalizedStringResource = "Search Movies"
    static let description = IntentDescription(
        "Search the Movies catalog by title keyword, actor, or genre."
    )
    static var openAppWhenRun: Bool { false }

    @Parameter(
        title: "Query",
        description: "The title keyword, actor, or genre to search for."
    )
    var query: String

    @Parameter(
        title: "Genre",
        description: "Category filter such as ALL, Sci-Fi, Action, or Drama.",
        default: "ALL"
    )
    var genre: String

    static var parameterSummary: some ParameterSummary {
        Summary("Search \(\.$query) in \(\.$genre)")
    }

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            throw $query.needsValueError("What title should I search for?")
        }
        let repo = PreviewMovieRepository()
        let results = await SearchMovies(repo: repo).call(query: trimmed, filter: genre).data ?? []
        guard !results.isEmpty else {
            return .result(dialog: "No titles matched \"\(trimmed)\".")
        }
        let top = results.prefix(3).map {
            "\($0.title) (\($0.releaseYear), \($0.matchPercentage)% match)"
        }.joined(separator: "; ")
        let suffix = results.count > 3 ? ", plus \(results.count - 3) more" : ""
        return .result(dialog: "Found \(results.count): \(top)\(suffix).")
    }
}

struct ShowMovieDetailsIntent: AppIntent {
    static let title: LocalizedStringResource = "Show Movie Details"
    static let description = IntentDescription(
        "Open the Movies app on the detail page for a title."
    )
    static var openAppWhenRun: Bool { true }

    @Parameter(
        title: "Movie ID",
        description: "Unique catalog ID, such as solaris_echo or neon_horizon."
    )
    var movieId: String

    static var parameterSummary: some ParameterSummary {
        Summary("Show details for \(\.$movieId)")
    }

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let repo = PreviewMovieRepository()
        guard let movie = (await GetMovieDetails(repo: repo).call(movieId: movieId)).data ?? nil else {
            return .result(
                dialog: "I couldn't find a title with ID \"\(movieId)\". Try searching first."
            )
        }
        return .result(
            dialog: "Opening \(movie.title) (\(movie.releaseYear), \(movie.matchPercentage)% match)."
        )
    }
}

struct PlayTitleIntent: AppIntent {
    static let title: LocalizedStringResource = "Play Movie"
    static let description = IntentDescription(
        "Play a Movies catalog title starting at the given episode."
    )
    static var openAppWhenRun: Bool { true }

    @Parameter(
        title: "Movie ID",
        description: "Unique catalog ID, such as solaris_echo."
    )
    var movieId: String

    @Parameter(
        title: "Episode",
        description: "Target episode index (1-based).",
        default: 1
    )
    var episodeNumber: Int

    static var parameterSummary: some ParameterSummary {
        Summary("Play \(\.$movieId) episode \(\.$episodeNumber)")
    }

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let repo = PreviewMovieRepository()
        guard let movie = (await GetMovieDetails(repo: repo).call(movieId: movieId)).data ?? nil else {
            return .result(
                dialog: "I couldn't find a title with ID \"\(movieId)\". Try searching first."
            )
        }
        let episode = max(1, episodeNumber)
        return .result(dialog: "Playing \(movie.title), episode \(episode).")
    }
}
