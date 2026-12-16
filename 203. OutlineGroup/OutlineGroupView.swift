//
//  OutlineGroupView.swift
//  203. OutlineGroup
//
//  Created by Nav on 16/12/26.
//

import SwiftUI

struct FileItem: Identifiable {
  let id = UUID()
  let name: String
  var children: [FileItem]? = nil            // nil = a file, an array = a folder with items inside
}

struct OutlineGroupView: View {
  private let files = [
    FileItem(name: "Documents", children: [
      FileItem(name: "CV.pdf"),
      FileItem(name: "Photos", children: [
        FileItem(name: "trip.jpg"),
        FileItem(name: "family.jpg")
      ])
    ]),
    FileItem(name: "Music", children: [FileItem(name: "song.mp3")]),
    FileItem(name: "notes.txt")
  ]

  var body: some View {
    List {
      OutlineGroup(files, children: \.children) { item in      // follows the .children path
        Label(item.name, systemImage: item.children == nil ? "doc" : "folder")
      }
    }
  }
}

#Preview { OutlineGroupView() }

// Output:
//   > 📁 Documents          <- tap the arrow: CV.pdf and Photos appear, indented
//       📄 CV.pdf
//     > 📁 Photos        <- tap again: trip.jpg and family.jpg
//   > 📁 Music
//     📄 notes.txt        <- no arrow: a file has no children
