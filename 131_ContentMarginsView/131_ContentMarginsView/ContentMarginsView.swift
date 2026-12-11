//
//  ContentMarginsView.swift
//  131_ContentMarginsView
//
//  Created by Nav on 11/12/26.
//
import SwiftUI

struct ContentMarginsView: View {
  var body: some View {
    ScrollView(.horizontal) {
      HStack(spacing: 12) {
        ForEach(0..<8, id: \.self) { number in
          RoundedRectangle(cornerRadius: 16)
            .fill(Color.teal.opacity(0.4))
            .frame(width: 140, height: 100)
            .overlay(Text("Card \(number + 1)"))
        }
      }
    }
    .contentMargins(.horizontal, 20, for: .scrollContent)   // space at the start and the end
  }
}

#Preview { ContentMarginsView() }

// Output: a row of teal cards. The first card starts 20 points from the left edge.
// Scroll sideways: the cards slide all the way to the screen edge (not cut at 20 points),
// and the last card ends 20 points before the right edge.
