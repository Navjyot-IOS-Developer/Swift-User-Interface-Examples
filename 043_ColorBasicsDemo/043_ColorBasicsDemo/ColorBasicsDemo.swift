//
//  ColorBasicsDemo.swift
//  043_ColorBasicsDemo
//
//  Created by Nav on 04/12/26.
//

import SwiftUI

struct ColorBasicsDemo: View {
    var body: some View {
      VStack(spacing: 16) {

        // 1. Color is a View: It fills all the space it is given
        Color.blue
          .frame(height: 60)

        // 2. Color is a view with rounded corners
        Color.orange
          .frame(width: 120, height: 60)
          .clipShape(RoundedRectangle(cornerRadius: 12))

        // 3. Color is a Style: it colors text and icons
        Text("Colored text")
          .foregroundStyle(Color.red)

        // 4. Color Behind another view
        Text("With background")
          .padding()
          .background(Color.green)

        // 5. Color fills a shape
        Circle()
          .fill(Color.purple)
          .frame(width: 60, height: 60)

      }
      .padding()

    }
}

#Preview {
    ColorBasicsDemo()
}
