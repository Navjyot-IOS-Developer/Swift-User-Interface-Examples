//
//  StepperView.swift
//  171_StepperView
//
//  Created by Nav on 14/12/26.
//

import SwiftUI

struct StepperView: View {
  @State private var quantity = 0
  @State private var guests = 2

  var body: some View {
    VStack(spacing: 20) {
      Stepper("Quantity: \(quantity)", value: $quantity, in: 0...10)    // min 1, max 10

      Stepper("Guests: \(guests)", value: $guests, in: 0...20, step: 1)  // moves by 2

      Stepper("Custom") {                                                // your own code
        print("Plus tapped")
      } onDecrement: {
        print("Minus tapped")
      }
    }
    .padding()
  }
}

#Preview { StepperView() }

// Output:
//   Quantity: 1        [ - | + ]       <- + goes up to 10, - stops at 1 (the button greys out)
//   Guests: 2          [ - | + ]       <- changes by 2: 0, 2, 4, 6 ...
//   Custom             [ - | + ]       <- prints "Plus tapped" or "Minus tapped" in the console
