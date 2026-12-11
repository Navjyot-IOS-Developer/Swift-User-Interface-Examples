//
//  SafeAreaInsetView.swift
//  129_SafeAreaInsetView
//
//  Created by Nav on 11/12/26.
//
import SwiftUI

struct SafeAreaInsetView: View {
  var body: some View {
    ScrollView {
      VStack(spacing: 12) {
        ForEach(1...30, id: \.self) { number in
          Text("Row \(number)")
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.gray.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
        }
      }
      .padding(.horizontal)
    }
    .safeAreaInset(edge: .bottom) {                     // a bar that sits at the bottom
      Button("Checkout") { }
        .buttonStyle(.borderedProminent)
        .frame(maxWidth: .infinity)
        .padding()
        .background(.bar)                           // the standard translucent bar look
    }
  }
}

#Preview { SafeAreaInsetView() }

// Output: a scrolling list of rows, and a [ Checkout ] bar fixed at the bottom.
// Scroll to the very end: the last row stops ABOVE the bar. It is not hidden behind it.
