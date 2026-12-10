//
//  AlignmentView.swift
//  114_AlignmentView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct AlignmentView: View {
  var body: some View {
    VStack(spacing: 20) {

      // VStack: the lines line up to the LEFT, CENTER or RIGHT of the widest line
      VStack(alignment: .leading) {
        Text("leading"); Text("A much longer line")
      }
      .padding(8).background(Color.gray.opacity(0.15))

      VStack(alignment: .center) {
        Text("center"); Text("A much longer line")
      }
      .padding(8).background(Color.gray.opacity(0.15))

      VStack(alignment: .trailing) {
        Text("trailing"); Text("A much longer line")
      }
      .padding(8).background(Color.gray.opacity(0.15))

      // HStack: boxes of different heights line up at the TOP or at the BOTTOM
      HStack(alignment: .top) {
        Color.blue.frame(width: 40, height: 30)
        Color.green.frame(width: 40, height: 60)
        Color.orange.frame(width: 40, height: 90)
      }
      HStack(alignment: .bottom) {
        Color.blue.frame(width: 40, height: 30)
        Color.green.frame(width: 40, height: 60)
        Color.orange.frame(width: 40, height: 90)
      }

      // ZStack: put the small layer in a corner
      ZStack(alignment: .bottomTrailing) {
        Color.gray.opacity(0.3).frame(width: 120, height: 80)
        Color.red.frame(width: 30, height: 30)
      }
    }
    .padding()
  }
}

#Preview { AlignmentView() }

// Output (top to bottom):
//   "leading" starts at the left edge of the grey box; "center" is in the middle; "trailing" at the right
//   Three bars with their TOPS on one line, then three bars with their BOTTOMS on one line
//   A grey rectangle with a red square in its bottom right corner
