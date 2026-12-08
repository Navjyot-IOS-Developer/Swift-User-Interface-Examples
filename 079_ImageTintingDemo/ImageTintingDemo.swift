//
//  ImageTintingDemo.swift
//  079_ImageTintingDemo
//
//  Created by Nav on 08/12/26.
//
import SwiftUI

struct ImageTintingDemo: View {
  @State private var isDisabled = false

  // The same photo, small, used in every example
  private var photo: some View {
    Image("sunset")
      .resizable()
      .scaledToFill()
      .frame(width: 140, height: 90)
      .clipShape(RoundedRectangle(cornerRadius: 12))
  }

  // A small helper: a title above a view
  private func variant<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
    VStack(spacing: 4) {
      content()
      Text(title).font(.caption2)
    }
  }

  var body: some View {
    ScrollView {
      VStack(spacing: 22) {

        // 1. Tint icons with foregroundStyle
        HStack(spacing: 24) {
          Image(systemName: "star.fill").foregroundStyle(.yellow)
          Image(systemName: "star.fill").foregroundStyle(.pink)
          Image(systemName: "star.fill").foregroundStyle(.gray)
        }
        .font(.largeTitle)

        // 2. Photo adjustments
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 140))], spacing: 14) {
          variant("original") { photo }
          variant("grayscale(1)") { photo.grayscale(1) }
          variant("saturation(0.3)") { photo.saturation(0.3) }
          variant("saturation(1.8)") { photo.saturation(1.8) }
          variant("brightness(0.25)") { photo.brightness(0.25) }
          variant("contrast(1.6)") { photo.contrast(1.6) }
          variant("hueRotation(90)") { photo.hueRotation(.degrees(90)) }
          variant("colorInvert()") { photo.colorInvert() }
          variant("blur(4)") { photo.blur(radius: 4) }
          variant("colorMultiply(.orange)") { photo.colorMultiply(.orange) }
        }

        // 3. A color overlay with a blend mode (a warm tinted photo)
        variant("overlay + multiply") {
          photo.overlay { Color.blue.opacity(0.5).blendMode(.multiply) }
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }

        // 4. Real use: a disabled look driven by one Bool
        Toggle("Disabled", isOn: $isDisabled)
          .padding(.horizontal)
        photo
          .grayscale(isDisabled ? 1 : 0)
          .opacity(isDisabled ? 0.5 : 1)
          .animation(.easeInOut, value: isDisabled)
      }
      .padding()
    }
  }
}

#Preview { ImageTintingDemo() }

// Output (canvas):
//   ★ yellow   ★ pink   ★ grey
//   A grid of the same photo: normal, black and white, washed out, super colorful, brighter,
//   high contrast, colors rotated (the sky may turn green), inverted colors, blurred,
//   and warm orange tinted.
//   A blue tinted photo.
//   [Disabled toggle]  -> the last photo turns grey and fades.
