//
//  ContentView.swift
//  004_CustomViewDemo
//
//  Created by Nav on 30/11/26.
//

import SwiftUI

// custom view 1: a chip that the user can tap on and off
struct ToggleChip: View {
  let title: String
  @Binding var isSelected: Bool // parent own value chip can change it

  var body: some View {
    Text(title)
      .padding(.horizontal, 14)
      .padding(.vertical, 8)
      .background(
        isSelected ? Color.blue : Color.gray.opacity(0.2),
        in: Capsule())
      .foregroundStyle(isSelected ? Color.white : Color.primary)
      .onTapGesture { isSelected.toggle() }
  }
}

// Custom view 2: a progress ring from 0.0 to 1.0
struct ProgressRing: View {
  let progress: Double

  var body: some View {
    ZStack {        // layers on top of each other
      Circle()
        .stroke(Color.gray.opacity(0.2), lineWidth: 12) // grey track
      Circle()
        .trim(from: 0, to: progress) // draw only part of circle
        .stroke(Color.blue, style: StrokeStyle(lineWidth: 12, lineCap: .round))
        .rotationEffect(.degrees(-90)) // start from top
      Text("\(Int(progress * 100)) %")
        .font(.title2.bold())
    }
    .frame(width: 120, height: 120)
  }
}

struct CustomViewDemo: View {
  @State private var swiftOn = true
  @State private var uiKitOn = false
  @State private var progress = 0.65

  var body: some View {
    VStack(spacing: 24) {
      HStack {
        ToggleChip(title: "SwiftUI", isSelected: $swiftOn)
        ToggleChip(title: "UIKit", isSelected: $uiKitOn)
      }

      ProgressRing(progress: progress)

      Slider(value: $progress, in: 0...1)
        .padding(.horizontal)
    }
    .padding()
  }
}
#Preview {
  CustomViewDemo()
}
