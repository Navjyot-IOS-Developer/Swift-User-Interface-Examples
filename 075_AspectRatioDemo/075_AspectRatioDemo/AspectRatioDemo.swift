//
//  AspectRatioDemo.swift
//  075_AspectRatioDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI
// A reusable photo box with ANY shape you choose.
// The trick: an invisible box takes the shape, the picture fills it, then we cut the extra
struct RatioPhoto: View {
  let name: String
  let ratio: CGFloat                               // width divided by height
  var body: some View {
    Color.clear
      .aspectRatio(ratio, contentMode: .fit)   // 1. an invisible box with the right shape
      .overlay {
        Image(name)                          // 2. the picture fills that box
          .resizable()
          .scaledToFill()
      }
      .clipped()                               // 3. cut away what sticks out
  }
}
struct AspectRatioDemo: View {
  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 20) {
        Text("16:9 banner (full width)").font(.caption)
        RatioPhoto(name: "sunset", ratio: 16 / 9)
          .clipShape(RoundedRectangle(cornerRadius: 14))
        
        Text("4:3 card").font(.caption)
        RatioPhoto(name: "sunset", ratio: 4 / 3)
          .frame(width: 220)
          .clipShape(RoundedRectangle(cornerRadius: 14))
        HStack(spacing: 16) {
          VStack(alignment: .leading) {
            Text("1:1 square").font(.caption)
            RatioPhoto(name: "profile", ratio: 1)
              .frame(width: 120)
              .clipShape(RoundedRectangle(cornerRadius: 14))
          }
          VStack(alignment: .leading) {
            Text("9:16 story").font(.caption)
            RatioPhoto(name: "sunset", ratio: 9 / 16)
              .frame(width: 90)
              .clipShape(RoundedRectangle(cornerRadius: 14))
          }
        }
        // Careful: aspectRatio(number) on a resizable Image STRETCHES the picture
        Text("Stretched (avoid for photos)").font(.caption)
        Image("sunset")
          .resizable()
          .aspectRatio(1, contentMode: .fit)    // forces a square shape onto the picture
          .frame(width: 100)
      }
      .padding()
    }}}

#Preview { AspectRatioDemo() }

// Output (canvas):
//   [ a wide 16:9 banner as wide as the screen, rounded corners ]
//   [ a 4:3 card, 220 points wide ]
//   [ a square 120 ]   [ a tall thin 9:16 box 90 wide ]
//   [ a square where the photo looks squeezed (stretched) ]
