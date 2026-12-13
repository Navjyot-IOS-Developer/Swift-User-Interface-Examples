//
//  MenuView.swift
//  160_MenuView
//
//  Created by Nav on 13/12/26.
//

import SwiftUI

struct MenuView: View {
  @State private var choice = "Nothing chosen"

  var body: some View {
    VStack(spacing: 28) {
      Text(choice).font(.headline)

      Menu("Sort by") {                                      // a text button that opens a menu
        Button("Name") { choice = "Sorted by name" }
        Button("Price") { choice = "Sorted by price" }
        Divider()                                           // a thin line between groups
        Menu("More") {                                      // a sub-menu
          Button("Newest") { choice = "Sorted by newest" }
        }
        Button("Reset", role: .destructive) { choice = "Reset" }   // shown in red
      }

      Menu {                                                  // an icon button that opens a menu
        Button { choice = "Edit" } label: { Label("Edit", systemImage: "pencil") }
        Button { choice = "Share" } label: { Label("Share", systemImage: "square.and.arrow.up") }
      } label: {
        Image(systemName: "ellipsis.circle").font(.title)
      }
    }
  }
}

#Preview { MenuView() }

// Output:
//   Nothing chosen
//   Sort by           <- tap: Name, Price, a line, More >, Reset (red)
//   (…)               <- tap: Edit and Share with icons
//   Choosing an item changes the text at the top.
