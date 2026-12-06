import SwiftUI

struct LightModeDemo: View {
  var body: some View {
    VStack(spacing: 24) {

      // 1. Follows whatever the user chose in Settings
      Text("I follow the system")
        .padding()
        .frame(maxWidth: .infinity)
        .background(.background, in: RoundedRectangle(cornerRadius: 14))
        .shadow(radius: 3)

      // 2. A card that must ALWAYS be light, even when the phone is in dark mode
      VStack(alignment: .leading, spacing: 6) {
        Text("Gift Card").font(.headline)
        Text("$50.00").font(.title.bold())
      }
      .padding()
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 14))
      .environment(\.colorScheme, .light)           // everything inside uses LIGHT colors
      .shadow(radius: 3)
    }
    .padding()
    .background(Color.gray.opacity(0.15))
  }
}

#Preview("Light") {
  LightModeDemo().preferredColorScheme(.light)          // force light for the whole preview
}

#Preview("Dark") {
  LightModeDemo().preferredColorScheme(.dark)           // the gift card stays light here
}
