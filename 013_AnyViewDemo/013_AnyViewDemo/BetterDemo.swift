import SwiftUI

// WAY 1 (use rarely): AnyView hides the real type
struct AnyViewDemo: View {
  // One array that holds three different view types
  let mixed: [AnyView] = [
    AnyView(Text("A text")),
    AnyView(Image(systemName: "heart.fill").foregroundStyle(.red)),
    AnyView(Circle().fill(Color.blue).frame(width: 20, height: 20))
  ]

  var body: some View {
    HStack(spacing: 16) {
      ForEach(0..<mixed.count, id: \.self) { index in
        mixed[index]
      }
    }
  }
}

// WAY 2 (better): an enum + switch inside a @ViewBuilder. No type erasure needed
enum ContentKind {
  case text, heart, dot
}

struct BetterDemo: View {
  let kinds: [ContentKind] = [.text, .heart, .dot]

  @ViewBuilder
  private func content(for kind: ContentKind) -> some View {
    switch kind {                          // each case can be a different view type
    case .text:  Text("A text")
    case .heart: Image(systemName: "heart.fill").foregroundStyle(.red)
    case .dot:   Circle().fill(Color.blue).frame(width: 20, height: 20)
    }
  }

  var body: some View {
    HStack(spacing: 16) {
      ForEach(0..<kinds.count, id: \.self) { index in
        content(for: kinds[index])
      }
    }
  }
}

#Preview {
  VStack(spacing: 24) {
    AnyViewDemo()
    BetterDemo()
  }
}

// Output (both rows look the same):
//   A text   ❤   ●
//   A text   ❤   ●

