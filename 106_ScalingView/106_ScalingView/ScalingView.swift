//
//  ScalingView.swift
//  106_ScalingView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct ScalingView: View {
  var body: some View {
    HStack(spacing: 40) {
      Circle().fill(Color.blue).frame(width: 50, height: 50)                        // normal

      Circle().fill(Color.green).frame(width: 50, height: 50).scaleEffect(1.6)      // 60% bigger

      Circle().fill(Color.orange).frame(width: 50, height: 50).scaleEffect(x: 2, y: 1)   // stretched sideways
    }
    .padding(40)
  }
}

#Preview { ScalingView() }

// Output: a normal blue circle, a bigger green circle, and an orange oval (circle stretched to 2x wide).
