//
//  ScrollViewDemo.swift
//  141_ScrollViewDemo
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

struct ScrollViewDemo: View {
  var body: some View {
    VStack(spacing: 20) {

      ScrollView {                                    // vertical (the default)
        VStack(spacing: 8) {
          ForEach(1...20, id: \.self) { number in
            Text("Line \(number)").frame(maxWidth: .infinity)
          }
        }
      }
      .frame(height: 120)
      .background(Color.gray.opacity(0.12))

      ScrollView(.horizontal) {                       // horizontal
        HStack(spacing: 8) {
          ForEach(1...20, id: \.self) { number in
            Text("\(number)").frame(width: 50, height: 50)
              .background(Color.blue.opacity(0.25), in: Circle())
          }
        }
      }
      .scrollIndicators(.hidden)                      // no scroll bar (iOS 16+)
    }
    .padding()
  }
}

#Preview { ScrollViewDemo() }

// Output: a grey box that shows only 120 points of a 20-line list (swipe up and down),
// and below it a row of blue circles that you swipe left and right.
