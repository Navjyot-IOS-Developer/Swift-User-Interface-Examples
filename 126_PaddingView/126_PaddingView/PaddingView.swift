//
//  PaddingView.swift
//  126_PaddingView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct PaddingView: View {
  var body: some View {
    VStack(spacing: 16) {
      Text("No padding")
        .background(Color.blue.opacity(0.3))

      Text("Default padding")                         // about 16 points on every side
        .padding()
        .background(Color.blue.opacity(0.3))

      Text("Padding 30")                              // your own number
        .padding(30)
        .background(Color.blue.opacity(0.3))

      Text("Horizontal only")                         // left and right only
        .padding(.horizontal, 40)
        .background(Color.blue.opacity(0.3))

      Text("Top only")                                // one side
        .padding(.top, 24)
        .background(Color.blue.opacity(0.3))
    }
  }
}

#Preview { PaddingView() }

// Output: five blue boxes. Each one has a different amount of space around its text:
//   none, normal, big, wide on the left and right, tall on top only.
