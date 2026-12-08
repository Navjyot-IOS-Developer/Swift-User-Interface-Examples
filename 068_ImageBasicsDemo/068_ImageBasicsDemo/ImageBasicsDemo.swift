//
//  ImageBasicsDemo.swift
//  068_ImageBasicsDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI
import UIKit

struct ImageBasicsDemo: View {
  var body: some View {
    VStack(spacing: 24) {

      // 1. A picture from your Assets.xcassets (the name must match exactly)
      Image("sunset")
        .resizable()                 // without this, a big photo would overflow the screen
        .scaledToFit()
        .frame(height: 120)

      // 2. A system icon (SF Symbol): built into iOS, no file needed
      Image(systemName: "airplane")
        .font(.system(size: 50))
        .foregroundStyle(.blue)

      // 3. An image made from a UIImage (camera, downloaded data, etc.)
      if let uiImage = UIImage(systemName: "camera.fill") {
        Image(uiImage: uiImage)
          .renderingMode(.template)        // so we can color it
          .resizable()
          .scaledToFit()
          .frame(width: 50, height: 50)
          .foregroundStyle(.orange)
      }
    }
    .padding()
  }
}

#Preview { ImageBasicsDemo() }

// Output (canvas):
//   [ your sunset photo, 120 points tall, not stretched ]
//        ✈  (blue airplane)
//        📷 (orange camera)
