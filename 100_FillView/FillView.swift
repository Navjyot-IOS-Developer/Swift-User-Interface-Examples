//
//  FillView.swift
//  100_FillView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct FillView: View {
  var body: some View {
    HStack(spacing: 16) {
      Circle().fill(Color.red).frame(width: 70, height: 70)                 // a color

      Circle().fill(Color.blue.opacity(0.3)).frame(width: 70, height: 70)   // a see-through color

      Circle()                                                              // a gradient
        .fill(LinearGradient(colors: [.yellow, .orange],
                             startPoint: .top, endPoint: .bottom))
        .frame(width: 70, height: 70)
    }
    .padding()
  }
}

#Preview { FillView() }

// Output: a red circle, a pale blue circle, and a circle fading from yellow (top) to orange (bottom).
