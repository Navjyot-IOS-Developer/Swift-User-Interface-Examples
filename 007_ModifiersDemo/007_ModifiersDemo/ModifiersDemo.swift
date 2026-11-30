import SwiftUI

struct ModifiersDemo: View {
  var body: some View {
    VStack(spacing: 24) {

      // 1. Many modifiers on one view, one on each line
      Text("Styled text")
        .font(.title2)                                   // size
        .fontWeight(.semibold)                           // thickness
        .foregroundStyle(.white)                         // text color
        .padding()                                       // space inside
        .background(Color.indigo)                        // color behind
        .clipShape(RoundedRectangle(cornerRadius: 12))   // round the corners
        .shadow(radius: 4)                               // soft shadow

      // 2. A modifier on a CONTAINER passes down to all children
      VStack(spacing: 4) {
        Text("One")
        Text("Two")
        Text("Three").font(.largeTitle)    // this one overrides the container's font
      }
      .font(.headline)                       // applies to One and Two
      .foregroundStyle(.green)               // applies to all three

      // 3. Behavior modifiers
      Text("Tap me")
        .onTapGesture { print("Text tapped") }
        .onAppear { print("Screen shown") }
    }
    .padding()
  }
}

#Preview { ModifiersDemo() }

