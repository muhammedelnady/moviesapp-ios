/**
 * File: Resource.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

public enum Resource<T: Sendable>: Sendable {
    case loading
    case success(T)
    case error(Error)
    
    public var data: T? {
        if case let .success(val) = self {
            return val
        }
        return nil
    }
}
