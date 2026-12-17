//
//  EmptyStateView.swift
//  206. Empty States
//
//  Created by Nav on 17/12/26.
//

import SwiftUI

struct EmptyStateView: View {
  @State private var items: [String] = []                        // starts empty

  var body: some View {
    NavigationStack {
      List(items, id: \.self) { item in
        Text(item)
      }
      .overlay {                                              // drawn on top of the empty list
        if items.isEmpty {
          ContentUnavailableView {
            Label("No Items", systemImage: "tray")
          } description: {
            Text("Add your first item to get started.")
          } actions: {
            Button("Add item") { items.append("Item 1") }
              .buttonStyle(.borderedProminent)
          }
        }
      }
      .navigationTitle("My List")
      .toolbar {
        Button("Add") { items.append("Item \(items.count + 1)") }
        Button("Clear") { items.removeAll() }
      }
    }
  }
}

#Preview { EmptyStateView() }

// Output:
//   At the start: a grey tray icon, "No Items", "Add your first item to get started."
//   and a blue [Add item] button in the middle of the screen.
//   Tap it: the message disappears and "Item 1" shows. Tap Clear: the empty state returns.
