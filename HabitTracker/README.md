# Overview

As a software engineer, I wanted to learn how to build a native iPhone app from scratch. I focused on Swift and SwiftUI, Apple's modern way to build user interfaces, and on SwiftData, Apple's framework for saving data on the device. My goal was to understand how an app's screens, its data, and its stored information work together.

To practice these skills, I built **Habit Tracker**, an iPhone app that helps the user build daily habits. The app has two screens:

* **My Habits (main screen):** shows every habit with its emoji, a 🔥 streak (how many days in a row it has been done), and a checkmark when it is done today. A summary at the top shows how many habits are done today, for example "2 of 4 done today".
* **New Habit:** a form where the user types a habit name and picks an emoji.

**How to use the app**

1. Tap a habit to mark it done for today. A green checkmark appears and the streak goes up. Tap it again to undo.
2. Tap **+** in the top right corner to add a new habit. Type a name, pick an emoji, and tap **Save**. The Save button only works when the name is valid: it cannot be empty, only spaces, or the same as an existing habit.
3. Swipe a habit to the left and tap **Delete** to remove it.

Habits are saved on the phone, so they are still there after the app is closed or the phone is turned off. The first time the app opens, it adds three sample habits so the list is not empty.

**How to run the app**

1. Open `HabitTracker.xcodeproj` in Xcode on a Mac.
2. At the top of Xcode, choose an iPhone simulator (for example iPhone 17).
3. Press **Cmd + R** to build and run the app.

My purpose for creating this app was to learn the basics of iOS development: building screens with SwiftUI, responding to what the user taps and types, moving between screens, checking user input, working with dates, and saving data so it lasts.

[Software Demo Video](http://youtube.link.goes.here)

# Development Environment

* **Xcode 26** - Apple's development tool, used to write the code, design the screens with the live preview, and build the app
* **iOS Simulator (iPhone 17, iOS 26.5)** - to run and test the app on the Mac
* **Git and GitHub** - version control

The app is written in **Swift** and uses these Apple frameworks:

* **SwiftUI** - to build the screens (`List`, `Form`, `NavigationStack`, toolbar buttons, and a sheet for the second screen) and to update the screen automatically when the data changes (`@State`, `@Query`)
* **SwiftData** - to save the habits on the phone (`@Model`, `modelContainer`, `modelContext`)
* **Foundation** - for dates and the `Calendar`, used to check whether a habit was done today and to count the streak

**How the code is organized**

| File | What it does |
|---|---|
| `HabitTrackerApp.swift` | Starts the app and sets up SwiftData storage for every screen |
| `Habit.swift` | The data for one habit (name, emoji, completed dates) and the logic to mark it done and count the streak |
| `ContentView.swift` | The main screen: the habit list, tap to mark done, swipe to delete, and the summary |
| `AddHabitView.swift` | The second screen: the form to add a habit, with input validation |

# Useful Websites

* [Apple - SwiftUI Tutorials](https://developer.apple.com/tutorials/swiftui)
* [Apple - Develop in Swift Tutorials](https://developer.apple.com/tutorials/develop-in-swift)
* [Apple Developer Documentation - SwiftUI](https://developer.apple.com/documentation/swiftui)
* [Apple Developer Documentation - SwiftData](https://developer.apple.com/documentation/swiftdata)
* [Apple Developer Documentation - Calendar](https://developer.apple.com/documentation/foundation/calendar)
* [The Swift Programming Language](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/)

# Future Work

* Send a daily reminder notification for habits that are not done yet
* Add a screen for each habit with a calendar of the days it was completed
* Let the user edit a habit's name and emoji
* Support habits that are not every day, such as three times a week
* Add a widget for the iPhone home screen

# AI Assistance

I used Claude (Anthropic's AI assistant) while building this project to help explain Swift, SwiftUI, and SwiftData concepts, review my code, and guide me through setting up Xcode. I tested every feature myself in the simulator and made the decisions about how the app works.