//
//  Habit.swift
//  HabitTracker
//
//  The data for one habit the user wants to do every day.
//

import Foundation

struct Habit: Identifiable {
    let id = UUID()                 // a unique ID so the list can tell habits apart
    var name: String                // for example "Read scriptures"
    var icon: String                // an emoji shown next to the name
    var completedDates: [Date] = [] // the days the habit was marked done
}
