//
//  FontDesignDemo.swift
//  021_FontDesigntDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct FontDesignDemo: View {
    var body: some View {
      VStack(alignment: .leading, spacing: 10) {

        // Way 1. fontDesign modifier ios 16 keeps the style and changes the look
        Text("Default design").font(.title2)
        Text("Rounded design").font(.title2).fontDesign(.rounded)
        Text("Serif design").font(.title2).fontDesign(.serif)
        Text("Monospaced design").font(.title2).fontDesign(.monospaced)

        // way 2: set design inside the font
        Text("Score 12, 480")
          .font(.system(.largeTitle, design: .rounded, weight: .bold))

        // Numbers that line up: every digit has the same width
        VStack(alignment: .trailing, spacing: 2) {
          Text("1,111").monospacedDigit()
          Text("8,888").monospacedDigit() // same width as the line above
        }
        .font(.title3)
      }
      .padding()
    }
}

#Preview {
    FontDesignDemo()
}
