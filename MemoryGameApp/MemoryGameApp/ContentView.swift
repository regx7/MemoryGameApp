//
//  ContentView.swift
//  MemoryGameApp
//
//  Created by Regie Lopez on 3/5/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = CardGameViewModel()
    
    // Environment variables to detect orientation
    @Environment(\.verticalSizeClass) var verticalSizeClass
    var isLandscape: Bool { verticalSizeClass == .compact }
    
    var body: some View {
        ZStack {
            // Light blue background
            Color.blue.opacity(0.1).ignoresSafeArea()
            
            // Adaptive Layout based on orientation
            if isLandscape {
                HStack {
                    cardGrid
                    controlPanel.frame(width: 220)
                }
            } else {
                VStack {
                    cardGrid
                    controlPanel
                }
            }
        }
    }
    
    // Responsive grid for the cards
    var cardGrid: some View {
        GeometryReader { geometry in
            let minWidth: CGFloat = isLandscape ? 100 : 80
            let columns = [GridItem(.adaptive(minimum: minWidth))]
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(viewModel.cards) { card in
                        CardView(viewModel: viewModel, card: card)
                            .aspectRatio(2/3, contentMode: .fit) // 2:3 aspect ratio
                    }
                }
                .padding()
            }
        }
    }
    
    // The Control Panel for Score, Moves, and Buttons
    var controlPanel: some View {
        VStack(spacing: 15) {
            HStack {
                Text("Score: \(viewModel.score)").font(.headline)
                Spacer()
                Text("Moves: \(viewModel.moves)").font(.headline)
            }
            
            HStack {
                Button("New Game") {
                    withAnimation(.spring()) { viewModel.startNewGame() }
                }
                .buttonStyle(.borderedProminent)
                
                Button("Shuffle") {
                    withAnimation(.spring()) { viewModel.shuffleCards() }
                }
                .buttonStyle(.bordered)
            }
            
            if viewModel.gameOver {
                Text("Game Over!")
                    .font(.title)
                    .foregroundColor(.green)
                    .padding(.top, 5)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 5)
        .padding()
    }
}
