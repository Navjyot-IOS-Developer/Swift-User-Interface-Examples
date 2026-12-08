import SwiftUI
struct RenderingModesDemo: View {
  var body: some View {
    VStack(spacing: 28) {
      // PART A: normal images (use a PNG with a transparent background named "logo")
      HStack(spacing: 30) {
        VStack {
          Image("logo")
            .renderingMode(.original)            // real colors
            .resizable().scaledToFit().frame(width: 70, height: 70)
          Text("original").font(.caption)
        }
        VStack {
          Image("logo")
            .renderingMode(.template)            // only the shape is used
            .resizable().scaledToFit().frame(width: 70, height: 70)
            .foregroundStyle(.purple)            // ...and we paint it purple
          Text("template").font(.caption)
        }
      }
      // PART B: SF Symbols have four rendering modes
      HStack(spacing: 22) {
        symbolBox("monochrome") {
          Image(systemName: "cloud.sun.rain.fill")
            .symbolRenderingMode(.monochrome)    // one color for everything
            .foregroundStyle(.blue)
        }
        symbolBox("hierarchical") {
          Image(systemName: "cloud.sun.rain.fill")
            .symbolRenderingMode(.hierarchical)  // one color in 3 strengths
            .foregroundStyle(.blue)
        }
        symbolBox("palette") {
          Image(systemName: "cloud.sun.rain.fill")
            .symbolRenderingMode(.palette)       // you choose a color per layer
            .foregroundStyle(.gray, .yellow, .blue)
        }
        symbolBox("multicolor") {
          Image(systemName: "cloud.sun.rain.fill")
            .symbolRenderingMode(.multicolor)    // Apple's own colors
        }
      }
    }
    .padding()
  }
  // A small helper: an icon with its name under it
  private func symbolBox<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
    VStack(spacing: 6) {
      content().font(.system(size: 40))
      Text(title).font(.caption2)
    }}}

#Preview { RenderingModesDemo() }
