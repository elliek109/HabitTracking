//
//  HabitView.swift
//  HabitTracking
//
//  Created by Student on 11/24/25.
//

import SwiftUI

struct HabitView: View {
    @Environment(\.dismiss) var dismiss

    @State private var minutes = 0
    @State private var details = ""
    @State private var title = "New Habit"
    
    @ObservedObject var habits = Habits()
    
    let minute = [5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60]
    
    var body: some View {
        NavigationStack {
            Form {
                Picker("Minutes", selection: $minutes) {
                    ForEach(minute, id: \.self) { minutes in 
                        Text("\(minutes)")
                    }
                }
                
                TextField("Details", text: $details, axis: .vertical)
                    .lineLimit(5, reservesSpace: true)
                    .padding()
                
            }
            .navigationTitle($title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                Button("Save") {
                    let item = habitItem(name: title, minutes: minutes, details: details)
                    habits.items.append(item)
                    dismiss()
                }
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }
}



#Preview {
    HabitView(habits: Habits())
}
