//
//  ContentView.swift
//  HabitTracking
//
//  Created by Student on 11/21/25.
//

import SwiftUI

struct habitItem: Identifiable, Codable {
    var id = UUID()
    let name: String
    let minutes: Int
    let details: String
}


class Habits: ObservableObject {
    @Published var items = [habitItem]() {
        didSet {
            if let encoded = try? JSONEncoder().encode(items) {
                UserDefaults.standard.set(encoded, forKey: "Items")
            }
        }
    }
    init() {
        if let savedItems = UserDefaults.standard.data(forKey: "Items") {
            if let decodedItems = try? JSONDecoder().decode([habitItem].self, from: savedItems) {
                items = decodedItems
                return
            }
        }
        items = []
    }
}

struct ContentView: View {
    @StateObject private var habits = Habits()
    @State private var showingAddHabit = false
    var body: some View {
        NavigationStack {
            List {
                ForEach(habits.items) { item in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(item.name)
                                .font(.headline)
                            
                            Text("\(item.minutes) minutes")
                        }
                        Spacer()
                        
                        NavigationLink {
                            DescriptionView(habit: item)
                        } label: {
                            Text("Details")
                                .padding(.leading, 150)
                        }
                    }
                }
                .onDelete(perform: removeItems)
            }
            .navigationTitle("Habit Tracking")
            .toolbar {
                Button("Add Habit", systemImage: "plus") {
                    showingAddHabit = true
                }
            }
            .sheet(isPresented: $showingAddHabit) {
                HabitView(habits: habits)
            }
        }
    }
    func removeItems(at offsets: IndexSet) {
        habits.items.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
