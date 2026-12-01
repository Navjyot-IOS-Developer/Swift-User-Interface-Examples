import SwiftUI

// Identifiable gives each item a stable, unique id
struct TaskItem: Identifiable {
  let id = UUID()
  var title: String
  var isDone = false
}

struct DynamicDemo: View {
  @State private var tasks = [
    TaskItem(title: "Learn SwiftUI"),
    TaskItem(title: "Build an app")
  ]
  @State private var newTitle = ""

  var body: some View {
    VStack {
      // Input row: add a new task
      HStack {
        TextField("New task", text: $newTitle)
          .textFieldStyle(.roundedBorder)
        Button("Add") {
          guard !newTitle.isEmpty else { return }    // ignore empty text
          tasks.append(TaskItem(title: newTitle))    // list updates by itself
          newTitle = ""
        }
      }
      .padding()

      List {
        // 1. ForEach over an array. $tasks gives a Binding to EACH task
        ForEach($tasks) { $task in
          HStack {
            Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
              .onTapGesture { task.isDone.toggle() }   // change the item itself
            Text(task.title)
              .strikethrough(task.isDone)
          }
        }
        .onDelete { offsets in                         // swipe left to delete
          tasks.remove(atOffsets: offsets)
        }

        // 2. ForEach over a fixed range needs an id
        HStack {
          ForEach(1...3, id: \.self) { number in
            Text("#\(number)")
          }
        }
      }
    }
  }
}

#Preview { DynamicDemo() }

// Output (canvas):
//   [ New task            ] [Add]
//   ○ Learn SwiftUI                <- tap the circle: ✔ and a line through the text
//   ○ Build an app                <- swipe left: Delete button
//   #1  #2  #3
// Type "Test", press Add -> a new row "○ Test" appears at the bottom.

