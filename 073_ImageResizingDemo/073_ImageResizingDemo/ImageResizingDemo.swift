//
//  ImageResizingDemo.swift
//  073_ImageResizingDemo
//
//  Created by Nav on 08/12/26.
//

import SwiftUI

struct ImageResizingDemo: View {
    var body: some View {
      ScrollView {
        VStack(spacing: 24) {

          // 1. No resizable the frame does nothing to the picture
          // the image keeps its real size and may be cut off by the frame
          Image("sunset")
            .frame(width: 150, height: 100)
            .border(Color.red)

          // .2. resizable frame the picture is strength to the exact size
          Image("sunset")
            .resizable()
            .frame(width: 150, height: 150)
            .border(Color.red)

          // 3. resizable scaletofit frame correct proportion
          Image("sunset")
            .resizable()
            .scaledToFit()
            .frame(width: 150, height: 150)
            .border(Color.red)

          // 4. wrong order frame before resizable has no effect on the picture
          // Image ("sunset").frame(width: 150).resizable()

          // 5. Only the width the height follows by itself
          Image("sunset")
            .resizable()
            .scaledToFit()
            .frame(width: 220)
            .border(Color.red)
        }
        .padding()
      }
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    ImageResizingDemo()
}
