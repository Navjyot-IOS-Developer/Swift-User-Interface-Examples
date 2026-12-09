//  SymbolEffectsDemo.swift
//  087_SymbolEffectsDemo
//
//  Created by Nav on 09/12/26.
import SwiftUI

struct SymbolEffectsDemo: View {
  @State private var likes = 0
  @State private var isPlaying = false
  @State private var isMuted = false

  var body: some View {
    VStack(spacing: 28) {

      // 1. Bounce one time every time the value changes
      Button {
        likes += 1
      } label: {
        Image(systemName: "heart.fill")
          .font(.system(size: 50))
          .foregroundStyle(.red)
          .symbolEffect(.bounce, value: likes)       // runs when 'likes' changes
      }
      Text("Likes: \(likes)")

      // 2. An effect that you turn on and off
      Image(systemName: "waveform")
        .font(.system(size: 50))
        .foregroundStyle(.blue)
        .symbolEffect(.variableColor.iterative, isActive: isPlaying)
      Toggle("Playing", isOn: $isPlaying)
        .padding(.horizontal, 40)

      // 3. Replace one symbol with another using an animation
      Button {
        isMuted.toggle()
      } label: {
        Image(systemName: isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
          .font(.system(size: 44))
          .contentTransition(.symbolEffect(.replace))
      }

      // 4. A pulse that keeps going
      Image(systemName: "dot.radiowaves.left.and.right")
        .font(.system(size: 44))
        .symbolEffect(.pulse)
    }
    .padding()
  }
}

#Preview { SymbolEffectsDemo() }

// Output (simulator):
//   ♥ red heart: bounces each time you tap it, and "Likes" goes up
//   (wave icon) with a Playing toggle: the wave bars light up one after the other when ON
//   🔊 speaker: tap it and it morphs into a muted speaker (and back)
//   (radio waves): softly pulsing all the time
