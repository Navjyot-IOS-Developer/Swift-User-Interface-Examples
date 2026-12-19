//
//  NavigationBarView.swift
//  217. Navigation Bar
//
//  Created by Nav on 19/12/26.
//

import SwiftUI

struct NavigationBarView: View {
  var body: some View {
    NavigationStack {
      List(1...5, id: \.self) { number in
        NavigationLink("Item \(number)") { BarDetailView(number: number) }
      }
      .navigationTitle("Items")
      .navigationBarTitleDisplayMode(.large)                  // a big title that shrinks on scroll
    }
  }
}

struct BarDetailView: View {
  let number: Int

  var body: some View {
    NavigationLink("Open full screen") { FullScreenBarView() }
      .navigationTitle("Item \(number)")
      .navigationBarTitleDisplayMode(.inline)                 // a small title in the middle
  }
}

struct FullScreenBarView: View {
  var body: some View {
    Color.black
      .ignoresSafeArea()
      .overlay(Text("No navigation bar here").foregroundStyle(.white))
      .toolbar(.hidden, for: .navigationBar)                  // hide the bar on this screen
  }
}

#Preview { NavigationBarView() }

// Output:
//   Items (a big title on the left) with five rows.
//   Tap Item 3: the title is small and centered: "Item 3" with a back button.
//   Tap Open full screen: a black screen with no bar. Swipe from the left edge to go back.
