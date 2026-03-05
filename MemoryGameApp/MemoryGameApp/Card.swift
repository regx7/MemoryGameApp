//
//  Card.swift
//  MemoryGameApp
//
//  Created by Regie Lopez on 3/5/26.
//


import Foundation

struct Card: Identifiable, Equatable {
    var id = UUID()
    var isFaceUp: Bool = false
    var isMatched: Bool = false
    var content: String
    var position: CGFloat = 0 // Required by PDF instructions
}