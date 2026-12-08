//
//  ImageClippingDemo.swift
//  076_ImageClippingDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI

struct ImageClippingDemo: View {
  var body: some View {
    ScrollView {
      VStack(spacing: 24) {

        // 1. A round avatar with a white border and a shadow
        Image("profile")
          .resizable()
          .scaledToFill()
          .frame(width: 100, height: 100)               // a SQUARE box makes a true circle
          .clipShape(Circle())
          .overlay(Circle().stroke(Color.white, lineWidth: 4))   // border: same shape
          .shadow(radius: 6)                            // shadow AFTER clipping

        // 2. A card with rounded corners
        Image("sunset")
          .resizable()
          .scaledToFill()
          .frame(width: 260, height: 140)
          .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

        // 3. A pill-shaped banner
        Image("sunset")
          .resizable()
          .scaledToFill()
          .frame(width: 260, height: 60)
          .clipShape(Capsule())

        // 4. Different radius for each corner (iOS 16.4+)
        Image("sunset")
          .resizable()
          .scaledToFill()
          .frame(width: 260, height: 110)
          .clipShape(UnevenRoundedRectangle(topLeadingRadius: 36,
                                            bottomLeadingRadius: 4,
                                            bottomTrailingRadius: 36,
                                            topTrailingRadius: 4))

        // 5. A fade-out edge with a mask (black = visible, clear = hidden)
        Image("sunset")
          .resizable()
          .scaledToFill()
          .frame(width: 260, height: 140)
          .mask(LinearGradient(colors: [.black, .clear], startPoint: .top, endPoint: .bottom))
      }
      .padding()
    }
  }
}

#Preview { ImageClippingDemo() }

// Output (canvas):
//   ( round profile photo with a white ring and soft shadow )
//   [ photo with rounded corners ]
//   ( photo cut as a long pill )
//   [ photo with big rounded corners on two sides and tiny ones on the others ]
//   [ photo that slowly fades away towards the bottom ]
