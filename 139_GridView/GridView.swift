//
//  GridView.swift
//  139_GridView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct GridView: View {
    var body: some View {
      Grid(alignment: .leading, horizontalSpacing: 24, verticalSpacing: 10) {
        GridRow {
          Text("Item").bold()
          Text("Qty").bold()
          Text("Price").bold()
        }
        Divider()

        GridRow {
          Text("pen")
          Text("4")
          Text("$10.00")
        }
        GridRow {
          Text("Notebook")
          Text("2")
          Text("$12.00")
        }
        GridRow {
          Text("BackPack")
          Text("1")
          Text("$45.00")
        }
      }
      .padding()
    }
}

#Preview {
    GridView()
}
