//
//  NavigationTitleView.swift
//  221. Navigation Title
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct NavigationTitleView: View {
  private let names = ["Priya", "Rahul", "Amit"]

  var body: some View {
    NavigationStack {
      List(names, id: \.self) { name in
        NavigationLink(name) { TitleDetailView(name: name) }
      }
      .navigationTitle("Contacts")                              // 1. fixed text
    }
  }
}

struct TitleDetailView: View {
  let name: String

  var body: some View {
    Text("Chat with \(name)")
      .navigationTitle(name)                                    // 2. a title from data
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .principal) {                  // 3. a title with a second line
          VStack(spacing: 0) {
            Text(name).font(.headline)
            Text("online").font(.caption).foregroundStyle(.green)
          }
        }
      }
  }
}

#Preview { NavigationTitleView() }

// Output:
//   Contacts (big title): Priya / Rahul / Amit.
//   Tap Priya: the bar shows "Priya" with a green "online" under it, and the back button says "Contacts".
