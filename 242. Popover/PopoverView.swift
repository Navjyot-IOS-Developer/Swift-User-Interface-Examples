//
//  PopoverView.swift
//  242. Popover
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct PopoverView: View {
  @State private var showInfo = false

  var body: some View {
    Button {
      showInfo = true
    } label: {
      Image(systemName: "info.circle").font(.title)
    }
    .popover(isPresented: $showInfo, arrowEdge: .top) {       // attached to the button
      Text("Your balance updates every few minutes.")
        .padding()
        .frame(width: 220)
        .presentationCompactAdaptation(.popover)           // keep the bubble on iPhone too (16.4)
    }
  }
}

#Preview { PopoverView() }

// Output: an (i) icon. Tap it: a small bubble with an arrow appears next to the icon with the text
// "Your balance updates every few minutes.". Tap anywhere else to close it.
// Without presentationCompactAdaptation, iPhone shows a sheet instead of a bubble.
