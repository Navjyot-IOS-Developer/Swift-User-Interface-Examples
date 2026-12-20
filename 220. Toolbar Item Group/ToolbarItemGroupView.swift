//
//  ToolbarItemGroupView.swift
//  220. Toolbar Item Group
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct ToolbarItemGroupView: View {
  var body: some View {
    NavigationStack {
      List(1...12, id: \.self) { number in
        Text("Item \(number)")
      }
      .navigationTitle("Group")
      .toolbar {
        ToolbarItemGroup(placement: .topBarTrailing) {          // two icons together (17)
          Button { } label: { Image(systemName: "magnifyingglass") }
          Button { } label: { Image(systemName: "plus") }
        }

        ToolbarItemGroup(placement: .bottomBar) {               // a whole bottom bar
          Button("Filter") { }
          Spacer()                                            // spacers work in a bottom bar
          Text("12 items").font(.footnote)
          Spacer()
          Button("Sort") { }
        }
      }
    }
  }
}

#Preview { ToolbarItemGroupView() }

// Output:
//   Top right: a magnifying glass and a plus icon side by side.
//   Bottom bar:  Filter .......... 12 items .......... Sort
