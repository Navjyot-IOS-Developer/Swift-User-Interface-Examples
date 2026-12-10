//
//  ZStackView.swift
//  113_ZStackView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct ZStackView: View {
  var body: some View {
    ZStack {                                    // first = back, last = front
      Color.blue.frame(width: 160, height: 160)       // back layer
      Color.green.frame(width: 110, height: 110)      // middle layer
      Color.orange.frame(width: 60, height: 60)       // front layer
      Text("ZStack")                                  // on top of everything
        .font(.caption.bold())
        .foregroundStyle(.white)
    }
  }
}

#Preview { ZStackView() }

// Output: a blue square, with a smaller green square on it, then an orange square,
// and the word "ZStack" in the center. All layers share the same center.
