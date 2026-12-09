import SwiftUI
struct ImageAccessibilityDemo: View {
  // An icon size that grows with the user's text size setting
  @ScaledMetric(relativeTo: .body) private var iconSize = 24
  var body: some View {
    VStack(alignment: .leading, spacing: 22) {
      // 1. A MEANINGFUL photo: describe what is in it
      Image("sunset")
        .resizable()
        .scaledToFill()
        .frame(height: 110)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .accessibilityLabel("Orange sunset over the sea")
      // 2. A DECORATIVE picture: VoiceOver should skip it
      Image(decorative: "sunset", bundle: nil)          // 'decorative' = no description
        .resizable()
        .scaledToFill()
        .frame(height: 30)
        .clipped()
      Image(systemName: "sparkles")
        .accessibilityHidden(true)                     // or hide any view like this
      // 3. An icon-only button MUST have a label
      Button {
        print("Deleted")
      } label: {
        Image(systemName: "trash")
          .font(.system(size: iconSize))             // grows with Dynamic Type
      }
      .accessibilityLabel("Delete message")
      .accessibilityHint("Removes this message for good")
      // 4. Icon + text: use Label. VoiceOver reads the text only
      Label("Settings", systemImage: "gearshape.fill")
      // 5. An icon and a number: combine them into ONE sentence
      HStack {
        Image(systemName: "heart.fill").foregroundStyle(.red)
        Text("128")
      }
      .accessibilityElement(children: .combine)
      .accessibilityLabel("128 likes")
      // 6. Photos must not turn negative when the user uses Smart Invert
      Image("profile")
        .resizable()
        .scaledToFill()
        .frame(width: 70, height: 70)
        .clipShape(Circle())
        .accessibilityIgnoresInvertColors()
        .accessibilityLabel("Profile photo of Nav")
    }
    .padding()
  }
}

#Preview { ImageAccessibilityDemo() }

// Output (what VoiceOver says, swiping to the next item each time):
//   "Orange sunset over the sea, image"
//   (the decorative picture and the sparkles are skipped)
//   "Delete message, button. Removes this message for good"
//   "Settings"
//   "128 likes"
//   "Profile photo of Nav, image"
