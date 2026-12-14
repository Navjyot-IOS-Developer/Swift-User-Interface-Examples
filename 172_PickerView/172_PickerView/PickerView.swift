//
//  PickerView.swift
//  172_PickerView
//
//  Created by Nav on 14/12/26.
//

import SwiftUI

struct PickerView: View {
  private let sizes = ["Small", "Medium", "Large"]
  @State private var size = "Medium"                      // the chosen option

  var body: some View {
    VStack(spacing: 20) {
      Picker("Size", selection: $size) {               // 1. menu style (the default here)
        ForEach(sizes, id: \.self) { Text($0) }
      }
      .pickerStyle(.menu)

      Picker("Size", selection: $size) {               // 2. segmented style
        ForEach(sizes, id: \.self) { Text($0) }
      }
      .pickerStyle(.segmented)

      Picker("Size", selection: $size) {               // 3. wheel style
        ForEach(sizes, id: \.self) { Text($0) }
      }
      .pickerStyle(.wheel)
      .frame(height: 100)

      Text("You chose: \(size)").font(.headline)
    }
    .padding()
  }
}

#Preview { PickerView() }

// Output:
//   Size  Medium ▾                    <- tap: a pop-up list
//   [ Small | Medium | Large ]        <- tap a segment
//   (a scrolling wheel with the three sizes)
//   You chose: Medium                 <- all three pickers change the same value
