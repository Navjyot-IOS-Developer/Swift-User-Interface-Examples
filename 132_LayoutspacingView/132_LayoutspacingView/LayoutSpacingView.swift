//
//  LayoutSpacingView.swift
//  132_LayoutspacingView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct LayoutSpacingView: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 24) {         // big gap BETWEEN the groups

      VStack(alignment: .leading, spacing: 4) {      // tiny gap INSIDE a group
        Text("Weekly Report").font(.headline)
        Text("Updated 5 minutes ago").font(.caption).foregroundStyle(.secondary)
      }

      VStack(alignment: .leading, spacing: 8) {      // medium gap between related items
        Text("Revenue: $12,400")
        Text("Orders: 320")
        Text("Returns: 12")
      }

      LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
        ForEach(1...4, id: \.self) { number in    // spacing between grid rows
          Color.blue.opacity(0.25).frame(height: 50)
            .overlay(Text("Tile \(number)"))
        }
      }
    }
    .padding()
  }
}

#Preview { LayoutSpacingView() }

// Output:
//   Weekly Report / Updated 5 minutes ago     <- very close together (a group)
//   (a bigger gap)
//   Revenue / Orders / Returns                 <- a little apart
//   (a bigger gap)
//   [ Tile 1 ][ Tile 2 ]  (12 points apart)
//   [ Tile 3 ][ Tile 4 ]
