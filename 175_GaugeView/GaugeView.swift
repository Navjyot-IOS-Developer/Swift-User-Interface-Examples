//
//  GaugeView.swift
//  175_GaugeView
//
//  Created by Nav on 14/12/26.
//
import SwiftUI

struct GaugeView: View {
  @State private var speed = 60.0

  var body: some View {
    VStack(spacing: 28) {
      Gauge(value: speed, in: 0...120) {                // 1. a bar with labels
        Text("Speed")
      } currentValueLabel: {
        Text("\(Int(speed))")
      } minimumValueLabel: {
        Text("0")
      } maximumValueLabel: {
        Text("120")
      }
      .gaugeStyle(.linearCapacity)
      .tint(.green)

      Gauge(value: speed, in: 0...120) {                // 2. a circle with a colorful ring
        Text("km/h")
      } currentValueLabel: {
        Text("\(Int(speed))")
      }
      .gaugeStyle(.accessoryCircular)
      .tint(Gradient(colors: [.green, .yellow, .red]))

      Slider(value: $speed, in: 0...120)                // only here to change the data for the demo
    }
    .padding()
  }
}

#Preview { GaugeView() }

// Output:
//   Speed                        60
//   0 [=========|--------] 120        <- a green bar, half full
//   ( a ring from green to red, with 60 and "km/h" inside )
//   o------------------              <- move the slider: both gauges follow
