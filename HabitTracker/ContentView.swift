//
//  ContentView.swift
//  HabitTracker
//
//  The main screen: a list of the user's habits.
//

import SwiftUI

struct ContentView: View {
    // @State means SwiftUI redraws the screen when this list changes.
    // For now we start with sample habits; later the user will add their own.
    @State private var habits: [Habit] = [
        Habit(name: "Read scriptures", icon: "📖"),
        Habit(name: "Drink 8 glasses of water", icon: "💧"),
        Habit(name: "Exercise", icon: "🏃‍♀️")
    ]

    var body: some View {
        NavigationStack {
            // List creates one row for each habit in the array
            List(habits) { habit in
                HabitRow(habit: habit)
            }
            .navigationTitle("My Habits")
        }
    }
}

// One row in the list: the emoji and the habit name
struct HabitRow: View {
    let habit: Habit

    var body: some View {
        HStack(spacing: 12) {
            Text(habit.icon)
                .font(.largeTitle)
            Text(habit.name)
                .font(.headline)
            Spacer()            // pushes everything to the left
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
