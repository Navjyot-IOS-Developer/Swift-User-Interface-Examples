//
//  DeleteOperationsView.swift
//  199_DeleteOperationsView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct DeleteOperationsView: View {
  @State private var items = ["Pen", "Notebook", "Backpack", "Mug"]

  var body: some View {
    NavigationStack {
      List {
        ForEach(items, id: \.self) { item in
          Text(item)
            .deleteDisabled(item == "Pen")             // this row is protected
        }
        .onDelete { offsets in                              // 'offsets' = the positions to delete
          items.remove(atOffsets: offsets)
        }
      }
      .navigationTitle("Delete rows")
      .toolbar { EditButton() }                               // shows the red minus buttons
    }
  }
}

#Preview { DeleteOperationsView() }

// Output:
//   Swipe a row to the left: a red Delete button. Swipe all the way: the row is deleted.
//   Tap Edit: red minus circles appear. Tap one, then Delete. "Pen" has no minus: it is protected.
