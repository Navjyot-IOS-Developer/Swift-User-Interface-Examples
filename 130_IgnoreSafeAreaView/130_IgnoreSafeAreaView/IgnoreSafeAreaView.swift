//
//  IgnoreSafeAreaView.swift
//  130_IgnoreSafeAreaView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct IgnoreSafeAreaView: View {
  var body: some View {
    ZStack {
      LinearGradient(colors: [.indigo, .purple],      // the BACKGROUND goes to every edge
                     startPoint: .top, endPoint: .bottom)
      .ignoresSafeArea()

      Text("Content stays safe")                      // the CONTENT stays inside
        .font(.title.bold())
        .foregroundStyle(.white)
    }
  }
}

// Only one edge: a colored header that reaches the very top of the screen
struct IgnoreTopEdgeView: View {
  var body: some View {
    VStack(spacing: 0) {
      Color.blue
        .frame(height: 80)
        .ignoresSafeArea(edges: .top)               // only the TOP edge is ignored
      Spacer()
    }
  }
}

#Preview("All edges") { IgnoreSafeAreaView() }
#Preview("Top edge only") { IgnoreTopEdgeView() }

// Output:
//   All edges: a purple gradient over the whole screen, white text in the middle
//   Top edge only: a blue bar that starts at the very top (behind the notch), white page below
