//
//  DestinationDetailView.swift
//  210. Navigation Destination
//
//  Created by Nav on 17/12/26.
//

import SwiftUI

struct DestinationView: View {
  @State private var showCheckout = false              // true = push the checkout screen
  @State private var selectedFruit: String?            // a value = push a screen for it (17)

  var body: some View {
    NavigationStack {
      VStack(spacing: 20) {
        Button("Go to checkout") { showCheckout = true }
        Button("Open Apple") { selectedFruit = "Apple" }
      }
      .navigationTitle("Shop")
      .navigationDestination(isPresented: $showCheckout) {          // Bool version
        DestinationDetailView(text: "Checkout")
      }
      .navigationDestination(item: $selectedFruit) { fruit in       // item version
        DestinationDetailView(text: fruit)
      }
    }
  }
}

struct DestinationDetailView: View {
  let text: String
  var body: some View {
    Text(text).font(.largeTitle).navigationTitle(text)
  }
}

#Preview { DestinationView() }

// Output: a Shop screen with two buttons.
//   "Go to checkout": the Checkout screen slides in.
//   "Open Apple": the Apple screen slides in. Going back sets the state back to false / nil.
