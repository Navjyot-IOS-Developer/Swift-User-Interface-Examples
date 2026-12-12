//
//  PlainButtonView.swift
//  157_PlainButtonView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct PlainButtonView: View {
  var body: some View {
    VStack(spacing: 20) {
      Button {                                    // DEFAULT style: text turns blue
        print("Card tapped")
      } label: {
        cardLabel
      }

      Button {                                    // PLAIN style: colors stay as drawn
        print("Card tapped")
      } label: {
        cardLabel
      }
      .buttonStyle(.plain)
    }
    .padding()
  }

  private var cardLabel: some View {
    VStack(alignment: .leading, spacing: 4) {
      Text("Wireless Headphones").font(.headline)
      Text("$99").foregroundStyle(.secondary)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding()
    .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
  }
}

#Preview { PlainButtonView() }

// Output:
//   Card 1: the title is painted in the blue tint color (the default button look)
//   Card 2: the title is black and the price grey, exactly as designed
