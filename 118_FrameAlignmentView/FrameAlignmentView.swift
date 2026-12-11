//
//  FrameAlignmentView.swift
//  118_FrameAlignmentView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct FrameAlignmentView: View {
  var body: some View {
    VStack(spacing: 14) {

      // A frame as wide as possible, with the text placed inside it (grey = the frame)
      Text("Left")
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray.opacity(0.2))

      Text("Center (the default)")
        .frame(maxWidth: .infinity, alignment: .center)
        .background(Color.gray.opacity(0.2))

      Text("Right")
        .frame(maxWidth: .infinity, alignment: .trailing)
        .background(Color.gray.opacity(0.2))

      // A fixed frame: choose the corner for the content
      Text("Top left")
        .frame(width: 200, height: 70, alignment: .topLeading)
        .background(Color.blue.opacity(0.2))

      Text("Bottom right")
        .frame(width: 200, height: 70, alignment: .bottomTrailing)
        .background(Color.green.opacity(0.2))
    }
    .padding()
  }
}

#Preview { FrameAlignmentView() }

// Output (the colored areas are the frames):
//   Left            |  full-width grey bar with "Left" at the left edge
//        Center (the default)   |  text in the middle
//                          Right |  text at the right edge
//   A blue box 200 x 70 with "Top left" in its top left corner
//   A green box 200 x 70 with "Bottom right" in its bottom right corner
