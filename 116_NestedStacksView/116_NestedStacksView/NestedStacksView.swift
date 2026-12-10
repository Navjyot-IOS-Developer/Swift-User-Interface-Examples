//
//  NestedStacksView.swift
//  116_NestedStacksView
//
//  Created by Nav on 10/12/26.
//

import SwiftUI

struct NestedStacksView: View {
  var body: some View {
    HStack(spacing: 12) {                                    // OUTER stack: a row
      Circle()                                             // 1. the avatar
        .fill(Color.indigo)
        .frame(width: 50, height: 50)

      VStack(alignment: .leading, spacing: 4) {            // 2. INNER stack: a column
        Text("Navjyot").font(.headline)
        Text("See you at 6 pm !").foregroundStyle(.secondary)
      }

      Text("2m away")                                           // 3. the time
        .font(.caption)
        .foregroundStyle(.secondary)
    }
    .padding()
  }
}

#Preview { NestedStacksView() }

// Output:
//   (purple circle)  Priya               2m
//                    See you at 6 pm!
//   A row (HStack) that contains a column (VStack) in the middle.
