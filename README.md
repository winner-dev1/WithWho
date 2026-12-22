# WithWho

WithWho is a simple iOS app for keeping track of things you lend to other people: what you lent, who has it, and when it's due back.

## Features

- **Lent out:** See everything currently with a borrower. Overdue items appear first with an "Overdue" badge, and items due today are labelled "Due today". A summary at the top shows how many items are out and how many are overdue.
- **History:** Review returned items, most recent first, with the date each came back.
- **Add and edit items:** Record the item name, the borrower's name, an optional return date (defaults to one week from today), and optional notes. Name and borrower are required.
- **Return reminders:** If an item has a return date, WithWho sends a local notification at 9:00 AM that day. It asks for notification permission the first time it's needed.
- **Quick actions:** Swipe right on an item to mark it returned, or swipe left to delete it.
- **Private by design:** All data stays on your device. WithWho doesn't connect to any server.

## Screenshots

_Add screenshots here._

## Requirements

- Xcode 26 or later
- iOS 15.0 or later
- An iPhone or iPhone simulator

## Project Structure

```
WithWho/
├── WithWho.xcodeproj/
└── WithWho/
    ├── WithWhoApp.swift        # App entry point
    ├── ContentView.swift       # Tab bar (Lent out, History)
    ├── Models/
    │   └── LentItem.swift      # Item model and overdue/due-today logic
    ├── Store/
    │   └── ItemStore.swift     # Holds items and saves them as JSON
    ├── Services/
    │   └── ReminderScheduler.swift  # Local return-date notifications
    ├── Views/                  # SwiftUI screens and components
    ├── Preview/
    │   └── SampleData.swift    # Sample items for SwiftUI previews
    └── Assets.xcassets/        # App icon and colors
```

## How Data Is Stored

Items are saved as JSON in `lent-items.json` inside the app's Application Support folder. Previews use an in-memory store, so they never write to disk.

## Built With

- SwiftUI
- Combine
- UserNotifications
