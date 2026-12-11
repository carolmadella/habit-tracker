//
//  HabitTrackerApp.swift
//  HabitTracker
//
//  The starting point of the app. It opens the tabs and sets up
//  SwiftData, which saves the habits and workouts on the phone.
//

import SwiftUI
import SwiftData

@main
struct HabitTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
        // Creates the storage for both models and shares it with every screen
        .modelContainer(for: [Habit.self, Workout.self])
    }
}
