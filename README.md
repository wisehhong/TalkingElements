# Talking Elements

Talking Elements is an iOS Swift app that helps students explore the periodic table with voice-first interactions.

Built for the **2025 Apple Swift Student Challenge**, the app combines visual learning with speech technologies so users can find and hear element information quickly.

## Highlights

- Interactive periodic table browsing
- Voice-based element search with speech recognition
- Spoken element reading with text-to-speech
- Favorites tab for saving important elements
- Simple tab-based navigation for quick access

## Tech Stack

- Swift 6
- SwiftUI
- AVFoundation (speech synthesis)
- Speech framework (speech-to-text)
- iOS 16+

## Project Structure

- `TalkingElements.swiftpm/TalkingElements.swiftpm/MyApp.swift`: App entry point
- `TalkingElements.swiftpm/TalkingElements.swiftpm/MainView.swift`: Splash screen + tab navigation
- `TalkingElements.swiftpm/TalkingElements.swiftpm/PeriodicTableView.swift`: Periodic table UI
- `TalkingElements.swiftpm/TalkingElements.swiftpm/SearchView.swift`: Search experience
- `TalkingElements.swiftpm/TalkingElements.swiftpm/FavoritesView.swift`: Favorite elements
- `TalkingElements.swiftpm/TalkingElements.swiftpm/SpeechRecognizer.swift`: Voice transcription logic
- `TalkingElements.swiftpm/TalkingElements.swiftpm/ElementView.swift`: Element detail presentation
- `TalkingElements.swiftpm/TalkingElements.swiftpm/Data.swift`: Element data model/content

## Run

1. Open the Swift Playgrounds package in Xcode.
2. Build and run on an iOS simulator or device.
3. Grant microphone and speech recognition permissions when prompted.

## Project Goal

Talking Elements is designed to make chemistry learning more accessible and engaging by allowing users to search and listen, not just read and tap.
