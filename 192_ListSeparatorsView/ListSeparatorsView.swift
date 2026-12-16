//
//  ListSeparatorsView.swift
//  192_ListSeparatorsView
//
//  Created by Nav on 16/12/26.
//
import SwiftUI

struct ListSeparatorsView: View {
  var body: some View {
    List {
      Text("Normal row")                                         // the default line

      Text("No separator")
        .listRowSeparator(.hidden)                            // hide the line under this row

      Text("Red separator")
        .listRowSeparatorTint(.red)                           // color the line under this row

      Text("Hidden above only")
        .listRowSeparator(.hidden, edges: .top)               // hide only the line above

      Text("Last row")
    }
    .listStyle(.plain)
  }
}

#Preview { ListSeparatorsView() }

// Output: rows with lines between them, except where hidden:
//   Normal row
//   -----------
//   No separator                     <- no line under it
//   Red separator
//   ----------- (red)
//   Hidden above only                <- the red line above stays, the line above it is hidden
//   Last row
