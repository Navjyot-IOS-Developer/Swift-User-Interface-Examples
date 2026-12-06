import SwiftUI

enum AppColor {
  // Uses a standard system blue as a quick placeholder
  static let brand = Color.blue
}

struct ColorAssetsDemo: View {
  var body: some View {
    VStack(spacing: 20) {

      Text("Brand title")
        .font(.largeTitle.bold())
        .foregroundStyle(AppColor.brand)

      Text("Brand button")
        .bold()
        .foregroundStyle(.white)
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
        .background(AppColor.brand, in: Capsule())

      Text("Generated symbol")
        .foregroundStyle(AppColor.brand) // Replaced Color(.brandBlue)
    }
    .padding()
  }
}

#Preview("Light") {
  ColorAssetsDemo().preferredColorScheme(.light)
}
#Preview("Dark") {
  ColorAssetsDemo().preferredColorScheme(.dark)
}

