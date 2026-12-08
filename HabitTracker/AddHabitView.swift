//
//  AddHabitView.swift
//  HabitTracker
//
//  The second screen: a form to add a new habit.
//

import SwiftUI
import SwiftData

struct AddHabitView: View {
    // The saved habits, used to check for duplicate names
    @Query private var habits: [Habit]

    // The model context is used to save the new habit
    @Environment(\.modelContext) private var modelContext

    // dismiss() closes this screen
    @Environment(\.dismiss) private var dismiss

    // What the user types and picks on this screen
    @State private var name = ""
    @State private var icon = "⭐️"

    // The emojis the user can choose from
    private let icons = ["⭐️", "📖", "💧", "🏃‍♀️", "🧘‍♀️", "🥗", "😴", "✍️", "🎵", "🙏"]

    // The name without extra spaces at the start or end
    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    // True if a habit with this name already exists (ignoring upper/lower case)
    private var isDuplicate: Bool {
        habits.contains { $0.name.lowercased() == trimmedName.lowercased() }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("For example: Walk 20 minutes", text: $name)
                } header: {
                    Text("Habit name")
                } footer: {
                    // Input validation message
                    if isDuplicate {
                        Text("You already have a habit with this name.")
                            .foregroundStyle(.red)
                    }
                }

                Section("Icon") {
                    // A grid of emojis, 5 per row; the chosen one is highlighted
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 12) {
                        ForEach(icons, id: \.self) { emoji in
                            Text(emoji)
                                .font(.largeTitle)
                                .padding(6)
                                .background(icon == emoji ? Color.accentColor.opacity(0.25) : Color.clear)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .onTapGesture { icon = emoji }
                        }
                    }
                }
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    // Save only works when the name is valid
                    Button("Save") { save() }
                        .disabled(trimmedName.isEmpty || isDuplicate)
                }
            }
        }
    }

    // Save the new habit on the phone and close this screen
    private func save() {
        modelContext.insert(Habit(name: trimmedName, icon: icon))
        dismiss()
    }
}

#Preview {
    AddHabitView()
        .modelContainer(for: Habit.self, inMemory: true)
}
