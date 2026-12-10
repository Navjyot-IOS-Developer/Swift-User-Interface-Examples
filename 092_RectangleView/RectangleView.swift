//
//  RectangleView.swift
//  092_RectangleView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct RectangleView: View {
  var body: some View {
    VStack(spacing: 16) {
      Rectangle()                                  // a box
        .fill(Color.blue)
        .frame(width: 200, height: 80)

      Rectangle()                                  // a divider line (very thin box)
        .fill(Color.gray)
        .frame(height: 1)

      Rectangle()                                  // a progress track
        .fill(Color.green)
        .frame(width: 120, height: 10)
    }
    .padding()
  }
}

#Preview { RectangleView() }

// Output: a blue box, a thin grey line across the screen, a short green bar.
