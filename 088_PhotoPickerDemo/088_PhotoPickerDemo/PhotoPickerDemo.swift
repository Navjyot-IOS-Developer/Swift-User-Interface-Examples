//  PhotoPickerDemo.swift
//  088_PhotoPickerDemo
//  Created by Nav on 09/12/26.
import SwiftUI
import PhotosUI

struct PhotoPickerDemo: View {
  @State private var selectedItem: PhotosPickerItem?     // what the user picked (not the image yet)
  @State private var profileImage: Image?                // the image we can show

  var body: some View {
    VStack(spacing: 24) {

      // Show the chosen picture, or a placeholder icon
      if let profileImage {
        profileImage
          .resizable()
          .scaledToFill()
          .frame(width: 160, height: 160)
          .clipShape(Circle())
          .overlay(Circle().stroke(Color.white, lineWidth: 4))
          .shadow(radius: 6)
      } else {
        Image(systemName: "person.crop.circle.fill")
          .font(.system(size: 140))
          .foregroundStyle(.secondary)
      }

      // The picker button
      PhotosPicker(selection: $selectedItem, matching: .images) {
        Label("Choose photo", systemImage: "photo.on.rectangle")
      }
      .buttonStyle(.borderedProminent)

      if profileImage != nil {
        Button("Remove photo", role: .destructive) {
          selectedItem = nil
          profileImage = nil
        }
      }
    }
    .padding()
    // When the user picks something, load the real picture in the background
    .onChange(of: selectedItem) { _, newItem in           // two-parameter version: iOS 17+
      Task {
        if let data = try? await newItem?.loadTransferable(type: Data.self),
           let uiImage = UIImage(data: data) {
          profileImage = Image(uiImage: uiImage)
        }
      }
    }
  }
}

#Preview { PhotoPickerDemo() }

// Output (simulator):
//   Before: a big grey person icon and a [ Choose photo ] button
//   Tap the button: the photo library opens. Pick a picture.
//   After: your picture in a circle with a white ring, and a red "Remove photo" button
