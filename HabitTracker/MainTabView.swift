
//
//  MainTabView.swift
//  HabitTracker
//
//  The two tabs at the bottom of the app: Habits and Workouts.
//

import SwiftUI
import SwiftData

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Habits", systemImage: "checklist") {
                ContentView()
            }
            Tab("Workouts", systemImage: "figure.run") {
                WorkoutsView()
            }
        }
    }
}

#Preview {
    MainTabView()
        .modelContainer(for: [Habit.self, Workout.self], inMemory: true)
}
