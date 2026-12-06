import SwiftUI

struct RadialGradientDemo: View {
  var body: some View {
    VStack(spacing: 24) {

      // 1. Basic: yellow in the middle, red at the edge
      Circle()
        .fill(RadialGradient(colors: [.yellow, .orange, .red],
                             center: .center,
                             startRadius: 5,
                             endRadius: 80))
        .frame(width: 160, height: 160)

      // 2. A glow behind an icon
      ZStack {
        RadialGradient(colors: [.blue.opacity(0.7), .clear],
                       center: .center,
                       startRadius: 0,
                       endRadius: 90)
        Image(systemName: "bolt.fill")
          .font(.system(size: 50))
          .foregroundStyle(.white)
      }
      .frame(width: 200, height: 200)
      .background(Color.black, in: RoundedRectangle(cornerRadius: 20))

      // 3. A vignette: clear in the middle, dark at the edges
      ZStack {
        Color.indigo
        RadialGradient(colors: [.clear, .black.opacity(0.6)],
                       center: .center,
                       startRadius: 40,
                       endRadius: 180)
        Text("Spotlight")
          .font(.title.bold())
          .foregroundStyle(.white)
      }
      .frame(height: 140)
      .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    .padding()
  }
}

#Preview { RadialGradientDemo() }

