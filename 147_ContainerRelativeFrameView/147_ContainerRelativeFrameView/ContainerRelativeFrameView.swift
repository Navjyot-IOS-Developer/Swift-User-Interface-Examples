//
//  ContainerRelativeFrameView.swift
//  147_ContainerRelativeFrameView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct ContainerRelativeFrameView: View {
  var body: some View {
    VStack(spacing: 24) {

      // 1. Exactly 3 cards fit across the scroll view, on ANY screen width
      ScrollView(.horizontal) {
        HStack(spacing: 12) {
          ForEach(1...6, id: \.self) { number in
            RoundedRectangle(cornerRadius: 16)
              .fill(Color.teal.opacity(0.4))
              .frame(height: 110)
              .containerRelativeFrame(.horizontal, count: 3, spacing: 12)
              .overlay(Text("\(number)"))
          }
        }
      }

      // 2. A bar that is 80% of the container width
      Color.orange.opacity(0.4)
        .frame(height: 40)
        .containerRelativeFrame(.horizontal) { width, _ in width * 0.8 }
    }
  }
}

#Preview { ContainerRelativeFrameView() }

// Output:
//   [ 1 ][ 2 ][ 3 ] ... scroll sideways: exactly three teal cards are visible at a time
//   [========= orange bar, 80% of the screen width ==========   ]
