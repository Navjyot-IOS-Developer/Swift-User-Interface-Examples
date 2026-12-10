//
//  UnevenRoundedRectangleView.swift
//  097_UnevenRoundedRectangleView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct UnevenRoundedRectangleView: View {
  var body: some View {
    VStack(spacing: 20) {
      UnevenRoundedRectangle(topLeadingRadius: 30,        // a chat bubble
                             bottomLeadingRadius: 4,
                             bottomTrailingRadius: 30,
                             topTrailingRadius: 30)
      .fill(Color.blue)
      .frame(width: 200, height: 60)

      UnevenRoundedRectangle(topLeadingRadius: 40,        // only the top is rounded
                             bottomLeadingRadius: 0,
                             bottomTrailingRadius: 0,
                             topTrailingRadius: 40)
      .fill(Color.mint)
      .frame(width: 200, height: 80)
    }
    .padding()
  }
}

#Preview { UnevenRoundedRectangleView() }

// Output: a blue bubble with one sharp corner (bottom left), and a mint box with rounded top corners only.
