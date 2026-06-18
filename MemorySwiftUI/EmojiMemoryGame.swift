//
//  EmojiMemoryGame.swift
//  MemorySwiftUI
//
//  Created by Mateusz on 17/06/2026.
//

import SwiftUI
import Combine // where ObservableObjects dwell

// ViewModel is a ObservableObject

class EmojiMemoryGame: ObservableObject { //needs to be @ObservedObject when instanciated!!!
    @Published private var model: MemoryGame<String> = createMemoryGame()
    
    private static func createMemoryGame() -> MemoryGame<String> {
        let emojis: Array<String> = ["👻", "😬", "💀"]
        return MemoryGame<String>(numberOfPairsOfCards: emojis.count) { pairIndex in
            return emojis[pairIndex]
        }
    }
    
    //MARK: - Access to the Model
    var cards: Array<MemoryGame<String>.Card> {
        return model.cards
    }
    
    // MARK: - Intent(s)
    func choose(card: MemoryGame<String>.Card){
        //objectWillChange.send() // don't have to use it because @Published does it under the hood!!!
        model.choose(card: card)
    }
    
    func resetGame() {
        model = EmojiMemoryGame.createMemoryGame()
    }
}
