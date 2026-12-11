//
//  PostCardView.swift
//  120_PostCardView
//
//  Created by Nav on 11/12/26.
//
import SwiftUI

struct PostCardView: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 12) {                   // the whole card: a column

      // 1. Header: a row
      HStack(spacing: 10) {
        Circle().fill(Color.indigo).frame(width: 40, height: 40)
        VStack(alignment: .leading, spacing: 2) {            // name above time: a column
          Text("Nav").font(.headline)
          Text("2 hours ago").font(.caption).foregroundStyle(.secondary)
        }
        Spacer()                                             // pushes the dots to the right
        Image(systemName: "ellipsis")
      }

      // 2. Photo area: layers
      ZStack(alignment: .bottomLeading) {
        RoundedRectangle(cornerRadius: 16)
          .fill(LinearGradient(colors: [.orange, .pink],
                               startPoint: .topLeading, endPoint: .bottomTrailing))
        Text("Sunset in Goa")
          .font(.title3.bold())
          .foregroundStyle(.white)
          .padding()
      }
      .frame(height: 200)

      // 3. Action icons: a row with a Spacer in the middle
      HStack(spacing: 18) {
        Image(systemName: "heart")
        Image(systemName: "bubble.right")
        Image(systemName: "paperplane")
        Spacer()
        Image(systemName: "bookmark")
      }
      .font(.title3)

      // 4. Texts
      Text("128 likes").font(.subheadline.bold())
      Text("Learning SwiftUI stacks, one layout at a time.").font(.subheadline)
    }
    .padding()
  }
}

#Preview { PostCardView() }

// Output:
//   (purple circle) Nav                                 ...
//                   2 hours ago
//   +-----------------------------------------+
//   |                                         |
//   |          orange to pink gradient        |
//   | Sunset in Goa                           |
//   +-----------------------------------------+
//   ♡  💬  ➤                                 🔖
//   128 likes
//   Learning SwiftUI stacks, one layout at a time.
