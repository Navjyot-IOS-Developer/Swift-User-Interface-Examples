//
//  ListSectionsView.swift
//  191_ListSectionsView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct ListSectionsView: View {
  var body: some View {
    List {
      Section("Fruits") {                            // a header written as a simple text
        Text("Apple")
        Text("Banana")
      }

      Section {                                      // a header and a footer with their own views
        Text("Carrot")
        Text("Potato")
      } header: {
        Text("Vegetables")
      } footer: {
        Text("Fresh from the farm every morning")
      }
    }
  }
}

#Preview { ListSectionsView() }

// Output:
//   FRUITS                           <- small grey header
//   Apple / Banana
//   VEGETABLES
//   Carrot / Potato
//   Fresh from the farm every morning   <- small grey footer
