//
//  DragIndicatorsView.swift
//  240. Presentation Drag Indicators
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct DragIndicatorView: View {
  @State private var showVisible = false
  @State private var showHidden = false

  var body: some View {
    VStack(spacing: 20) {
      Button("Sheet with indicator") { showVisible = true }
        .sheet(isPresented: $showVisible) {
          Text("A grey bar is shown at the top")
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)       // show the grabber
        }

      Button("Sheet without indicator") { showHidden = true }
        .sheet(isPresented: $showHidden) {
          Text("No grey bar here")
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.hidden)        // hide the grabber
        }
    }
    .buttonStyle(.bordered)
  }
}

#Preview { DragIndicatorView() }

// Output: two buttons.
//   The first sheet has a small grey bar centered at its top edge.
//   The second sheet has no bar, but it can still be dragged and swiped away.
