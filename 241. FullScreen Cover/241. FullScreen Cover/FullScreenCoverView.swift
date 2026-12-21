//
//  FullScreenCoverView.swift
//  241. FullScreen Cover
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct FullScreenCoverView: View {
  @State private var showOnboarding = false

  var body: some View {
    Button("Start onboarding") { showOnboarding = true }
      .buttonStyle(.borderedProminent)
      .fullScreenCover(isPresented: $showOnboarding) {      // covers everything
        OnboardingCover()
      }
  }
}

struct OnboardingCover: View {
  @Environment(\.dismiss) private var dismiss

  var body: some View {
    ZStack {
      LinearGradient(colors: [.indigo, .purple], startPoint: .top, endPoint: .bottom)
        .ignoresSafeArea()

      VStack(spacing: 20) {
        Text("Welcome").font(.largeTitle.bold())
        Text("Let's set up your account.")
        Button("Get started") { dismiss() }               // the ONLY way out
          .buttonStyle(.borderedProminent)
      }
      .foregroundStyle(.white)
    }
  }
}

#Preview { FullScreenCoverView() }

// Output: a [Start onboarding] button. Tap it: a purple screen slides up and covers the whole display,
// including the status bar area. Swiping down does nothing. Tap "Get started" to close it.
