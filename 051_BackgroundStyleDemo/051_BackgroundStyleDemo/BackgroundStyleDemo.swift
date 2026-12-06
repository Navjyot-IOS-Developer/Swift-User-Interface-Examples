//
//  BackgroundStyleDemo.swift
//  051_BackgroundStyleDemo
//
//  Created by Nav on 06/12/26.
//

import SwiftUI

struct BackgroundStyleDemo: View {
    var body: some View {
      VStack(spacing: 24) {

        // 1. Background is the normal system .background
        Text("Normal background")
          .padding()
          .background(.background, in: RoundedRectangle(cornerRadius: 12))
          .shadow(radius: 3)

        // 2. backgroundSTyle changes what .background means for everything inside
        VStack(spacing: 12) {
          Text("Card A")
            .padding()
            .background(.background, in: RoundedRectangle(cornerRadius: 12))
          Text("Card B")
            .padding()
            .background(.background, in: RoundedRectangle(cornerRadius: 12))
        }
        .padding()
        .backgroundStyle(Color.yellow.opacity(0.5))

        // 3. It accepts any style, such as a gradient
        Text("Gradient card")
          .padding()
          .background(.background, in: Capsule())
          .backgroundStyle(
            LinearGradient(colors: [.mint, .cyan],
                           startPoint: .leading,
                           endPoint: .trailing))
      }
      .padding()
      .frame(maxWidth: .infinity, maxHeight: .infinity)
      .background(Color(.systemGray6))

      
    }
}

#Preview {
    BackgroundStyleDemo()
}
