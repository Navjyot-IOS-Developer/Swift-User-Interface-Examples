//
//  ConditionalDemo.swift
//  009_ConditionalDemo
//
//  Created by Nav on 30/11/26.
//

import SwiftUI

// A state with fixed choies (enum) so we can switch over it
enum LoadState {
  case loading
  case loaded(String)
  case failed
}

struct StateView: View {
  let state: LoadState

  var body: some View {
    switch state {
    case .loading:
      ProgressView("Loading...")
    case .loaded(let text):
      Text(text)
    case .failed:
      Label("Something went wrong", systemImage: "exclamationmark.traingle")
    }
  }
}

struct ConditionalDemo: View {
  @State private var isLoggedIn = false
  @State private var showDetails = false
  @State private var isHighlighted = false
  
  var body: some View {
    VStack(spacing: 20) {
      
      // 1. if / else: only One of the two view exists at a time
      if isLoggedIn {
        Label("Welcome back Happy", systemImage: "person.fill")
      } else {
        Label("Please sign in", systemImage: "person")
      }
      Button(isLoggedIn ? "Log out" : "Log in") { // ternary for a simple text change
        isLoggedIn.toggle()
      }
      // 2. if without else: the view is added or remved from the screen
      Button("Toggle details") {
        withAnimation { showDetails.toggle() } // animate the change
      }
      
      if showDetails {
        Text("Here are the details...")
          .transition(.opacity) // how it appears and disappears
      }
      
      // 3. Same view, different look: ternary inside a modifier the view stays
      Text("Tap to highlight")
        .padding()
        .background(isHighlighted ? Color.yellow : Color.gray.opacity(0.2))
        .onTapGesture { isHighlighted.toggle() }
      
      // 4. opacity hides a view but keeps its space. if remove the space two
      Text("I keep my space")
        .opacity(showDetails ? 1 : 0)
      
      // 5. switch over status
      StateView(state: .loaded("Data is ready"))
    }
    .padding()
  }
  
}
#Preview {
    ConditionalDemo()
}
