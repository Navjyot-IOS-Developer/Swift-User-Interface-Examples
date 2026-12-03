import SwiftUI

struct DynamicTypeDemo: View {
  // Read the user's current text size from the environment
  @Environment(\.dynamicTypeSize) private var typeSize

  // A number that grows together with the text (for icons and spacing)
  @ScaledMetric(relativeTo: .body) private var iconSize = 28

  var body: some View {
    // When the text size is very large (accessibility sizes),
    // stack the icon above the text instead of beside it.
    let layout = typeSize.isAccessibilitySize
    ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
    : AnyLayout(HStackLayout(spacing: 12))

    VStack(alignment: .leading, spacing: 24) {
      Text("Text styles scale by themselves")
        .font(.headline)                              // scales

      Text("A fixed size does NOT scale")
        .font(.system(size: 17))                      // stays 17 always

      layout {                                          // HStack or VStack, chosen above
        Image(systemName: "bell.fill")
          .font(.system(size: iconSize))            // icon grows with the text
          .foregroundStyle(.orange)
        Text("Notifications are turned on for this account.")
      }

      // Limit growth for text that would break the design if it got too big
      Text("This text stops growing at xxxLarge")
        .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
    }
    .padding()
  }
}

// Two previews: normal size and a very large accessibility size
#Preview("Default size") {
  DynamicTypeDemo()
}

#Preview("Accessibility 3") {
  DynamicTypeDemo()
    .environment(\.dynamicTypeSize, .accessibility3)
}

