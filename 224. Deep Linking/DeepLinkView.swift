//
//  DeepLinkView.swift
//  223. Deep Linking
//
//  Created by Nav on 20/12/26.
//
import SwiftUI

struct DeepLinkView: View {
  @State private var path: [Int] = []                                // product ids on the stack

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
    .onOpenURL { url in                                            // runs when a link opens the app
      // myapp://product/3  ->  scheme "myapp", host "product", last part "3"
      guard url.scheme == "myapp",
            url.host == "product",
            let id = Int(url.lastPathComponent) else { return }  // ignore links we do not know
      path = [id]                                                // jump to that product
    }
  }
}

#Preview { DeepLinkView() }

// Output: a Shop list with Product 1 to 5.
//   Open the link myapp://product/3: the app comes to the front and shows the "Product 3" screen
//   with a back button to the Shop list.
