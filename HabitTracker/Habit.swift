//
//  Habit.swift
//  HabitTracker
//
//  The data for one habit the user wants to do every day,
//  plus the logic to mark it done and count the streak.
//  @Model tells SwiftData to save habits on the phone.
//

import Foundation
import SwiftData

@Model
final class Habit {
    var name: String            // for example "Read scriptures"
    var icon: String            // an emoji shown next to the name
    var completedDates: [Date]  // the days the habit was marked done
    var createdAt: Date         // when the habit was added, used to keep the list in order

    init(name: String, icon: String, completedDates: [Date] = []) {
        self.name = name
        self.icon = icon
        self.completedDates = completedDates
        self.createdAt = Date()
    }

    // True if the habit was done on the given day (any time that day)
    func isDone(on day: Date, calendar: Calendar = .current) -> Bool {
        completedDates.contains { calendar.isDate($0, inSameDayAs: day) }
    }

    // True if the habit was done today
    var isDoneToday: Bool {
        isDone(on: Date())
    }

    // How many days in a row the habit has been done, counting back from today.
    // If it isn't done yet today, the streak continues from yesterday.
    func streak(calendar: Calendar = .current) -> Int {
        var day = calendar.startOfDay(for: Date())
        if !isDone(on: day, calendar: calendar) {
            guard let yesterday = calendar.date(byAdding: .day, value: -1, to: day) else { return 0 }
            day = yesterday
        }

        var count = 0
        // Keep going back one day at a time until we find a day that was missed
        while isDone(on: day, calendar: calendar) {
            count += 1
            guard let previousDay = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previousDay
        }
        return count
    }

    // Mark the habit done today, or undo it if it was already done.
    // SwiftData saves the change automatically.
    func toggleToday(calendar: Calendar = .current) {
        let today = calendar.startOfDay(for: Date())
        if isDone(on: today, calendar: calendar) {
            completedDates.removeAll { calendar.isDate($0, inSameDayAs: today) }
        } else {
            completedDates.append(today)
        }
    }
}

extension Date {
    // A date a number of days before today, used for the sample habits
    static func daysAgo(_ days: Int) -> Date {
        let today = Calendar.current.startOfDay(for: Date())
        return Calendar.current.date(byAdding: .day, value: -days, to: today) ?? today
    }
}
