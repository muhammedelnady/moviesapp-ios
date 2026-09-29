/**
 * File: Route.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

public enum Route: Hashable, Sendable {
    case home
    case explore
    case spatialLounge
    case mySpace
    case details(id: String)
    case player(id: String, episode: Int)

    public var isTopLevel: Bool {
        switch self {
        case .home, .explore, .spatialLounge, .mySpace: return true
        case .details, .player: return false
        }
    }

    public var deepLink: String {
        switch self {
        case .home: return "home"
        case .explore: return "explore"
        case .spatialLounge: return "spatial_lounge"
        case .mySpace: return "my_space"
        case .details(let id): return "movie_details/\(id)"
        case .player(let id, let episode): return "player/\(id)?episode=\(episode)"
        }
    }
}

public func parseDeepLink(_ raw: String) -> Route? {
    let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else { return nil }

    if let components = URLComponents(string: trimmed),
       let scheme = components.scheme, !scheme.isEmpty
    {
        if let inner = components.queryItems?.first(where: { $0.name == "route" })?.value,
           !inner.isEmpty
        {
            return parseDeepLink(inner)
        }
        var rebuilt = (components.host ?? "") + components.path
        if rebuilt.hasPrefix("/") { rebuilt.removeFirst() }
        if let query = components.query, !query.isEmpty { rebuilt += "?" + query }
        return parseRouteString(rebuilt)
    }
    return parseRouteString(trimmed)
}

private func parseRouteString(_ raw: String) -> Route? {

    let probe = URLComponents(string: "x://x/\(raw)")
    let path = probe?.path ?? "/\(raw)"
    let segments = path.split(separator: "/").map(String.init)
    guard let first = segments.first else { return nil }

    switch first {
    case "home":
        return segments.count == 1 ? .home : nil
    case "explore":
        return segments.count == 1 ? .explore : nil
    case "spatial_lounge":
        return segments.count == 1 ? .spatialLounge : nil
    case "my_space":
        return segments.count == 1 ? .mySpace : nil
    case "movie_details":
        guard segments.count == 2, isKnownMovie(segments[1]) else {
            logUnknown(route: raw)
            return nil
        }
        return .details(id: segments[1])
    case "player":
        guard segments.count == 2, isKnownMovie(segments[1]) else {
            logUnknown(route: raw)
            return nil
        }

        let rawEpisode = probe?.queryItems?.first(where: { $0.name == "episode" })?.value
        let episode = rawEpisode.flatMap(Int.init).map { max(1, $0) } ?? 1
        return .player(id: segments[1], episode: episode)
    default:
        logUnknown(route: raw)
        return nil
    }
}

private func isKnownMovie(_ id: String) -> Bool {
    MovieStaticDataSource.movie(id: id) != nil
}

private func logUnknown(route: String) {
    NSLog("[MoviesApp] parseDeepLink: unknown route or movieId, caller falls back to Home: %@", route)
}
