//
//  CustomBackButtonView.swift
//  223. Back Button Customization
//
//  Created by Nav on 20/12/26.
//

import SwiftUI

struct CustomBackButtonView: View {
  var body: some View {
    NavigationStack {
      NavigationLink("Open detail") { BackDetailView() }
        .navigationTitle("Home")
    }
  }
}

struct BackDetailView: View {
  @Environment(\.dismiss) private var dismiss                       // the action that goes back

  var body: some View {
    Text("Detail screen")
      .font(.title2)
      .navigationTitle("Detail")
      .navigationBarBackButtonHidden(true)                      // hide the system back button
      .toolbar {
        ToolbarItem(placement: .topBarLeading) {              // (17) older: .navigationBarLeading
          Button {
            dismiss()                                     // go back
          } label: {
            Label("Home", systemImage: "chevron.left")
          }
        }
      }
  }
}

#Preview { CustomBackButtonView() }

// Output: tap Open detail. The detail screen shows our own "< Home" button at the top left
// instead of the system back button. Tapping it goes back.
