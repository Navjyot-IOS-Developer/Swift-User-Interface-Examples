//
//  SliderView.swift
//  170_SliderView
//
//  Created by Nav on 14/12/26.
//

import SwiftUI

struct SliderView: View {
  @State private var volume = 40.0  // A slider needs a Double

    var body: some View {
      VStack(spacing: 16) {
        Text("Volume: \(Int(volume))")
          .font(.headline)

        Slider(value: $volume, in: 0...100, step: 5) {
          Text("Volumne")
        } minimumValueLabel: {
          Image(systemName: "speaker.fill")
        } maximumValueLabel: {
          Image(systemName: "speaker.wave.3.fill")
        }
      }
      .padding()

    }
}

#Preview {
    SliderView()
}
