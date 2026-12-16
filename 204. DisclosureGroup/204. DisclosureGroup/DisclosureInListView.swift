//
//  DisclosureInListView.swift
//  204. DisclosureGroup
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct DisclosureInListView: View {
  @State private var vegetablesOpen = true                         // this group starts open

  var body: some View {
    List {
      DisclosureGroup("Fruits") {                              // closed at the start
        Text("Apple")
        Text("Banana")
        Text("Mango")
      }

      DisclosureGroup("Vegetables", isExpanded: $vegetablesOpen) {   // controlled by state
        ForEach(["Carrot", "Potato", "Onion"], id: \.self) { vegetable in
          Text(vegetable)
        }
      }

      Section {
        Button(vegetablesOpen ? "Close vegetables" : "Open vegetables") {
          withAnimation { vegetablesOpen.toggle() }
        }
      }
    }
  }
}

#Preview { DisclosureInListView() }

// Output:
//   > Fruits                     <- tap: Apple / Banana / Mango slide open
//   ∨ Vegetables                 <- open at the start: Carrot / Potato / Onion
//   [ Close vegetables ]         <- opens and closes the group above
