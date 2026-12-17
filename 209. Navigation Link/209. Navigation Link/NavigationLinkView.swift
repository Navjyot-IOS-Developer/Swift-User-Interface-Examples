//
//  NavigationLinkView.swift
//  209. Navigation Link
//
//  Created by Nav on 17/12/26.
//

import SwiftUI

struct NavigationLinkView: View {
  var body: some View {
    NavigationStack {
      List {
        NavigationLink("Simple link") {                   // 1. a text label
          LinkDetailView(text: "Simple")
        }

        NavigationLink {                                  // 2. a label with an icon
          LinkDetailView(text: "Custom")
        } label: {
          Label("Custom label", systemImage: "star.fill")
        }

        NavigationLink {                                  // 3. a label with two lines
          LinkDetailView(text: "Headphones")
        } label: {
          VStack(alignment: .leading, spacing: 2) {
            Text("Headphones").font(.headline)
            Text("$99").foregroundStyle(.secondary)
          }
        }
      }
      .navigationTitle("Links")
    }
  }
}

struct LinkDetailView: View {
  let text: String
  var body: some View {
    Text("Detail: \(text)").font(.title2).navigationTitle(text)
  }
}

#Preview { NavigationLinkView() }

// Output: a list of three rows, each with a grey arrow (>) on the right:
//   Simple link  /  ★ Custom label  /  Headphones $99
//   Tap any row: its detail screen slides in, and a back button appears.
