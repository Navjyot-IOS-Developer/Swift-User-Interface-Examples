//
//  ListSelectionView.swift
//  196_ListSelectionView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct ListSelectionView: View {
  private let fruits = ["Apple", "Banana", "Mango", "Orange"]
  @State private var selected = Set<String>()                // many selected rows

  var body: some View {
    NavigationStack {
      List(fruits, id: \.self, selection: $selected) { fruit in
        Text(fruit)
      }
      .navigationTitle("Selected: \(selected.count)")       // shows the count
      .toolbar { EditButton() }                            // selection happens in edit mode
    }
  }
}

#Preview { ListSelectionView() }

// Output:
//   Title "Selected: 0" and an Edit button.
//   Tap Edit: round check circles appear. Tap Apple and Mango: both are checked,
//   the title becomes "Selected: 2". Tap Done to leave edit mode.
