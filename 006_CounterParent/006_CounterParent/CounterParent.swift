import SwiftUI

// CHILD 1: only shows data it receives (data goes DOWN as a plain let)
struct CountLabel: View {
  let count: Int

  var body: some View {
    Text("Count: \(count)")
      .font(.largeTitle.bold())
  }
}

// CHILD 2: sends an event UP using a closure
struct IncrementButton: View {
  let onTap: () -> Void              // the parent decides what happens

  var body: some View {
    Button("Add 1", action: onTap)
      .buttonStyle(.borderedProminent)
  }
}

// CHILD 3: changes the parent's data directly using a Binding (two-way)
struct StepSlider: View {
  @Binding var value: Double

  var body: some View {
    Slider(value: $value, in: 0...10, step: 1)
  }
}

// PARENT: owns the data with @State and connects the children
struct CounterParent: View {
  @State private var count = 0                // the single source of truth
  @State private var sliderValue = 5.0

  var body: some View {
    VStack(spacing: 20) {
      CountLabel(count: count)                         // data DOWN

      IncrementButton {                                // event UP
        count += 1
      }

      StepSlider(value: $sliderValue)                  // two-way
      Text("Slider: \(Int(sliderValue))")
    }
    .padding()
  }
}

#Preview { CounterParent() }

// Output (canvas, after tapping Add 1 three times and moving the slider to 7):
//   Count: 3
//   [ Add 1 ]
//   o------------o---  (slider)
//   Slider: 7

