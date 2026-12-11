//
//  Workout.swift
//  HabitTracker
//
//  The data for one logged workout, plus the logic to check the user's
//  input and to calculate the weekly summary. @Model saves it on the phone.
//

import Foundation
import SwiftData

@Model
final class Workout {
    var type: String    // for example "Running"
    var minutes: Int    // how long the workout lasted
    var date: Date      // the day of the workout
    var notes: String   // optional, for example "5K around the park"

    init(type: String, minutes: Int, date: Date, notes: String = "") {
        self.type = type
        self.minutes = minutes
        self.date = date
        self.notes = notes
    }

    // The workout types the user can choose from
    static let types = ["Walking", "Running", "Cycling", "Strength", "Yoga", "Swimming", "Other"]

    // An Apple SF Symbol icon for each workout type
    var icon: String {
        switch type {
        case "Walking": return "figure.walk"
        case "Running": return "figure.run"
        case "Cycling": return "figure.outdoor.cycle"
        case "Strength": return "dumbbell.fill"
        case "Yoga": return "figure.yoga"
        case "Swimming": return "figure.pool.swim"
        default: return "figure.mixed.cardio"
        }
    }

    // Input validation: returns a message explaining the problem,
    // or nil if the input is valid
    static func validationError(minutesText: String, date: Date, now: Date = Date()) -> String? {
        let trimmed = minutesText.trimmingCharacters(in: .whitespaces)
        if trimmed.isEmpty {
            return "Enter how many minutes you worked out."
        }
        guard let minutes = Int(trimmed) else {
            return "Minutes must be a whole number."
        }
        if minutes < 1 || minutes > 600 {
            return "Minutes must be between 1 and 600."
        }
        if date > now {
            return "The date can't be in the future."
        }
        return nil
    }

    // Weekly summary: how many workouts and minutes in the current week
    static func thisWeek(_ workouts: [Workout], calendar: Calendar = .current, now: Date = Date()) -> WorkoutSummary {
        guard let week = calendar.dateInterval(of: .weekOfYear, for: now) else {
            return WorkoutSummary(count: 0, minutes: 0)
        }
        let workoutsThisWeek = workouts.filter { week.contains($0.date) }
        let totalMinutes = workoutsThisWeek.reduce(0) { total, workout in total + workout.minutes }
        return WorkoutSummary(count: workoutsThisWeek.count, minutes: totalMinutes)
    }
}

// The result of the weekly summary calculation
struct WorkoutSummary {
    let count: Int
    let minutes: Int
}//
//  Workout.swift
//  HabitTracker
//
//  Created by Carol Madella on 12/11/26.
//

import Foundation
