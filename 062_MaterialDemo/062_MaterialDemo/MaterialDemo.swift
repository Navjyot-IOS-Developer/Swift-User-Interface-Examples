import SwiftUI

// A small model so ForEach can list every material
struct MaterialItem: Identifiable {
  let id = UUID()
  let name: String
  let material: Material
}

struct MaterialDemo: View {
  private let items = [
    MaterialItem(name: "ultraThinMaterial", material: .ultraThinMaterial),
    MaterialItem(name: "thinMaterial", material: .thinMaterial),
    MaterialItem(name: "regularMaterial", material: .regularMaterial),
    MaterialItem(name: "thickMaterial", material: .thickMaterial),
    MaterialItem(name: "ultraThickMaterial", material: .ultraThickMaterial),
    MaterialItem(name: "bar", material: .bar)
  ]

  var body: some View {
    ZStack {
      // Something colorful BEHIND the materials, or you cannot see the blur
      LinearGradient(colors: [.blue, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
        .ignoresSafeArea()
      Circle().fill(Color.yellow).frame(width: 140, height: 140).offset(x: -90, y: -180)
      Circle().fill(Color.mint).frame(width: 120, height: 120).offset(x: 110, y: 150)

      VStack(spacing: 12) {
        ForEach(items) { item in
          Text(item.name)
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(item.material, in: RoundedRectangle(cornerRadius: 16))
        }

        // Real use: a floating info card with vibrant secondary text
        VStack(alignment: .leading, spacing: 4) {
          Text("Now Playing").font(.headline)
          Text("Artist name").foregroundStyle(.secondary)   // secondary becomes "vibrant"
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
      }
      .padding()
    }
  }
}

#Preview { MaterialDemo() }

// Output (canvas):
//   A purple-pink-blue background with a yellow and a mint circle.
//   Six frosted rows, from most see-through (top) to almost solid (bottom).
//   Where a row crosses a circle you see the circle's color softly blurred.
//   At the bottom: a frosted "Now Playing" card with grey-ish "Artist name".

