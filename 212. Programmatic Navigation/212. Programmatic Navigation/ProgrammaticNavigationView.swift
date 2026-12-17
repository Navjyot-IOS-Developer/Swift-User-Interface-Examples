//
//  programmaticNavigationView.swift
//  212. Programmatic Navigation
//
//  Created by Nav on 17/12/26.
//
import SwiftUI

enum OrderRoute: Hashable {                                          // the screens of the flow
  case review, payment, confirmation
}

struct ProgrammaticNavigationView: View {
  @State private var path: [OrderRoute] = []                       // a typed array works as a path

  var body: some View {
    NavigationStack(path: $path) {
      Button("Start order") { path.append(.review) }          // push by code
        .buttonStyle(.borderedProminent)
        .navigationTitle("Shop")
        .navigationDestination(for: OrderRoute.self) { route in
          switch route {
          case .review:
            VStack(spacing: 16) {
              Text("Review your order")
              Button("Continue to payment") { path.append(.payment) }
            }
          case .payment:
            VStack(spacing: 16) {
              Text("Payment")
              Button("Pay now") { Task { await pay() } }
            }
          case .confirmation:
            VStack(spacing: 16) {
              Text("Order confirmed!").font(.title.bold())
              Button("Done") { path.removeAll() }       // back to the start
            }
          }
        }
    }
  }

  private func pay() async {
    try? await Task.sleep(for: .seconds(1))                       // pretend to pay
    path.append(.confirmation)                                    // navigate when it is done
  }
}

#Preview { ProgrammaticNavigationView() }

// Output: tap Start order -> Review -> Continue to payment -> Pay now (wait 1 second) ->
// "Order confirmed!". Tap Done: all screens disappear and you are back on the Shop screen.
