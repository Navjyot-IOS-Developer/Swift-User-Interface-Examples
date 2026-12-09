//
//  LabelDemo.swift
//  086_LabelDemo
//
//  Created by Nav on 09/12/26.
//
import SwiftUI

// A custom label style: the icon sits on a colored rounded square (Settings app look)
struct BadgeLabelStyle: LabelStyle {
  let color: Color

  func makeBody(configuration: Configuration) -> some View {
    HStack(spacing: 12) {
      configuration.icon                                  // the icon part
        .foregroundStyle(.white)
        .frame(width: 32, height: 32)
        .background(color.gradient, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
      configuration.title                                 // the text part
    }
  }
}

struct LabelDemo: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 18) {

      Label("Favorites", systemImage: "heart.fill")                         // icon + text
      Label("Icon only", systemImage: "heart.fill").labelStyle(.iconOnly)    // just the icon
      Label("Title only", systemImage: "heart.fill").labelStyle(.titleOnly)  // just the text

      // Your own icon view and title view
      Label {
        Text("Custom icon").font(.headline)
      } icon: {
        Image(systemName: "bolt.fill")
          .foregroundStyle(.white)
          .padding(6)
          .background(Color.orange, in: Circle())
      }

      // The custom style from above
      Label("Settings", systemImage: "gearshape.fill")
        .labelStyle(BadgeLabelStyle(color: .blue))

      // Labels in buttons
      Button {
        print("Added")
      } label: {
        Label("Add to cart", systemImage: "cart.badge.plus")
      }
      .buttonStyle(.borderedProminent)
    }
    .padding()
  }
}

#Preview { LabelDemo() }

// Output (canvas):
//   ♥ Favorites
//   ♥                       <- icon only
//   Title only
//   (⚡ orange circle) Custom icon
//   [blue square with gear] Settings
//   [ 🛒 Add to cart ]       <- filled button with icon and text
