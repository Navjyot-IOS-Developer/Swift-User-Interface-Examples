//
//  ColorPickerView.swift
//  174_ColorPickerView
//
//  Created by Nav on 14/12/26.
//

import SwiftUI

struct ColorPickerView: View {
  @State private var color = Color.blue

    var body: some View {
      VStack(spacing: 20) {
        ColorPicker("Pick a color", selection: $color)

        ColorPicker("No opacity", selection: $color, supportsOpacity: false)

        RoundedRectangle(cornerRadius: 16)
          .fill(color)
          .frame(height: 100)
      }
      .padding()
    }
}

#Preview {
    ColorPickerView()
}
