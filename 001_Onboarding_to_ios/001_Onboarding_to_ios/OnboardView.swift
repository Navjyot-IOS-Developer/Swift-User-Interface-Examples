//
//  ContentView.swift
//  001_Onboarding_to_ios
//
//  Created by Nav on 30/11/26.
//

import SwiftUI

// Step 1: a struct that follows the view protocol
struct OnboardView: View {

  // Step 2: body describe the screen. It must return some view
  var body: some View {
    VStack(spacing: 16) {         // stack views from top to bottom
      Image(systemName: "hand.wave.fill") // a built in sf symbol icon
        .font(.system(size: 60))
        .foregroundStyle(.black)

      Text("WelCome Onboard Happy!")
        .font(.title)
        .bold()

      Button("Get Started") {
        print("Get Started tapped")  // runs when we tap here
      }
      .buttonStyle(.borderedProminent)
    }
    .padding() // Space around the whole stack
  }
}

// Step 3: The actual canvas preview shows the view
#Preview {
  OnboardView()
}
