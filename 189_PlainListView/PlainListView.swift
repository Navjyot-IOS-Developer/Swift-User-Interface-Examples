//
//  PlainListView.swift
//  189_PlainListView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct PlainListView: View {
  var body: some View {
    List {
      Text("Row one")
      Text("Row two")
      Text("Row three")
    }
    .listStyle(.plain)                    // edge-to-edge rows on a white background
  }
}

struct InsetGroupedListView: View {
  var body: some View {
    List {
      Text("Row one")
      Text("Row two")
      Text("Row three")
    }
    .listStyle(.insetGrouped)             // rounded group on a grey background
  }
}

#Preview("Plain") { PlainListView() }
#Preview("Inset grouped") { InsetGroupedListView() }

// Output:
//   Plain:         three rows from edge to edge, white background
//   Inset grouped: the same three rows inside one white rounded card on a light grey page
