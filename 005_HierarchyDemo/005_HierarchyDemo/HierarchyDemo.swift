//
//  HierarchyDemo.swift
//  005_HierarchyDemo
//
//  Created by Nav on 30/11/26.
//

import SwiftUI

struct HierarchyDemo: View {
    var body: some View {
      VStack {  // container: has many children
        HStack { // container inside a container
          Image(systemName: "star.fill") // leaf: has no child
          Text("Favorites")
        }
        Divider()

        ZStack {
          RoundedRectangle(cornerRadius: 12)
            .fill(Color.blue.opacity(0.2))
          Text("Card")
        }
        .frame(height: 80)
      }
      .padding()
    }
}

#Preview {
    HierarchyDemo()
}
