//
//  ContentView.swift
//  Memorize
//
//  Created by Mateusz on 15/06/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack {
            ForEach(0..<4) { index in
                CardView()
            }
            .padding(1)
            .foregroundStyle(Color.orange)
            .font(Font.largeTitle)
        }
            
    }
}

struct CardView: View {
    @State var isFaceUp: Bool = false
    var body: some View {
        ZStack {
            if isFaceUp {
                RoundedRectangle(cornerRadius: 10.0).fill(Color.white)
                RoundedRectangle(cornerRadius: 10.0).stroke(lineWidth: 3)
                Text("👻")
            }
            else {
                RoundedRectangle(cornerRadius: 10.0).fill()
                
            }
        }.onTapGesture {
            isFaceUp = !isFaceUp
        }
    }
}

#Preview {
    ContentView()
}
