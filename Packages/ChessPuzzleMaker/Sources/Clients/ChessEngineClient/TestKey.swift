//
//  TestKey.swift
//  MindChess
//
//  Created by Omar Megdadi on 1/11/25.
//

import Dependencies

extension DependencyValues {
  public var chessEngineClient: ChessEngineClient {
    get { self[ChessEngineClient.self] }
    set { self[ChessEngineClient.self] = newValue }
  }
}

extension ChessEngineClient: TestDependencyKey {
  public static let previewValue = Self.noop
  public static let testValue = Self()
}

extension ChessEngineClient {
  public static let noop = Self(
    prepare: {  },
    start: { },
    observer: { AsyncStream { _ in} },
    isRunning: { true },
    send: { _ in }
  )
}
