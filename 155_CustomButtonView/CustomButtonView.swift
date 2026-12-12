//
//  CustomButtonView.swift
//  155_CustomButtonView
//
//  Created by Nav on 12/12/26.
//

import SwiftUI

// A style that shrinks the button a little while the finger is on it
struct PressableButtonStyle: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label                                     // the button's label
      .scaleEffect(configuration.isPressed ? 0.95 : 1)    // true while pressed
      .opacity(configuration.isPressed ? 0.85 : 1)
      .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
  }
}

struct CustomButtonView: View {
  var body: some View {
    VStack(spacing: 20) {
      Button {
        print("Order placed")
      } label: {
        HStack(spacing: 10) {                           // our own label design
          Image(systemName: "bag.fill")
          Text("Place order").bold()
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding()
        .background(LinearGradient(colors: [.orange, .pink],
                                   startPoint: .leading, endPoint: .trailing),
                    in: Capsule())
      }
      .buttonStyle(PressableButtonStyle())                // the pressed effect
    }
    .padding()
  }
}

#Preview { CustomButtonView() }

// Output: a full-width orange-to-pink pill with a bag icon and "Place order".
// Press and hold it: it shrinks and fades slightly. Release: it bounces back and prints "Order placed".
