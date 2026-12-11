//
//  GridRowView.swift
//  140_GridRowView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct GridRowView: View {
  var body: some View {
    Grid(horizontalSpacing: 30, verticalSpacing: 8) {
      GridRow {
        Text("Order summary")
          .font(.headline)
          .gridCellColumns(2)                    // this cell spans BOTH columns
      }
      GridRow {
        Text("Subtotal")
        Text("$67.00")
          .gridColumnAlignment(.trailing)        // the whole second column is right-aligned
      }
      GridRow {
        Text("Tax")
        Text("$12.06")
      }
      GridRow {
        Text("Total").bold()
        Text("$79.06").bold()
      }
    }
    .padding()
  }
}

#Preview { GridRowView() }

// Output:
//   Order summary              <- one cell as wide as the whole table
//   Subtotal     $67.00
//   Tax          $12.06       <- the numbers line up on their right side
//   Total        $79.06
