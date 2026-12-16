//
//  ListBackgroundView.swift
//  193_ListBackgroundView
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct ListBackgroundsView: View {
  var body: some View {
    List {
      ForEach(1...5, id: \.self) { number in
        Text("Row \(number)")
          .listRowBackground(Color.white.opacity(0.7))     // each row is a see-through white card
      }
    }
    .scrollContentBackground(.hidden)                            // 1. hide the default grey
    .background(                                                 // 2. now our background shows
      LinearGradient(colors: [.mint, .blue], startPoint: .top, endPoint: .bottom)
    )
  }
}

#Preview { ListBackgroundsView() }

// Output: five white-ish rows floating on a mint-to-blue gradient background.
