//
//  ContentView.swift
//  HabitTracker
//
//  The main screen: a list of the user's habits.
//

import SwiftUI

struct ContentView: View {
    // @State means SwiftUI redraws the screen when this list changes.
    // For now we start with sample habits; later they will be saved on the phone.
    @State private var habits: [Habit] = [
        Habit(name: "Read scriptures", icon: "📖"),
        Habit(name: "Drink 8 glasses of water", icon: "💧"),
        Habit(name: "Exercise", icon: "🏃‍♀️")
    ]

    // Controls whether the "New Habit" screen is showing
    @State private var showingAddHabit = false

    var body: some View {
        NavigationStack {
            // List creates one row for each habit in the array
            List(habits) { habit in
                HabitRow(habit: habit)
            }
            .navigationTitle("My Habits")
            .toolbar {
                // The + button in the top right corner
                Button {
                    showingAddHabit = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            // Opens the second screen as a sheet that slides up
            .sheet(isPresented: $showingAddHabit) {
                AddHabitView(habits: $habits)
            }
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
