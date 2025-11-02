//
//  LiveKey.swift
//  MindChess
//
//  Created by Omar Megdadi on 1/11/25.
//

import Dependencies
import ChessKitEngine

extension ChessEngineClient: DependencyKey {
  public static let liveValue = {
    let engine = Engine(type: .stockfish)
    return Self(
        prepare: { await engine.set(loggingEnabled: true) },
        start: { await engine.start() },
        observer: { await engine.responseStream },
        isRunning: { await engine.isRunning },
        send: { await engine.send(command: $0) }
    )
  }()
}
