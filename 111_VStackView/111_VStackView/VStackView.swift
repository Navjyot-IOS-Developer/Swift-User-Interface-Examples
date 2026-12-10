//
//  VStackView.swift
//  111_VStackView
//
//  Created by Nav on 10/12/26.
//
import SwiftUI

struct VStackView: View {
  var body: some View {
    VStack {                                    // children go from top to bottom
      Image(systemName: "star.fill")
        .font(.largeTitle)
        .foregroundStyle(.yellow)
      Text("Favorites")
        .font(.title2.bold())
      Text("Your saved items")
        .foregroundStyle(.secondary)
    }
  }
}

#Preview { VStackView() }

// Output (in the middle of the screen):
//        ★
//    Favorites
//  Your saved items
