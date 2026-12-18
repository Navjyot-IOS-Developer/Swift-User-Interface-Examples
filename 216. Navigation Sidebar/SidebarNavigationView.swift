//
//  SidebarNavigationView.swift
//  216. Navigation Sidebar
//
//  Created by Nav on 18/12/26.
//
import SwiftUI

enum SidebarItem: String, CaseIterable, Identifiable {                 // the sections of the app
  case inbox, favorites, archive, settings

  var id: Self { self }
  var title: String { rawValue.capitalized }
  var icon: String {
    switch self {
    case .inbox:     return "tray"
    case .favorites: return "star"
    case .archive:   return "archivebox"
    case .settings:  return "gearshape"
    }
  }
}

struct SidebarNavigationView: View {
  @State private var selection: SidebarItem? = .inbox                // the chosen section
  @State private var visibility = NavigationSplitViewVisibility.all  // show every column

  var body: some View {
    NavigationSplitView(columnVisibility: $visibility) {
      List(SidebarItem.allCases, selection: $selection) { item in
        Label(item.title, systemImage: item.icon)
      }
      .navigationTitle("Mail")
      .listStyle(.sidebar)                                          // the sidebar look
    } detail: {
      if let selection {
        Text("\(selection.title) screen")
          .font(.largeTitle)
          .navigationTitle(selection.title)
      } else {
        Text("Pick a section").foregroundStyle(.secondary)
      }
    }
    .navigationSplitViewStyle(.balanced)                              // columns share the width
  }
}

#Preview { SidebarNavigationView() }

// Output:
//   iPad: left: Mail with Inbox, Favorites, Archive and Settings (with icons).
//         right: "Inbox screen". Tap Archive: the right side shows "Archive screen".
//   iPhone: the sidebar is the first screen. Tapping a section pushes its detail.
