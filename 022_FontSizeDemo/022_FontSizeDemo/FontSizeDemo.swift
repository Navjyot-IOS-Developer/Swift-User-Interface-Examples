//
//  FontSizeDemo.swift
//  022_FontSizeDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct FontSizeDemo: View {

  // @ScaleMetric: a number that scales with the users text size setting
  @ScaledMetric(relativeTo: .title) private var scaledSize = 40
    var body: some View {
      VStack(spacing: 40) {

        // 1. Fixed size: always 40 points
        Text("Fixed 40")
          .font(.system(size: 40))

        // 2. Fixed size with weight
        Text("Fixed 40 bold")
          .font(.system(size: 40, weight: .bold))

        // 3. Scaled size: starts at 40 and grows if the user choose bigger
        Text("Scaled 40")
          .font(.system(size: scaledSize))

        // 4 Best default: a text style
        Text("Text style title")
          .font(.title)
      }
      .padding()
    }
}

#Preview {
    FontSizeDemo()
}
