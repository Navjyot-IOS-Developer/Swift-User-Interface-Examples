//
//  NavigationAppearanceView.swift
//  222. Navigation Bar Appearance
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct NavigationAppearanceView: View {
  var body: some View {
    NavigationStack {
      List(1...20, id: \.self) { number in
        Text("Row \(number)")
      }
      .navigationTitle("Styled bar")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(Color.indigo, for: .navigationBar)      // the bar color
      .toolbarBackground(.visible, for: .navigationBar)          // always show it (not see-through)
      .toolbarColorScheme(.dark, for: .navigationBar)            // white title and buttons
    }
  }
}

#Preview { NavigationAppearanceView() }

// Output: an indigo bar with a white "Styled bar" title, above a list of rows.
// Scroll the list: the bar stays indigo and does not turn transparent.
