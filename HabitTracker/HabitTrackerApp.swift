//
//  HabitTrackerApp.swift
//  HabitTracker
//
//  The starting point of the app. It opens the main screen and sets up
//  SwiftData, which saves the habits on the phone.
//

import SwiftUI
import SwiftData

@main
struct HabitTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // Creates the storage for Habit and shares it with every screen
        .modelContainer(for: Habit.self)
    }
}
