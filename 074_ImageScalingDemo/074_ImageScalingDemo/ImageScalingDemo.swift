//
//  ImageScalingDemo.swift
//  074_ImageScalingDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI

struct ImageScalingDemo: View {
  var body: some View {
    ScrollView {
      VStack(spacing: 24) {

        // 1. FIT: the whole picture is visible, empty space may appear
        label("scaledToFit")
        Image("sunset")
          .resizable()
          .scaledToFit()
          .frame(width: 200, height: 120)
          .border(Color.red)                  // the red line shows the box

        // 2. FILL + clipped: the box is full, the extra part is cut away (recommended way)
        label("scaledToFill + clipped")
        Image("sunset")
          .resizable()
          .scaledToFill()
          .frame(width: 200, height: 120)
          .clipped()                          // cut away what sticks out
          .border(Color.red)

        // 3. FILL without clipped: the picture sticks out of the box! (a common bug)
        label("scaledToFill WITHOUT clipped")
        Image("sunset")
          .resizable()
          .scaledToFill()
          .frame(width: 200, height: 120)
          .border(Color.red)

        // 4. The same two modes written as aspectRatio(contentMode:)
        label("aspectRatio(contentMode: .fit)")
        Image("sunset")
          .resizable()
          .aspectRatio(contentMode: .fit)     // = scaledToFit()
          .frame(width: 200, height: 120)
          .border(Color.red)
      }
      .padding()
    }
  }

  private func label(_ text: String) -> some View {
    Text(text).font(.caption).foregroundStyle(.secondary)
  }
}

#Preview { ImageScalingDemo() }

// Output (canvas, with a photo that is not the same shape as 200 x 120):
//   1: the whole photo, smaller, inside the red box. Empty space on two sides.
//   2: the red box is completely full. The edges of the photo are cut away.
//   3: the red box is the same, but the photo spills out over it on two sides.
//   4: looks the same as 1.
