import SwiftUI

struct ColorSchemeDemo: View {
  // Read the current mode from the environment
  @Environment(\.colorScheme) private var colorScheme

  private var isDark: Bool { colorScheme == .dark }

  var body: some View {
    let modeName = isDark ? "Dark" : "Light"

    VStack(spacing: 24) {

      // 1. Show which mode is active
      Label("Current mode: \(modeName)",
            systemImage: isDark ? "moon.stars.fill" : "sun.max.fill")
      .font(.headline)

      // 2. A card: shadow in light mode, soft border in dark mode
      Text("Smart card")
        .font(.title3.bold())
        .frame(maxWidth: .infinity)
        .padding(30)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
        .overlay(
          RoundedRectangle(cornerRadius: 16)
            .stroke(isDark ? Color.white.opacity(0.15) : Color.clear, lineWidth: 1)
        )
        .shadow(color: isDark ? Color.clear : Color.black.opacity(0.15), radius: 8, y: 4)

      // 3. Other things that often change with the scheme: opacity of overlays
      Circle()
        .fill(Color.blue.opacity(isDark ? 0.35 : 0.15))
        .frame(width: 80, height: 80)
        .overlay(Image(systemName: "star.fill").foregroundStyle(.blue))
    }
    .padding()
  }
}

#Preview("Light") { ColorSchemeDemo().preferredColorScheme(.light) }
#Preview("Dark") { ColorSchemeDemo().preferredColorScheme(.dark) }

// Output (canvas):
//   Light: "Current mode: Light" with a sun icon, a card with a soft shadow, a pale blue circle
//   Dark:  "Current mode: Dark" with a moon icon, a card with a thin light border (no shadow),
//          a stronger blue circle

