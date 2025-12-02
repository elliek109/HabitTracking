//
//  Description.swift
//  HabitTracking
//
//  Created by Student on 12/1/25.
//

import SwiftUI

struct DescriptionView: View {
    
    let habit: habitItem
    
    
    var body: some View {
        ScrollView {
            VStack {
                Text("Habit -> \(habit.name)")
                    .font(.title.bold())
                    .padding()
                
                Text("\(habit.minutes) minutes")
                    .font(.title.bold())
                    .padding()
            }
            VStack() {
                Rectangle()
                    .frame(height: 2)
                    .padding(.vertical)
                
                Text("Description")
                    .font(.title.bold())
                    .padding(.bottom, 5)
                
                Text(habit.details)
                    .font(.headline)
                    .padding()
            }
        }
    }
}
#Preview {
    DescriptionView(habit: habitItem(name: "Reading", minutes: 30, details: "Read"))
}
