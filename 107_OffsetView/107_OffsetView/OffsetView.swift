//
//  OffsetView.swift
//  107_OffsetView
//
//  Created by Nav on 10/12/26.
//
import SwiftUI

struct OffsetView: View {
  var body: some View {
    ZStack {
      Circle()                                    // the base
        .fill(Color.blue)
        .frame(width: 100, height: 100)

      Circle()                                    // a small "badge" moved to the top right
        .fill(Color.red)
        .frame(width: 30, height: 30)
        .offset(x: 38, y: -38)
    }
  }
}

#Preview { OffsetView() }

// Output: a big blue circle with a small red circle on its top right edge.
