//
//  LayoutThatFitsView.swift
//  148_LayoutThatFitsView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct LayoutThatFitsView: View {
  var body: some View {
    VStack(spacing: 20) {
      addButton.frame(width: 300)                     // room for the full label
      addButton.frame(width: 150)                     // room for the short label
      addButton.frame(width: 45)                      // room for the icon only
    }
  }

  private var addButton: some View {
    ViewThatFits(in: .horizontal) {                     // only the WIDTH decides
      Label("Add to shopping cart", systemImage: "cart.badge.plus")   // best
      Label("Add to cart", systemImage: "cart")                        // smaller
      Image(systemName: "cart")                                        // last resort
    }
    .padding(10)
    .background(Color.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
  }
}

#Preview { LayoutThatFitsView() }

// Output:
//   [ 🛒+ Add to shopping cart ]     <- 300 wide
//   [ 🛒 Add to cart ]               <- 150 wide
//   [ 🛒 ]                          <- 45 wide, icon only
