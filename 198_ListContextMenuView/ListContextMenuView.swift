//
//  ListContextMenuView.swift
//  198_ListContextMenuView
//
//  Created by Nav on 16/12/26.
//
import SwiftUI

struct ListContextMenuView: View {
  @State private var items = ["Pen", "Notebook", "Backpack"]
  @State private var favorites = Set<String>()
  @State private var message = "Press and hold a row"

  var body: some View {
    VStack {
      Text(message).font(.footnote).foregroundStyle(.secondary).padding(.top)

      List {
        ForEach(items, id: \.self) { item in
          HStack {
            Text(item)
            Spacer()
            if favorites.contains(item) {
              Image(systemName: "heart.fill").foregroundStyle(.red)
            }
          }
          .contextMenu {                                         // the long-press menu
            Button {
              if favorites.contains(item) { favorites.remove(item) }
              else { favorites.insert(item) }
            } label: {
              Label(favorites.contains(item) ? "Unfavorite" : "Favorite",
                    systemImage: "heart")
            }

            Button { message = "Copied \(item)" } label: {
              Label("Copy", systemImage: "doc.on.doc")
            }

            Divider()

            Button(role: .destructive) {
              items.removeAll { $0 == item }
            } label: {
              Label("Delete", systemImage: "trash")
            }
          }
        }
      }
    }
  }
}

#Preview { ListContextMenuView() }

// Output: press and hold a row: a menu with ♡ Favorite, ⧉ Copy and 🗑 Delete (red).
// Favorite puts a red heart at the end of the row. Copy changes the text on top. Delete removes the row.
