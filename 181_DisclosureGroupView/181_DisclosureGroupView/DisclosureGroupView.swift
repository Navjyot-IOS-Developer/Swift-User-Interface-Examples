//
//  DisclosureGroupView.swift
//  181_DisclosureGroupView
//
//  Created by Nav on 15/12/26.
//

import SwiftUI

struct DisclosureGroupView: View {
  @State private var showAdvanced = false

  var body: some View {
    VStack(spacing: 16) {
      DisclosureGroup("Shipping details") {                       // opens and closes by itself
        Text("Standard delivery: 3 to 5 days")
        Text("Express delivery: 1 to 2 days")
      }

      DisclosureGroup("Advanced settings", isExpanded: $showAdvanced) {   // you control it
        Text("Cache: 120 MB")
        Text("Version: 1.4.2")
      }

      Button(showAdvanced ? "Collapse advanced" : "Expand advanced") {
        showAdvanced.toggle()
      }
      .buttonStyle(.bordered)
    }
    .padding()
  }
}

#Preview { DisclosureGroupView() }

// Output:
//   > Shipping details            <- tap the row: it turns to ∨ and the two lines appear
//   > Advanced settings           <- closed at the start
//   [ Expand advanced ]           <- opens and closes the group above from outside
