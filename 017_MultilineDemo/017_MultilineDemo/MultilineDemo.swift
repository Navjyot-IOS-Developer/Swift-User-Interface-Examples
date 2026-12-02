//
//  MultilineDemo.swift
//  017_MultilineDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct MultilineDemo: View {
  @State private var notes = ""

    var body: some View {
      VStack(alignment: .leading, spacing: 16) {

        // 1. Long text wraps by itself when it reaches the edge
        Text("SwiftUI makes it easy to build apps. Long text moves to the next line when there is no more room")

        // 2. \n forces a new line
        Text("Line one\nLine two\nLine three")

        // 3. Triple quote are great for long text in code
        Text("""
             First paragraph line
             second paragraph line 
            """)

        // 4. Make sure the text is never cut: let it grow download
        Text("This text must show fully, even in a small space.")
          .fixedSize(horizontal: false, vertical: true)

        // 5. A vertical textfield: the user types many line grows from 2 to 5 lines
        TextField("Write notes...", text: $notes, axis: .vertical)
          .lineLimit(nil)
          .textFieldStyle(.roundedBorder)

      }
      .padding()
    }
}

#Preview {
    MultilineDemo()
}
