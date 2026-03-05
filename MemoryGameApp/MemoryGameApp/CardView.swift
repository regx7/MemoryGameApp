//
//  CardView.swift
//  MemoryGameApp
//
//  Created by Regie Lopez on 3/5/26.
//

import SwiftUI

struct CardView: View {
    @ObservedObject var viewModel: CardGameViewModel
    let card: Card
    
    // State for tracking gestures
    @State private var dragAmount = CGSize.zero
    @State private var cardRotation = Angle.zero
    
    var body: some View {
        ZStack {
            CardBack()
                .opacity(card.isFaceUp ? 0 : 1)
            
            CardFront(content: card.content)
                .opacity(card.isFaceUp ? 1 : 0)
        }
        // 3D Flip Animation
        .rotation3DEffect(.degrees(card.isFaceUp ? 180 : 0), axis: (x: 0, y: 1, z: 0))
        // Matched cards become semi-transparent
        .opacity(card.isMatched ? 0.5 : 1)
        // Offset for the drag gesture
        .offset(dragAmount)
        // Rotation for the rotation gesture
        .rotationEffect(cardRotation)
        // Animations
        .animation(.spring(), value: dragAmount)
        .animation(.easeInOut(duration: 0.5), value: card.isFaceUp)
        
        // 1. Double Tap Gesture
        .onTapGesture(count: 2) {
            viewModel.selectCard(card)
        }
        // 2. Drag Gesture
        .gesture(
            DragGesture()
                .onChanged { value in dragAmount = value.translation }
                .onEnded { _ in dragAmount = .zero } // Returns to original position
        )
        // 3. Rotation Gesture
        .gesture(
            RotationGesture()
                .onChanged { angle in cardRotation = angle }
                .onEnded { _ in cardRotation = .zero }
        )
    }
}

// Sub-view for the white front of the card
struct CardFront: View {
    let content: String
    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(Color.white)
            .shadow(radius: 5)
            .overlay(
                Text(content)
                    .font(.largeTitle)
            )
    }
}

// Sub-view for the blue, striped back of the card
struct CardBack: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(Color.blue)
            .shadow(radius: 5)
            .overlay(
                // Creating the striped pattern
                VStack(spacing: 5) {
                    ForEach(0..<15) { _ in
                        Rectangle()
                            .fill(Color.white.opacity(0.3))
                            .frame(height: 3)
                    }
                }
                .rotationEffect(.degrees(45))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            )
    }
}
