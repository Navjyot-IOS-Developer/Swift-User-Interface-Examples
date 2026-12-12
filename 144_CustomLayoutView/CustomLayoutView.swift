
import SwiftUI
// A layout that places children in a row and moves to the next row when full (wrapping tags)
struct FlowLayout: Layout {
  var spacing: CGFloat = 8
// QUESTION 1: how big is the whole layout?
  func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
    let maxWidth = proposal.width ?? .infinity
    var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0, usedWidth: CGFloat = 0

    for subview in subviews {
      let size = subview.sizeThatFits(.unspecified)       // the size this child wants
      if x + size.width > maxWidth && x > 0 {             // no room: start a new row
        x = 0
        y += rowHeight + spacing
        rowHeight = 0
      }
      x += size.width + spacing
      rowHeight = max(rowHeight, size.height)
      usedWidth = max(usedWidth, x - spacing)
    }
    return CGSize(width: usedWidth, height: y + rowHeight)
  }
  // QUESTION 2: where does each child go?
  func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
    var x = bounds.minX, y = bounds.minY, rowHeight: CGFloat = 0

    for subview in subviews {
      let size = subview.sizeThatFits(.unspecified)
      if x + size.width > bounds.maxX && x > bounds.minX {
        x = bounds.minX
        y += rowHeight + spacing
        rowHeight = 0
      }
      subview.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
      x += size.width + spacing
      rowHeight = max(rowHeight, size.height)
    }
  }
}
struct CustomLayoutView: View {
  private let tags = ["S", "SwiftUI", "Xcode", "iOS", "Layout", "Animation", "Combine", "Testing", "Design"]

  var body: some View {
    FlowLayout(spacing: 8) {                            // used like any stack
      ForEach(tags, id: \.self) { tag in
        Text(tag)
          .padding(.horizontal, 12).padding(.vertical, 6)
          .background(Color.blue.opacity(0.15), in: Capsule())
      }
    }
    .padding()
  }
}
#Preview { CustomLayoutView() }
