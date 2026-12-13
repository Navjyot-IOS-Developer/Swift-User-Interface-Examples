//
//  SensoryFeedbackView.swift
//  165_SensoryFeedbackView
//
//  Created by Nav on 13/12/26.
//

import SwiftUI

struct SensoryFeedbackView: View {
  @State private var successCount = 0
  @State private var warningCount = 0
  @State private var impactCount = 0
  @State private var isOn = false

  var body: some View {
    VStack(spacing: 22) {
      Button("Payment done") { successCount += 1 }
        .sensoryFeedback(.success, trigger: successCount)      // plays when the value changes

      Button("Low balance") { warningCount += 1 }
        .sensoryFeedback(.warning, trigger: warningCount)

      Button("Tap") { impactCount += 1 }
        .sensoryFeedback(.impact, trigger: impactCount)

      Toggle("Notifications", isOn: $isOn)
        .padding(.horizontal, 40)
        .sensoryFeedback(.selection, trigger: isOn)             // a tick on every switch
    }
    .buttonStyle(.bordered)
  }
}

#Preview { SensoryFeedbackView() }

// Output: three buttons and a toggle. On a REAL iPhone each one gives a different vibration.
// The simulator and the canvas do not vibrate, so test on your phone.
