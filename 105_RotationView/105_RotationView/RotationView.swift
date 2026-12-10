//
//  RotationView.swift
//  105_RotationView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct RotationView: View {
  var body: some View {
    HStack(spacing: 40) {
      Rectangle()                                            // 1. turned around its center
        .fill(Color.orange)
        .frame(width: 60, height: 60)
        .rotationEffect(.degrees(45))

      Rectangle()                                            // 2. turned around its top left corner
        .fill(Color.blue)
        .frame(width: 60, height: 60)
        .rotationEffect(.degrees(30), anchor: .topLeading)

      Circle()                                               // 3. a ring that now starts at the TOP
        .trim(from: 0, to: 0.7)
        .stroke(Color.green, lineWidth: 10)
        .frame(width: 60, height: 60)
        .rotationEffect(.degrees(-90))
    }
    .padding(40)
  }
}

#Preview { RotationView() }

// Output: an orange diamond, a blue square tilted around its corner, and a green ring that starts at 12 o'clock.
