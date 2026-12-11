//
//  WorkoutsView.swift
//  HabitTracker
//
//  The Workouts tab: the weekly summary and the list of saved workouts.
//

import SwiftUI
import SwiftData

struct WorkoutsView: View {
    // The saved workouts, newest first
    @Query(sort: \Workout.date, order: .reverse) private var workouts: [Workout]
    @Environment(\.modelContext) private var modelContext

    // Controls whether the "Log Workout" screen is showing
    @State private var showingAddWorkout = false

    // This week's totals, calculated by the Workout model
    private var summary: WorkoutSummary {
        Workout.thisWeek(workouts)
    }

    var body: some View {
        NavigationStack {
            List {
                if !workouts.isEmpty {
                    Section("This week") {
                        HStack {
                            SummaryItem(value: "\(summary.count)",
                                        label: summary.count == 1 ? "workout" : "workouts")
                            Spacer()
                            SummaryItem(value: "\(summary.minutes)", label: "minutes")
                        }
                        .padding(.vertical, 4)
                    }
                }

                Section {
                    ForEach(workouts) { workout in
                        WorkoutRow(workout: workout)
                    }
                    .onDelete(perform: deleteWorkouts)      // swipe left to delete
                } header: {
                    if !workouts.isEmpty {
                        Text("All workouts")
                    }
                }
            }
            .navigationTitle("Workouts")
            .toolbar {
                Button {
                    showingAddWorkout = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddWorkout) {
                AddWorkoutView()
            }
            // Message shown when there are no workouts
            .overlay {
                if workouts.isEmpty {
                    ContentUnavailableView(
                        "No workouts yet",
                        systemImage: "figure.run",
                        description: Text("Tap + to log your first workout.")
                    )
                }
            }
        }
    }

    // Delete the workouts the user swiped away; SwiftData saves the change
    private func deleteWorkouts(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(workouts[index])
        }
    }
}

// A reusable box with a big number and a small label, used in the summary
struct SummaryItem: View {
    let value: String
    let label: String

    var body: some View {
        VStack(alignment: .leading) {
            Text(value)
                .font(.title.bold())
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

// One row in the list: icon, type, notes, minutes, and date
struct WorkoutRow: View {
    let workout: Workout

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: workout.icon)
                .font(.title2)
                .foregroundStyle(.orange)
                .frame(width: 36)

            VStack(alignment: .leading, spacing: 2) {
                Text(workout.type)
                    .font(.headline)
                if !workout.notes.isEmpty {
                    Text(workout.notes)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(workout.minutes) min")
                    .font(.headline)
                Text(workout.date, format: .dateTime.month(.abbreviated).day())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    WorkoutsView()
        .modelContainer(for: Workout.self, inMemory: true)
}
