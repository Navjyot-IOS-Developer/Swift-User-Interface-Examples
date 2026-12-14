//
//  DatePickerView.swift
//  173_DatePickerView
//
//  Created by Nav on 14/12/26.
//

import SwiftUI

struct DatePickerView: View {
  @State private var date = Date.now
  @State private var time = Date.now

    var body: some View {
      VStack(spacing: 16) {
        DatePicker("Date", selection: $date, displayedComponents: .date)

        DatePicker(
          "Time",
          selection: $time,
          displayedComponents: .hourAndMinute
        )
        DatePicker("Pick a day", selection: $date,
                   in: Date.now...,
                   displayedComponents: .date)
        .datePickerStyle(.graphical)

        Text("Selected: \(date.formatted(date: .long, time: .omitted))")
          .font(.headline)
      }
      .padding()
    }
}

#Preview {
    DatePickerView()
}
