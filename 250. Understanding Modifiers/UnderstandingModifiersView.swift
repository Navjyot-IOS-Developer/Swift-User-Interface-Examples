//
//  UnderstandingModifiersView.swift
//  250. Understanding Modifiers
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct UnderstandingModifiersView: View {
    var body: some View {
      VStack(spacing: 24) {

        // Each modifiers wraps the view above it
        Text("Hello")
          .padding()
          .background(Color.yellow)

        // Other order, other result
        Text("Hello")
          .background(Color.yellow)
          .padding()

        // Environment mpdifiers flow down to ever child
        VStack {
          Text("One")
          Text("Two")
          Text("Three").font(.largeTitle)
        }
        .font(.headline)
        .foregroundStyle(.green)

        // Layout modifiers do not flow they apply group as a whole
        VStack {
          Text("A")
          Text("B")
        }
        .padding()
        .background(Color.gray.opacity(0.2)) // one box around both texts
      }

    }
}

#Preview {
    UnderstandingModifiersView()
}
