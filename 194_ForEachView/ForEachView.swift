//
//  ForEachView.swift
//  194_ForEachView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct ForEachView: View {
  var body: some View {
    List {
      Text("Static header row")                               // a hand-written row
        .font(.headline)

      ForEach(["Pen", "Notebook", "Backpack"], id: \.self) { item in   // rows from an array
        Text(item)
      }

      ForEach(1...3, id: \.self) { number in                  // rows from a range
        Text("Number \(number)")
      }

      Button("Add item") { }                                  // another hand-written row
    }
  }
}

#Preview { ForEachView() }

// Output: one list with, from top to bottom:
//   Static header row (bold) / Pen / Notebook / Backpack / Number 1 / Number 2 / Number 3 / Add item (blue)
