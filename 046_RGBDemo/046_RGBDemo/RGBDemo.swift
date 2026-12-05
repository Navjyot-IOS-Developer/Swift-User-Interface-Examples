import SwiftUI

// Helper: write colors the way designers do, with 0 to 255 numbers
extension Color {
  init(r: Int, g: Int, b: Int, opacity: Double = 1) {
    self.init(red: Double(r) / 255,
              green: Double(g) / 255,
              blue: Double(b) / 255,
              opacity: opacity)
  }
}

// Missing custom view added here
struct ColorSwatch: View {
  let name: String
  let color: Color

  var body: some View {
    VStack(spacing: 6) {
      RoundedRectangle(cornerRadius: 12)
        .fill(color)
        .frame(height: 55)
        .overlay(
          RoundedRectangle(cornerRadius: 12)
            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )

      Text(name)
        .font(.caption2)
        .multilineTextAlignment(.center)
    }
  }
}

struct RGBDemo: View {
  // The three amounts the user can change
  @State private var red = 0.20
  @State private var green = 0.47
  @State private var blue = 0.96

  var body: some View {
    VStack(spacing: 16) {

      // 1. Basic RGB with values from 0 to 1
      HStack {
        ColorSwatch(name: "red 1,0,0", color: Color(red: 1, green: 0, blue: 0))
        ColorSwatch(name: "green 0,1,0", color: Color(red: 0, green: 1, blue: 0))
        ColorSwatch(name: "blue 0,0,1", color: Color(red: 0, green: 0, blue: 1))
        ColorSwatch(name: "yellow 1,1,0", color: Color(red: 1, green: 1, blue: 0))
      }

      // 2. Designer numbers (0 to 255) with our helper
      ColorSwatch(name: "52, 120, 246", color: Color(r: 52, g: 120, b: 246))
        .frame(width: 140)

      // 3. A color mixer: move the sliders and watch the color change
      RoundedRectangle(cornerRadius: 16)
        .fill(Color(red: red, green: green, blue: blue))
        .frame(height: 100)

      Slider(value: $red)
      Slider(value: $green)
      Slider(value: $blue)

      Text("RGB: \(Int(red * 255)), \(Int(green * 255)), \(Int(blue * 255))")
        .font(.system(.body, design: .monospaced))

      // 4. Wider color space on modern iPhones (more vivid colors)
      ColorSwatch(name: "Display P3 red", color: Color(.displayP3, red: 1, green: 0, blue: 0))
        .frame(width: 140)
    }
    .padding()
  }
}

#Preview { RGBDemo() }

