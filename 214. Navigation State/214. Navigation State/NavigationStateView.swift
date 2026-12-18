//
//  NavigationStateView.swift
//  214. Navigation State
//
//  Created by Nav on 18/12/26.
//

import SwiftUI

@Observable
class Router {
  var path = NavigationPath()                                      // the whole navigation state
  func push(_ number: Int) { path.append(number) }
  func popToRoot() { path = NavigationPath() }
}

struct NavigationStateView: View {
  @State private var router = Router()                             // created once, kept alive

  var body: some View {
    NavigationStack(path: $router.path) {                        // the stack follows the router
      VStack(spacing: 16) {
        Text("Depth: \(router.path.count)")
        Button("Open screen 1") { router.push(1) }
      }
      .navigationTitle("Home")
      .navigationDestination(for: Int.self) { number in
        StateDetailView(number: number)
      }
    }
    .environment(router)                                         // every screen can reach it
  }
}

struct StateDetailView: View {
  @Environment(Router.self) private var router                     // read the shared router
  let number: Int

  var body: some View {
    VStack(spacing: 16) {
      Text("Screen \(number)").font(.title.bold())
      Button("Open screen \(number + 1)") { router.push(number + 1) }
      Button("Back to start") { router.popToRoot() }           // from ANY depth
    }
  }
}

#Preview { NavigationStateView() }

// Output: "Depth: 0". Tap Open screen 1, then keep tapping "Open screen 2, 3, 4...".
// On any screen, "Back to start" returns to Home at once and Depth shows 0 again.
