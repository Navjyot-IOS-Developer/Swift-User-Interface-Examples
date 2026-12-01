//
//  GroupDemo.swift
//  012_GroupDemo
//
//  Created by Nav on 01/12/26.
//

import SwiftUI

struct GroupDemo: View {
  let isLoggedIn : Bool

    var body: some View {
      VStack(spacing: 8) {

        // 1. One set of modifiers for many views, with no extra stack
        Group {
          Text("One")
          Text("Two")
          Text("Three")
        }
        .font(.title3)
        .foregroundStyle(.blue)

        // 2. Shared modfier around an if / else
        Group {
          if isLoggedIn {
            Text("Welcome Happy")
          }
          else {
            Text("Please Sign in")
          }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(Color.yellow.opacity(0.3), in: Capsule())

        // 3. A stack accept at most 10 direct children
        // More than 10 gives an eror, so splot them into groups:
        Group { Text("1"); Text("2"); Text("3"); Text("4"); Text("5"); Text("6") }
        Group { Text("7"); Text("8"); Text("9");Text("10");Text("11"); Text("12") }
      }
      .padding()
    }
}

#Preview {
  GroupDemo(isLoggedIn: true)
}
