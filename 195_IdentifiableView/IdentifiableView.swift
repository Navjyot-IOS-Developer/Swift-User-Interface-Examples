//
//  IdentifiableView.swift
//  195_IdentifiableView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct TodoItem: Identifiable {
  let id = UUID()                         // unique for every item, created once
  var title: String
}

struct IdentifiableView: View {
  @State private var todos = [
    TodoItem(title: "Buy milk"),
    TodoItem(title: "Buy milk"),         // the SAME title twice is fine: the ids are different
    TodoItem(title: "Call Priya")
  ]

  var body: some View {
    VStack {
      List(todos) { todo in            // no id: parameter needed, because of Identifiable
        Text(todo.title)
      }

      Button("Add todo") {
        todos.append(TodoItem(title: "New todo \(todos.count + 1)"))
      }
      .padding()
    }
  }
}

#Preview { IdentifiableView() }

// Output:
//   Buy milk / Buy milk / Call Priya      <- three rows, even with the same title
//   Tap "Add todo": a new row appears at the bottom
// With `List(titles, id: \.self)` and two equal strings, SwiftUI could not tell the rows apart.
