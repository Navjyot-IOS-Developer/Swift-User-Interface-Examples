import SwiftUI

struct ListBackgroundDemo: View {
  @State private var showSheet = false
  private let items = ["Inbox", "Drafts", "Sent", "Archive"]

  var body: some View {
    NavigationStack {
      List {
        ForEach(items, id: \.self) { item in
          Text(item)
            .listRowBackground(Color.blue.opacity(0.12))     // color of each row
        }
      }
      .scrollContentBackground(.hidden)                           // 1. hide the default grey
      .background(                                                // 2. now OUR background shows
        LinearGradient(colors: [Color.mint.opacity(0.35), Color.blue.opacity(0.35)],
                       startPoint: .top, endPoint: .bottom)
      )
      .navigationTitle("Mail")
      .toolbarBackground(.visible, for: .navigationBar)           // always show the bar color
      .toolbarBackground(Color.blue.opacity(0.15), for: .navigationBar)
      .toolbar {
        Button("Info") { showSheet = true }
      }
      .sheet(isPresented: $showSheet) {
        Text("A sheet with a frosted background")
          .font(.title3)
          .padding()
          .presentationDetents([.medium])
          .presentationBackground(.ultraThinMaterial)         // iOS 16.4+
      }
    }
  }
}

#Preview { ListBackgroundDemo() }

// Output (canvas):
//   Navigation bar with a light blue tint and the title "Mail", an "Info" button on the right
//   A mint-to-blue gradient page, and four rows (Inbox, Drafts, Sent, Archive) in pale blue
//   Tap Info: a half-height sheet slides up with a frosted glass look

