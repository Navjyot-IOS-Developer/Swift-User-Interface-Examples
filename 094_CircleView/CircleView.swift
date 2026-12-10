//
//  CircleView.swift
//  094_CircleView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct CircleView: View {
  var body: some View {
    HStack(spacing: 20) {
      Circle().fill(Color.green).frame(width: 14, height: 14)     // a status dot
      Circle().fill(Color.blue).frame(width: 80, height: 80)      // a normal circle
      Circle().fill(Color.orange).frame(width: 160, height: 60)   // wide frame: still a circle (60)
    }
    .padding()
  }
}

#Preview { CircleView() }

// Output: a tiny green dot, a blue circle, and an orange circle 60 points wide
// (it does NOT stretch into an oval).
