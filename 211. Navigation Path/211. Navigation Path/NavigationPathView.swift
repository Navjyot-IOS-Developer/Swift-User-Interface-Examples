//
//  NavigationPathView.swift
//  211. Navigation Path
//
//  Created by Nav on 17/12/26.
//

import SwiftUI

struct NavigationPathView: View {
  @State private var path = NavigationPath()                       // the history

  var body: some View {
    NavigationStack(path: $path) {                               // connect the stack to the path
      VStack(spacing: 16) {
        Text("Screens pushed: \(path.count)")

        Button("Push a number") { path.append(Int.random(in: 1...99)) }
        Button("Push a name") {
          path.append(["Priya", "Rahul", "Amit"].randomElement() ?? "Nav")
        }
        Button("Pop one screen") {
          if !path.isEmpty { path.removeLast() }
        }
        Button("Back to the start") { path = NavigationPath() }   // empty = root
      }
      .buttonStyle(.bordered)
      .navigationTitle("Path")
      .navigationDestination(for: Int.self) { number in             // how to show an Int
        Text("Number \(number)").font(.largeTitle)
      }
      .navigationDestination(for: String.self) { name in            // how to show a String
        Text("Hello, \(name)").font(.largeTitle)
      }
    }
  }
}

#Preview { NavigationPathView() }

// Output: four buttons and "Screens pushed: 0".
//   "Push a number": a screen with e.g. "Number 42" slides in, the count shows 1 on the root.
//   "Push a name": "Hello, Priya". Push several screens, then "Back to the start": all disappear.
