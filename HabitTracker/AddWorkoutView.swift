//
//  AddWorkoutView.swift
//  HabitTracker
//
//  A form to log a new workout, with input validation.
//

import SwiftUI
import SwiftData

struct AddWorkoutView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    // What the user picks and types on this screen
    @State private var type = Workout.types[0]
    @State private var minutesText = ""
    @State private var date = Date()
    @State private var notes = ""

    // The validation message, or nil when everything is valid.
    // The checking logic lives in the Workout model, not in this screen.
    private var errorMessage: String? {
        Workout.validationError(minutesText: minutesText, date: date)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Workout") {
                    Picker("Type", selection: $type) {
                        ForEach(Workout.types, id: \.self) { workoutType in
                            Text(workoutType)
                        }
                    }
                    TextField("Minutes", text: $minutesText)
                        .keyboardType(.numberPad)
                    // "in: ...Date()" means the user can't pick a future date
                    DatePicker("Date", selection: $date, in: ...Date(), displayedComponents: .date)
                }

                Section("Notes (optional)") {
                    TextField("For example: 5K around the park", text: $notes)
                }

                // Show the problem only after the user starts typing
                if let errorMessage, !minutesText.isEmpty {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Log Workout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    // Save only works when the input is valid
                    Button("Save") { save() }
                        .disabled(errorMessage != nil)
                }
            }
        }
    }

    // Save the workout on the phone and close this screen
    private func save() {
        guard let minutes = Int(minutesText.trimmingCharacters(in: .whitespaces)) else { return }
        let cleanNotes = notes.trimmingCharacters(in: .whitespacesAndNewlines)
        modelContext.insert(Workout(type: type, minutes: minutes, date: date, notes: cleanNotes))
        dismiss()
    }
}

#Preview {
    AddWorkoutView()
        .modelContainer(for: Workout.self, inMemory: true)
}
