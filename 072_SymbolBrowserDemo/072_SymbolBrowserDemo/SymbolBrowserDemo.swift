//
//  SymbolBrowserDemo.swift
//  072_SymbolBrowserDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI
import UIKit

struct SymbolBrowserDemo: View {
  @State private var search = ""

  // Add the names you use most. You can build this list while you browse the SF Symbols app
  private let names = [
    "house.fill", "magnifyingglass", "heart.fill", "cart.fill", "person.fill",
    "gearshape.fill", "bell.fill", "envelope.fill", "trash.fill", "pencil",
    "camera.fill", "photo.fill", "map.fill", "creditcard.fill", "lock.fill",
    "star.fill", "bookmark.fill", "calendar", "clock.fill", "paperplane.fill"
  ]

  // A computed property: the list filtered by what the user types (Tutorial 03, Topic 26)
  private var filtered: [String] {
    search.isEmpty ? names : names.filter { $0.localizedCaseInsensitiveContains(search) }
  }

  var body: some View {
    VStack {
      TextField("Search symbols (try: heart)", text: $search)
        .textFieldStyle(.roundedBorder)
        .padding()

      ScrollView {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 90))], spacing: 20) {
          ForEach(filtered, id: \.self) { name in
            VStack(spacing: 6) {
              Image(systemName: name)
                .font(.title)
                .foregroundStyle(.blue)
              Text(name)
                .font(.caption2)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            }
          }
        }
        .padding()
      }
    }
  }
}

#Preview { SymbolBrowserDemo() }

// Output (canvas):
//   [ Search symbols (try: heart)          ]
//   🏠      🔍        ♥        🛒       👤
//   house.fill  magnifyingglass  heart.fill  cart.fill  person.fill
//   ... a grid of icons with their names under them
//   Type "heart" and only heart.fill stays on the screen.
