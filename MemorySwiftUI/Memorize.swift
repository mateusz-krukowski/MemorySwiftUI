//
//  Memorize.swift
//  Memorize
//
//  Created by Mateusz on 15/06/2026.
//

import SwiftUI

@main
struct Memorize: App {
    var body: some Scene {
        WindowGroup {
            let game = EmojiMemoryGame()
            EmojiMemoryGameView(viewModel: game)
        }
    }
}
