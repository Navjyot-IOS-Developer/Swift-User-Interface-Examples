//
//  LazyHStackView.swift
//  136_LazyHStackView
//
//  Created by Nav on 11/12/26.
//

import SwiftUI

struct LazyHStackView: View {
    var body: some View {
      ScrollView(.horizontal, showsIndicators: false) {
        LazyHStack(spacing: 12) {
          ForEach(1...100, id: \.self) { number in
            RoundedRectangle(cornerRadius: 16)
              .fill(Color.orange.opacity(0.35))
              .frame(width: 130, height: 100)
              .overlay(Text("Card \(number)"))
          }
        }
        .padding(.horizontal)
      }
      .frame(height: 120)
    }
}

#Preview {
    LazyHStackView()
}
