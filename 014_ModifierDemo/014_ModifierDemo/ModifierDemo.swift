import SwiftUI

// 1. The modifier: describes how to change ANY view that it is applied to
struct CardModifier: ViewModifier {
  var color: Color = .white                       // a parameter with a default

  func body(content: Content) -> some View {      // 'content' is the view being styled
    content
      .padding()
      .background(color, in: RoundedRectangle(cornerRadius: 14))
      .shadow(color: .black.opacity(0.15), radius: 6, y: 3)
  }
}

// 2. An easy way to use it: .cardStyle()
extension View {
  func cardStyle(color: Color = .white) -> some View {
    modifier(CardModifier(color: color))
  }
}

// 3. A modifier that adds a red badge with a number
struct NotificationBadge: ViewModifier {
  let count: Int

  func body(content: Content) -> some View {
    content.overlay(alignment: .topTrailing) {   // draw on top, in the top right corner
      if count > 0 {
        Text("\(count)")
          .font(.caption2.bold())
          .foregroundStyle(.white)
          .padding(5)
          .background(Color.red, in: Circle())
          .offset(x: 8, y: -8)
      }
    }
  }
}

extension View {
  func notificationBadge(_ count: Int) -> some View {
    modifier(NotificationBadge(count: count))
  }
}

// 4. A modifier that keeps its OWN state: shrinks a little while pressed
struct PressEffect: ViewModifier {
  @State private var isPressed = false            // state lives inside the modifier

  func body(content: Content) -> some View {
    content
      .scaleEffect(isPressed ? 0.95 : 1)
      .animation(.easeOut(duration: 0.15), value: isPressed)
      .simultaneousGesture(
        DragGesture(minimumDistance: 0)
          .onChanged { _ in isPressed = true }    // finger down
          .onEnded { _ in isPressed = false }     // finger up
      )
  }
}

extension View {
  func pressEffect() -> some View { modifier(PressEffect()) }
}

struct ModifierDemo: View {
  var body: some View {
    VStack(spacing: 24) {
      Text("Plain card")
        .cardStyle()                                // one short line

      Text("Mint card")
        .cardStyle(color: Color.mint.opacity(0.4))  // with a parameter

      Image(systemName: "bell.fill")
        .font(.largeTitle)
        .notificationBadge(3)                       // red "3" on the bell

      Text("Press and hold me")
        .cardStyle()
        .pressEffect()                              // shrinks while pressed
    }
    .padding()
  }
}

#Preview { ModifierDemo() }

// Output (canvas):
//   [ Plain card ]            white rounded box with a soft shadow
//   [ Mint card ]             light green rounded box with a shadow
//   🔔④                      bell with a small red circle showing 3
//   [ Press and hold me ]     a card that gets a little smaller while pressed

