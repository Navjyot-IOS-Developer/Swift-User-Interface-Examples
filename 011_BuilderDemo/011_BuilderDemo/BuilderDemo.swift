import SwiftUI

// 1. A custom container: it accepts ANY views inside { } like VStack does
struct Card<Content: View>: View {
  let title: String
  let content: Content

  // @ViewBuilder here is what allows several views inside the closure
  init(title: String, @ViewBuilder content: () -> Content) {
    self.title = title
    self.content = content()               // run the closure once and keep the result
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(title).font(.headline)
      content                            // the views the caller passed in
    }
    .padding()
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
  }
}

struct BuilderDemo: View {
  let isPremium: Bool

  // 2. @ViewBuilder on a property: if/else may return different view types
  @ViewBuilder
  private var badge: some View {
    if isPremium {
      Label("Premium", systemImage: "crown.fill").foregroundStyle(.orange)
    } else {
      Text("Free plan").foregroundStyle(.secondary)
    }
  }

  var body: some View {
    VStack(spacing: 16) {
      Card(title: "Profile") {           // three different views inside
        Text("Nav")
        Text("iOS Developer")
        badge
      }

      Card(title: "Actions") {           // two buttons inside
        Button("Edit") { }
        Button("Share") { }
      }
    }
    .padding()
  }
}

#Preview { BuilderDemo(isPremium: true) }

// Output (canvas):
//   +---------------------------+
//   | Profile                   |
//   | Nav                       |
//   | iOS Developer             |
//   | 👑 Premium                |
//   +---------------------------+
//   +---------------------------+
//   | Actions                   |
//   | Edit                      |
//   | Share                     |
//   +---------------------------+

