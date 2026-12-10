//
//  StrokeBorderView.swift
//  102_StrokeBorderView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct StrokeBorderView: View {
  var body: some View {
    HStack(spacing: 30) {
      VStack {
        Circle()
          .stroke(Color.red, lineWidth: 16)         // half of the line goes OUTSIDE the frame
          .frame(width: 80, height: 80)
          .background(Color.gray.opacity(0.2))      // the grey square is the frame
        Text("stroke").font(.caption)
      }
      VStack {
        Circle()
          .strokeBorder(Color.red, lineWidth: 16)   // the whole line stays INSIDE the frame
          .frame(width: 80, height: 80)
          .background(Color.gray.opacity(0.2))
        Text("strokeBorder").font(.caption)
      }
    }
    .padding()
  }
}

#Preview { StrokeBorderView() }

// Output: two red rings on grey squares. The first ring sticks out past the grey square,
// the second ring fits exactly inside it.
