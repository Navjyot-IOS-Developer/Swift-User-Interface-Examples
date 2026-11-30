//
//  ContentView.swift
//  003_ResuableDemo
//
//  Created by Nav on 30/11/26.
//

import SwiftUI

struct AppButton: View {
  let title: String                   // required input
  var icon: String? = nil           // optional input (can be skipped)
  var color: Color = .blue        // input with a default value
  let action: () -> Void        // a closure: what to do when tapped

  var body: some View {
    Button(action: action) {
      HStack(spacing: 8) {
        if let icon {           // show icon only if given (optional bind)
          Image(systemName: icon)
        }
        Text(title).bold()
      }
      .frame(maxWidth: .infinity)
      .padding()
      .background(color, in: RoundedRectangle(cornerRadius: 12))
      .foregroundStyle(.white)
    }
  }
}
struct ReusableDemo: View {
  var body: some View {
    VStack(spacing: 12) {
      // same view three different looks
      AppButton(title: "Save", icon: "tray.and.arrow.down") {
        print("Saved")
      }
      AppButton(title: "Share", icon: "square.and.arrow.up", color: .green) {
        print("Shared")
      }
      AppButton(title: "Delete", color: .red) {
        print("Deleted")
      }
    }
    .padding()

  }
}

#Preview {
  ReusableDemo()
}
