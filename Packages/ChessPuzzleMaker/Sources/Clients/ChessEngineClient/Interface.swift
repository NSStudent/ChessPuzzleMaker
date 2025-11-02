//
//  Interface.swift
//  MindChess
//
//  Created by Omar Megdadi on 1/11/25.
//

import Dependencies
import DependenciesMacros
import ChessKitEngine

@DependencyClient
public struct ChessEngineClient: Sendable {
    public var prepare: @Sendable () async -> Void
    public var start: @Sendable () async -> Void
    public var observer: @Sendable () async -> AsyncStream<EngineResponse>? = { AsyncStream { _ in } }
    public var isRunning: @Sendable () async -> Bool = { false }
    public var send: @Sendable (EngineCommand) async -> Void
}

import Foundation
public enum ChessEngineClientConstants {
    public static let smallFileURL = Bundle.module.url(forResource: "nn-37f18f62d772", withExtension: "nnue")?.path()
    public static let fileURL = Bundle.module.url(forResource: "nn-1111cefa1111", withExtension: "nnue")?.path()
}
