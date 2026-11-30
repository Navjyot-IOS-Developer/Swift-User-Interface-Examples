//
//  ModifierOrderDemo.swift
//  008_ModifierOrderDemo
//
//  Created by Nav on 30/11/26.
//

import SwiftUI

struct ModifierOrderDemo: View {
    var body: some View {
      VStack(spacing: 16) {

        // A: padding then background -> the yellow includes the padding (big box)
        Text("A: padding, background")
          .padding()
          .background(Color.yellow)

        // B: background then padding -> yellow only behind the txt, pace is outside
        Text("B: background, padding")
          .background(Color.yellow)
          .padding()

        // C: frame then background -> yellow is 250 wide
        Text("C: frame, background")
          .frame(width: 250)
          .background(Color.yellow)

        // D: background then frame -> yellow only text size, txt centered in 250
        Text("D: background, frame")
          .background(Color.yellow)
          .frame(width: 250)

        // E: Padding then border -> the border is outside the padding
        Text("E: padding, border")
          .padding()
          .border(Color.red, width: 2)

        // F: border then padding -> the border is tight around the text
        Text("F: border, padding")
          .border(Color.red, width: 2)
          .padding()

        // G: clip then shadow -> the shadow is drawn outside the rounded shape
        Text("G: clip, shadow")
          .padding()
          .background(Color.yellow)
          .clipShape(RoundedRectangle(cornerRadius: 12))
          .shadow(radius: 6)

        // H: shadow then clip -> the clip cuts off the shadow (no visible shadow)
        Text("H: shadow, clip")
          .padding()
          .background(Color.yellow)
          .shadow(radius: 6)
          .clipShape(RoundedRectangle(cornerRadius: 12))
      }
    }
}

#Preview {
    ModifierOrderDemo()
}
