import SwiftUI

// 1. Define your brand colors in ONE place (a static property on Color)
extension Color {
  static let brand = Color(red: 0.20, green: 0.45, blue: 0.95)
  static let brandLight = Color.brand.opacity(0.15)
  static let warning = Color(hue: 0.08, saturation: 0.9, brightness: 1.0)   // HSB: a strong orange
}

// 2. Reusable helper view to display each color box and label
struct ColorSwatch: View {
  let name: String
  let color: Color

  var body: some View {
    VStack(spacing: 6) {
      RoundedRectangle(cornerRadius: 8)
        .fill(color)
        .frame(width: 48, height: 48)
        .overlay(
          RoundedRectangle(cornerRadius: 8)
            .stroke(.gray.opacity(0.3), lineWidth: 1)
        )
      Text(name)
        .font(.caption2)
        .foregroundStyle(.secondary)
    }
  }
}

// 3. Main Demo View
struct CustomColorsDemo: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 20) {

      Text("Brand colors")
        .font(.headline)
      HStack(spacing: 12) {
        ColorSwatch(name: "brand", color: .brand)
        ColorSwatch(name: "brandLight", color: .brandLight)
        ColorSwatch(name: "warning", color: .warning)
      }

      // HSB: Hue (color wheel, 0 to 1), Saturation (strength), Brightness
      Text("HSB: only the hue changes")
        .font(.headline)
      HStack(spacing: 8) {
        ForEach(0..<6, id: \.self) { i in
          ColorSwatch(
            name: "\(i * 60)°",
            color: Color(hue: Double(i) / 6, saturation: 0.8, brightness: 0.95)
          )
        }
      }

      // White level: 0 is black, 1 is white. Good for greys
      Text("Greys with Color(white:)")
        .font(.headline)
      HStack(spacing: 12) {
        ColorSwatch(name: "0.2", color: Color(white: 0.2))
        ColorSwatch(name: "0.5", color: Color(white: 0.5))
        ColorSwatch(name: "0.8", color: Color(white: 0.8))
      }

      // Use the brand colors on a real button
      Button {
        print("Buy now tapped")
      } label: {
        Text("Buy now")
          .bold()
          .foregroundStyle(.white)
          .padding(.horizontal, 24)
          .padding(.vertical, 12)
          .background(Color.brand, in: Capsule())
      }
    }
    .padding()
  }
}

#Preview {
  CustomColorsDemo()
}

