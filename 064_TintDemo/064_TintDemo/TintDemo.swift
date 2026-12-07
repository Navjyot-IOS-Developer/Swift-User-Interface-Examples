//
//  TintDemo.swift
//  064_TintDemo
//
//  Created by Nav on 07/12/26.
//

import SwiftUI

struct TintDemo: View {
  @State private var isOn = true
  @State private var value = 0.6

    var body: some View {
      VStack(spacing: 16) {

        // 1. Default tint (the apps AccentColor, blue unless you change it)
        Button("Default tint"){ }
          .buttonStyle(.borderedProminent)

        // 2. Tint for one Control
        Button("Orange tint") { }
          .buttonStyle(.borderedProminent)
          .tint(.gray)

        Toggle("Notification", isOn: $isOn).tint(.green)
        Slider(value: $value).tint(.pink)
        ProgressView(value: value).tint(.purple)

        // 3. Use the tint on your own views too
        Label("Uses the tint", systemImage: "star.fill")
          .foregroundStyle(.tint)

        // 4. A tint on a Container flows to every child inside
        VStack(spacing: 10) {
          Button("One"){}
          Button("Two"){}
          Button("Three"){}
          Toggle("four", isOn: $isOn)
        }
        .tint(.red)
      }
      .padding()
    }
}

#Preview {
    TintDemo()
}
