//
//  MoveOperationsView.swift
//  200_RemoveOperationsView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct MoveOperationsView: View {
  @State private var items = ["First", "Second", "Third", "Fourth"]

    var body: some View {
      NavigationStack {
        List {
          ForEach(items, id: \.self) { item in
            Text(item)
          }
          .onMove { source, destination in
            items.move(fromOffsets: source, toOffset: destination)
          }
        }
        .navigationTitle("Move rows")
        .toolbar { EditButton() }
      }
    }
}

#Preview {
    MoveOperationsView()
}
