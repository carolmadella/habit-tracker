//
//  ContentView.swift
//  HabitTracker
//
//  The main screen: a list of the user's habits.
//  Tap a habit to mark it done today. Swipe left to delete it.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    // @Query reads the saved habits from SwiftData, oldest first,
    // and updates the screen automatically when they change
    @Query(sort: \Habit.createdAt) private var habits: [Habit]

    // The model context is used to add and delete saved habits
    @Environment(\.modelContext) private var modelContext

    // Remembers (on the phone) whether the sample habits were already added
    @AppStorage("didAddSampleHabits") private var didAddSampleHabits = false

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
                    ForEach(habits) { habit in
                        HabitRow(habit: habit)
                            .contentShape(Rectangle())      // makes the whole row tappable
                            .onTapGesture {
                                habit.toggleToday()
                            }
                    }
                    .onDelete(perform: deleteHabits)        // swipe left to delete
                } header: {
                    if !habits.isEmpty {
                        Text("\(doneTodayCount) of \(habits.count) done today")
                    }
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
                AddHabitView()
            }
            // Message shown when there are no habits
            .overlay {
                if habits.isEmpty {
                    ContentUnavailableView(
                        "No habits yet",
                        systemImage: "checklist",
                        description: Text("Tap + to add your first habit.")
                    )
                }
            }
            .onAppear(perform: addSampleHabitsIfNeeded)
        }
    }

    // Delete the habits the user swiped away; SwiftData saves the change
    private func deleteHabits(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(habits[index])
        }
    }

    // On the very first launch only, add sample habits so the app isn't empty.
    // "Read scriptures" was done the last 3 days, so it starts with a streak.
    private func addSampleHabitsIfNeeded() {
        guard !didAddSampleHabits, habits.isEmpty else { return }
        modelContext.insert(Habit(name: "Read scriptures", icon: "📖",
                                  completedDates: [Date.daysAgo(1), Date.daysAgo(2), Date.daysAgo(3)]))
        modelContext.insert(Habit(name: "Drink 8 glasses of water", icon: "💧"))
        modelContext.insert(Habit(name: "Exercise", icon: "🏃‍♀️"))
        didAddSampleHabits = true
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
        .modelContainer(for: Habit.self, inMemory: true)
}
