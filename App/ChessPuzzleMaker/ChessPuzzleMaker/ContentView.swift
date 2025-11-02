//
//  ContentView.swift
//  ChessPuzzleMaker
//
//  Created by Omar Megdadi on 2/11/25.
//

import SwiftUI
import ChessEngineClient
import Dependencies

struct ContentView: View {
    @Dependency(\.chessEngineClient) var chessEngineClient
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .task {
            await chessEngineClient.start()
        }
    }
}

#Preview {
    ContentView()
}
