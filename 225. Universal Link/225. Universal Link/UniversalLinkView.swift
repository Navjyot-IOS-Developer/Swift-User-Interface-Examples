//
//  UniversalLinkView.swift
//  225. Universal Link
//
//  Created by Nav on 20/12/26.
//
import SwiftUI

struct UniversalLinkView: View {
  @State private var path: [Int] = []

  var body: some View {
    NavigationStack(path: $path) {
      List(1...5, id: \.self) { id in
        NavigationLink("Product \(id)", value: id)
      }
      .navigationTitle("Shop")
      .navigationDestination(for: Int.self) { id in
        Text("Product \(id)").font(.largeTitle)
      }
    }
    .onOpenURL { url in
      // https://example.com/product/3  ->  pathComponents = ["/", "product", "3"]
      guard url.scheme == "https",
            url.host == "example.com",
            url.pathComponents.count >= 3,
            url.pathComponents[1] == "product",
            let id = Int(url.pathComponents[2]) else { return }
      path = [id]
    }
  }
}

#Preview { UniversalLinkView() }

// Output: tap https://example.com/product/3 in Notes: the app opens straight on "Product 3".
// If the app is not installed, the same link opens the product page of your website.
