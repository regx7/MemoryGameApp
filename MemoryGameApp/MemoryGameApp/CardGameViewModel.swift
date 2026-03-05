//
//  CardGameViewModel.swift
//  MemoryGameApp
//
//  Created by Regie Lopez on 3/5/26.
//

import Foundation
import SwiftUI
import Combine

class CardGameViewModel: ObservableObject {
    @Published var cards: [Card] = []
    @Published var score: Int = 0
    @Published var moves: Int = 0
    @Published var gameOver: Bool = false
    
    private var firstSelectedCardIndex: Int? = nil
    
    // The emojis to be used in the game
    private let emojis = ["🐶", "🐱", "🐭", "🐹", "🐰", "🦊", "🐻", "🐼"]
    
    init() {
        startNewGame()
    }
    
    func startNewGame() {
        var newCards: [Card] = []
        for emoji in emojis {
            newCards.append(Card(content: emoji))
            newCards.append(Card(content: emoji)) // Add a pair
        }
        cards = newCards.shuffled()
        score = 0
        moves = 0
        gameOver = false
        firstSelectedCardIndex = nil
    }
    
    func shuffleCards() {
        cards.shuffle()
    }
    
    func selectCard(_ card: Card) {
        guard let index = cards.firstIndex(where: { $0.id == card.id }),
              !cards[index].isFaceUp,
              !cards[index].isMatched else { return }
        
        if let firstIndex = firstSelectedCardIndex {
            // Second card selected
            moves += 1
            cards[index].isFaceUp = true
            
            if cards[firstIndex].content == cards[index].content {
                // Match found
                cards[firstIndex].isMatched = true
                cards[index].isMatched = true
                score += 2
                
                if cards.allSatisfy({ $0.isMatched }) {
                    gameOver = true
                }
            } else {
                // Mismatch
                if score > 0 {
                    score -= 1
                }
                // Delay flipping the cards back over so the user can see them
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    self.cards[firstIndex].isFaceUp = false
                    self.cards[index].isFaceUp = false
                }
            }
            firstSelectedCardIndex = nil
        } else {
            // First card selected: turn all unmatched cards face down
            for i in cards.indices {
                if !cards[i].isMatched {
                    cards[i].isFaceUp = false
                }
            }
            cards[index].isFaceUp = true
            firstSelectedCardIndex = index
        }
    }
}
