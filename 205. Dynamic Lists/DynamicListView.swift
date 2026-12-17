//
//  DynamicListView.swift
//  205. Dynamic Lists
//
//  Created by Nav on 17/12/26.
//

import SwiftUI

struct DynamicListView: View {
  @State private var products = ["Pen", "Notebook", "Backpack", "Headphones", "Mug"]
  @State private var searchText = ""

  // The list shows the filtered data. It is recalculated whenever the search text changes
  private var filteredProducts: [String] {
    searchText.isEmpty
    ? products
    : products.filter { $0.localizedCaseInsensitiveContains(searchText) }
  }

  var body: some View {
    NavigationStack {
      List {
        ForEach(filteredProducts, id: \.self) { product in
          Text(product)
        }
      }
      .navigationTitle("Products")
      .searchable(text: $searchText, prompt: "Search products")   // a search bar
      .refreshable {                                              // pull down to refresh
        try? await Task.sleep(for: .seconds(1))                 // pretend to load
        products.append("New item \(products.count + 1)")
      }
      .toolbar {
        Button("Add") {
          withAnimation { products.append("Item \(products.count + 1)") }
        }
      }
    }
  }
}

#Preview { DynamicListView() }

// Output:
//   A "Products" list with a search bar and an Add button.
//   Type "pa": only Backpack stays. Clear the search: all rows return.
//   Tap Add: "Item 6" slides in at the bottom.
//   Pull the list down: a spinner for one second, then "New item 7" appears.
