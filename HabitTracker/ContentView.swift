//
//  ContentView.swift
//  HabitTracker
//
//  The main screen: a list of the user's habits.
//  Tap a habit to mark it done today.
//

import SwiftUI

struct ContentView: View {
    // @State means SwiftUI redraws the screen when this list changes.
    // For now we start with sample habits; later they will be saved on the phone.
    // "Read scriptures" was done the last 3 days, so it starts with a streak.
    @State private var habits: [Habit] = [
        Habit(name: "Read scriptures", icon: "📖",
              completedDates: [Date.daysAgo(1), Date.daysAgo(2), Date.daysAgo(3)]),
        Habit(name: "Drink 8 glasses of water", icon: "💧"),
        Habit(name: "Exercise", icon: "🏃‍♀️")
    ]

    // Controls whether the "New Habit" screen is showing
    @State private var showingAddHabit = false

    // How many habits are done today, for the summary at the top
    private var doneTodayCount: Int {
        habits.filter { $0.isDoneToday }.count
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    // $habits gives each row a binding, so tapping can change the habit
                    ForEach($habits) { $habit in
                        HabitRow(habit: habit)
                            .contentShape(Rectangle())      // makes the whole row tappable
                            .onTapGesture {
                                habit.toggleToday()
                            }
                    }
                } header: {
                    Text("\(doneTodayCount) of \(habits.count) done today")
                }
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

// One row in the list: emoji, name, streak, and a checkmark
struct HabitRow: View {
    let habit: Habit

    // Text for the streak, with "day" or "days"
    private var streakText: String {
        let days = habit.streak()
        if days == 0 {
            return "No streak yet"
        }
        return "🔥 \(days) \(days == 1 ? "day" : "days") in a row"
    }

    var body: some View {
        HStack(spacing: 12) {
            Text(habit.icon)
                .font(.largeTitle)

            VStack(alignment: .leading, spacing: 2) {
                Text(habit.name)
                    .font(.headline)
                Text(streakText)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()            // pushes the checkmark to the right

            // Filled green check when done today, empty circle when not
            Image(systemName: habit.isDoneToday ? "checkmark.circle.fill" : "circle")
                .font(.title2)
                .foregroundStyle(habit.isDoneToday ? .green : .secondary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
