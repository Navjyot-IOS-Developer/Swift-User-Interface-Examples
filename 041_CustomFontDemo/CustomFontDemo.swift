//
//  CustomFontDemo.swift
//  041_CustomFontDemo
//
//  Created by Nav on 04/12/26.
//

import SwiftUI
import UIKit

// Helper: print every font name that your ap can use. Run it once, read the console.
func printAllFonts() {
  for family in UIFont.familyNames.sorted() {
    print(family)
    for name in UIFont.fontNames(forFamilyName: family) {
      print("  \(name)")
    }
  }
}
struct CustomFontDemo: View {
    var body: some View {
      VStack(alignment: .leading, spacing: 12) {

        // 1.A font that already exist on every iphone (no files needed)
        Text("Avenir Next Bold")
          .font(.custom("Avenirnext-Bold", size: 24, relativeTo: .title2))

        // 2. Your own font after you added the file (example name)
        Text("Poppins Semibold")
          .font(.custom("Poppins-Semibold", size: 20, relativeTo: .title3))

        // 3. A wrong name does not crash swift Ui quietly shows the system font
        Text("wrong font name")
          .font(.custom("NoSuchFont", size: 20))

      }
      .padding()
      .onAppear{ printAllFonts() }

    }
}

#Preview {
    CustomFontDemo()
}
