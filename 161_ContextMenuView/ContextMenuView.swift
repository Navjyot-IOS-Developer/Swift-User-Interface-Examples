//
//  ContextMenuView.swift
//  161_ContextMenuView
//
//  Created by Nav on 13/12/26.
//
import SwiftUI

struct ContextMenuView: View {
  @State private var isFavorite = false
  @State private var message = "Press and hold the card"

  var body: some View {
    VStack(spacing: 24) {
      Text(message).font(.footnote).foregroundStyle(.secondary)

      Text("Wireless Headphones")
        .font(.headline)
        .padding(30)
        .background(Color.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
        .contextMenu {                                       // appears on a long press
          Button {
            isFavorite.toggle()
            message = isFavorite ? "Added to favorites" : "Removed from favorites"
          } label: {
            Label(isFavorite ? "Unfavorite" : "Favorite",
                  systemImage: isFavorite ? "heart.slash" : "heart")
          }

          Button { message = "Copied" } label: {
            Label("Copy", systemImage: "doc.on.doc")
          }

          Divider()

          Button(role: .destructive) { message = "Deleted" } label: {
            Label("Delete", systemImage: "trash")
          }
        }
    }
  }
}

#Preview { ContextMenuView() }

// Output: a blue card. Press and hold it: the card lifts and a menu appears with
// ♡ Favorite, ⧉ Copy, a line, and 🗑 Delete (red). Each choice changes the text above.
