import SwiftUI

// Added the missing ColorSwatch view so the file compiles standalone
struct ColorSwatch: View {
  let name: String
  let color: Color

  var body: some View {
    VStack(spacing: 6) {
      RoundedRectangle(cornerRadius: 8)
        .fill(color)
        .frame(height: 50)
        .overlay(
          RoundedRectangle(cornerRadius: 8)
            .stroke(Color.primary.opacity(0.15), lineWidth: 1)
        )

      Text(name)
        .font(.caption2)
        .monospaced()
        .lineLimit(1)
        .minimumScaleFactor(0.8)
    }
    .frame(maxWidth: .infinity)
  }
}

extension Color {
  /// Make a color from a hex text: "#3478F6", "3478F6" or "#3478F680" (last 2 = opacity)
  init(hex: String) {
    // 1. Keep only letters and numbers (removes # and spaces)
    let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)

    // 2. Turn the hex text into one number (safely checking if it's valid hex)
    var value: UInt64 = 0
    let isValidHex = Scanner(string: cleaned).scanHexInt64(&value)

    // 3. Cut the number into red, green, blue (and opacity)
    let r, g, b, a: Double
    switch (isValidHex, cleaned.count) {
    case (true, 6):                                      // RRGGBB
      r = Double((value >> 16) & 0xFF) / 255
      g = Double((value >> 8) & 0xFF) / 255
      b = Double(value & 0xFF) / 255
      a = 1
    case (true, 8):                                      // RRGGBBAA
      r = Double((value >> 24) & 0xFF) / 255
      g = Double((value >> 16) & 0xFF) / 255
      b = Double((value >> 8) & 0xFF) / 255
      a = Double(value & 0xFF) / 255
    default:                                             // wrong length or invalid chars: use black
      r = 0; g = 0; b = 0; a = 1
    }

    self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
  }
}

struct HexColorDemo: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 16) {

      Text("Hex colors").font(.headline)
      HStack(spacing: 12) {
        ColorSwatch(name: "#3478F6", color: Color(hex: "#3478F6"))     // blue
        ColorSwatch(name: "FF9500", color: Color(hex: "FF9500"))       // orange, no #
        ColorSwatch(name: "#34C759", color: Color(hex: "#34C759"))     // green
        ColorSwatch(name: "#FF000080", color: Color(hex: "#FF000080")) // 50% red
      }

      // A real use: a brand palette written the way the designer sent it
      VStack(spacing: 0) {
        Color(hex: "#1B1F3B").frame(height: 50)      // dark navy
        Color(hex: "#53599A").frame(height: 50)      // soft purple
        Color(hex: "#F7F7FF").frame(height: 50)      // very light
      }
      .clipShape(RoundedRectangle(cornerRadius: 12))
      .overlay(
        RoundedRectangle(cornerRadius: 12)
          .stroke(Color.primary.opacity(0.15), lineWidth: 1)
      )
    }
    .padding()
  }
}

#Preview {
  HexColorDemo()
}

