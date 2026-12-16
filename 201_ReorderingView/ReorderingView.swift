//
//  ReorderingView.swift
//  201_ReorderingView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct ReorderingView: View {
  @State private var items = ["Welcome", "Pen", "Notebook", "Backpack", "Mug"]

  var body: some View {
    NavigationStack {
      List {
        ForEach(items, id: \.self) { item in
          Text(item)
            .moveDisabled(item == "Welcome")             // this row has no drag handle
        }
        .onMove { items.move(fromOffsets: $0, toOffset: $1) }
      }
      .navigationTitle("Reorder")
      .toolbar {
        ToolbarItem(placement: .topBarLeading) {            // topBarLeading needs iOS 17
          Button("Sort A-Z") {
            withAnimation { items.sort() }              // sorting by code, with animation
          }
        }
        ToolbarItem(placement: .topBarTrailing) { EditButton() }
      }
    }
  }
}

#Preview { ReorderingView() }

// Output:
//   Tap Edit: every row has a drag handle, except "Welcome".
//   Tap "Sort A-Z": the rows glide into alphabetical order:
//   Backpack / Mug / Notebook / Pen / Welcome
