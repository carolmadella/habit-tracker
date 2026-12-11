# Overview

As a software engineer, I wanted to learn how to build a native iPhone app from scratch. I focused on Swift and SwiftUI, Apple's modern way to build user interfaces, and on SwiftData, Apple's framework for saving data on the device. My goal was to understand how an app's screens, its data, and its stored information work together, and how to keep the app's logic separate from its screens.

To practice these skills, I built **FitHabit**, an iPhone app for building healthy daily habits and logging workouts. The app has two tabs and two forms:

* **Habits tab:** shows every daily habit with its emoji, a 🔥 streak (how many days in a row it has been done), and a checkmark when it is done today. A summary at the top shows how many habits are done today, for example "2 of 4 done today".
* **New Habit form:** the user types a habit name and picks an emoji.
* **Workouts tab:** shows a weekly summary (number of workouts and total minutes this week) and a list of every logged workout, newest first.
* **Log Workout form:** the user picks a workout type, enters the minutes and the date, and can add a note.

| Habits | New Habit | Workouts | Log Workout |
|---|---|---|---|
| ![Habits tab](screenshots/habits.png) | ![New Habit form](screenshots/add-habit.png) | ![Workouts tab](screenshots/workouts.png) | ![Log Workout form](screenshots/log-workout.png) |

**How to use the app**

1. **Habits:** tap a habit to mark it done for today. A green checkmark appears and the streak goes up. Tap it again to undo. Tap **+** to add a habit.
2. **Workouts:** tap **+** to log a workout. Choose the type (Walking, Running, Cycling, Strength, Yoga, Swimming, or Other), enter the minutes, choose the date, and tap **Save**.
3. Swipe a habit or a workout to the left and tap **Delete** to remove it.

Everything is saved on the phone, so habits and workouts are still there after the app is closed or the phone is turned off. The first time the app opens, it adds three sample habits so the list is not empty.

**Input validation**

* A habit name cannot be empty, only spaces, or the same as an existing habit (upper and lower case are treated the same).
* Workout minutes must be a whole number from 1 to 600, and the date cannot be in the future.
* The **Save** button stays disabled until the input is valid, and a red message explains the problem.

**Requirements and installation**

* A Mac with **Xcode 26** or later
* **iOS 18.0 or later** (iPhone or the iOS Simulator)

1. Clone this repository: `git clone https://github.com/carolmadella/habit-tracker.git`
2. Open `HabitTracker.xcodeproj` in Xcode.
3. At the top of Xcode, choose an iPhone simulator (for example iPhone 17) or a connected iPhone.
4. Press **Cmd + R** to build and run the app.

My purpose for creating this app was to learn the basics of iOS development: building screens with SwiftUI, responding to what the user taps and types, moving between tabs and forms, checking user input, working with dates, and saving data so it lasts.

[Software Demo Video](http://youtube.link.goes.here)

# Development Environment

* **Xcode 26** - Apple's development tool, used to write the code, design the screens with the live preview, and build the app
* **iOS Simulator (iPhone 17, iOS 26.5)** - to run and test the app on the Mac
* **Git and GitHub** - version control

The app is written in **Swift** and uses these Apple frameworks:

* **SwiftUI** - to build the screens (`TabView`, `List`, `Form`, `NavigationStack`, toolbar buttons, and sheets for the forms) and to update the screens automatically when the data changes (`@State`, `@Query`)
* **SwiftData** - to save the habits and workouts on the phone (`@Model`, `modelContainer`, `modelContext`, `@Query`)
* **Foundation** - for dates and the `Calendar`, used to check whether a habit was done today, count streaks, and find the current week

**App architecture**

The app separates its **data and logic** (the models) from its **screens** (the views). The screens only display data and react to the user; the rules live in the models, which makes them easier to test and change.

| Layer | File | What it does |
|---|---|---|
| App | `HabitTrackerApp.swift` | Starts the app and creates the SwiftData storage for both models |
| Model | `Habit.swift` | A habit's name, emoji, and completed dates; the logic to mark it done today and calculate the streak |
| Model | `Workout.swift` | A workout's type, minutes, date, and notes; the input validation and the weekly summary calculation |
| View | `MainTabView.swift` | The two tabs: Habits and Workouts |
| View | `ContentView.swift` | The Habits tab: the habit list, tap to mark done, swipe to delete |
| View | `AddHabitView.swift` | The New Habit form with input validation |
| View | `WorkoutsView.swift` | The Workouts tab: the weekly summary and the workout list, plus reusable `SummaryItem` and `WorkoutRow` views |
| View | `AddWorkoutView.swift` | The Log Workout form with input validation |

**How streaks are calculated:** the app stores the date of every day a habit was completed, instead of keeping a counter. To find the streak, it starts at today and goes back one day at a time, counting each completed day, and stops at the first missed day. If the habit is not done yet today, the streak continues from yesterday, so it does not reset in the morning. Tapping a habit twice on the same day removes the check-in instead of adding a second one, so a day is never counted twice.

# Useful Websites

* [Apple - SwiftUI Tutorials](https://developer.apple.com/tutorials/swiftui)
* [Apple - Develop in Swift Tutorials](https://developer.apple.com/tutorials/develop-in-swift)
* [Apple Developer Documentation - SwiftUI](https://developer.apple.com/documentation/swiftui)
* [Apple Developer Documentation - SwiftData](https://developer.apple.com/documentation/swiftdata)
* [Apple Developer Documentation - Calendar](https://developer.apple.com/documentation/foundation/calendar)
* [Apple - SF Symbols](https://developer.apple.com/sf-symbols/)
* [The Swift Programming Language](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/)

# Future Work

* Send a daily reminder notification for habits that are not done yet
* Add a chart of workout minutes per week
* Add a screen for each habit with a calendar of the days it was completed
* Let the user edit habits and workouts
* Support habits that are not every day, such as three times a week
* Add unit tests for the streak, validation, and weekly summary logic

# AI Assistance

I used Claude (Anthropic's AI assistant) while building this project to help explain Swift, SwiftUI, and SwiftData concepts, review my code, and guide me through setting up Xcode. I tested every feature myself in the simulator and made the decisions about how the app works.