//
//  FontStyleDemo.swift
//  019_FontStylesDemo
//
//  Created by Nav on 02/12/26.
//

import SwiftUI

struct FontStyleDemo: View {
    var body: some View {
      VStack(alignment: .leading, spacing: 6) {
        Text("largeTitle").font(.largeTitle)
        Text("title").font(.title)
        Text("title2").font(.title2)
        Text("title3").font(.title3)
        Text("headline").font(.headline)
        Text("body (default)") // no modifier = .body
        Text("callout").font(.callout)
        Text("subheadline").font(.subheadline)
        Text("footnote").font(.footnote)
        Text("caption2").font(.caption2)

        // a real example a title with a subtitle
        VStack(alignment: .leading) {
          Text("Weekly Report").font(.headline)
          Text("Updated 5 minutes ago")
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
        .padding(.top, 16)

      }
    }
}

#Preview {
    FontStyleDemo()
}
