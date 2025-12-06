# WeatherApp (iOS MVVM-C Coding Challenge)

This repository contains a small iOS weather app implemented for a coding challenge.  
The goal is to show clean architecture (**MVVM-C**), use of **UIKit + SwiftUI**, **no storyboards**, **dependency injection**, and basic **unit tests** — not to ship a production-ready App Store app.

> The app uses the [OpenWeatherMap](https://openweathermap.org/) API for weather data.

---

## Features

- Search weather by **US city name**
- Automatically load the **last searched city** on app launch
- Ask for **location permission** and, if granted, show weather for the **current location**
- Display key weather details (city, temperature, description)
- Download and show the **weather icon**, with a simple in‑memory cache
- Error handling with **user‑friendly messages**
- Portrait + landscape support via responsive SwiftUI layouts
- No third‑party libraries

---

## Tech Stack & Architecture

- **Language:** Swift 5+
- **UI:** UIKit (for coordinators/navigation) + SwiftUI (for screens)
- **Architecture:** MVVM + Coordinator
- **Dependency Injection:** Constructor injection for all services (WeatherService, PersistenceService, etc.)
- **Networking:** URLSession (no external dependencies)
- **Persistence:** UserDefaults for storing the last searched city
- **Location:** CoreLocation wrapped in a simple `LocationService`
- **Tests:** Basic unit tests for `WeatherSearchViewModel` with a mocked `WeatherService`

---

## Project Structure

```text
WeatherApp/
  README.md
  Sources/
    Application/
      AppDelegate.swift
      SceneDelegate.swift
      AppCoordinator.swift

    Coordinators/
      WeatherCoordinator.swift

    Models/
      WeatherResponse.swift
      WeatherError.swift

    Services/
      WeatherService.swift
      ImageCache.swift
      PersistenceService.swift
      LocationService.swift

    ViewModels/
      WeatherSearchViewModel.swift

    Views/
      SearchView.swift
      WeatherDetailView.swift

  Tests/
    WeatherSearchViewModelTests.swift
```

---

## How It Works

### 1. Startup & Coordinators

- `AppDelegate` + `SceneDelegate` create a `UIWindow`.
- `AppCoordinator` is created with this window. It sets up shared services:
  - `WeatherService` (network client for OpenWeatherMap)
  - `PersistenceService` (last city)
  - `LocationService` (location permission & coordinates)
- `AppCoordinator` creates a `UINavigationController` and starts the `WeatherCoordinator`.
- `WeatherCoordinator` builds the `WeatherSearchViewModel` and SwiftUI `SearchView`, wraps it in `UIHostingController`, and pushes it onto the navigation stack.

### 2. MVVM Flow

- The user types a city name and taps **Search**.
- `SearchView` calls `viewModel.search()`.
- `WeatherSearchViewModel`:
  - Validates input
  - Calls `WeatherService.fetchWeather(forCity:)`
  - Handles errors and exposes:
    - `isLoading`
    - `weather` (a `WeatherResponse` model)
    - `errorMessage`
- `SearchView` listens to `@Published` properties and updates the UI.

### 3. Location Flow

- On launch, `WeatherSearchViewModel`:
  - Loads the `lastCity` from `PersistenceService` and performs an initial search (if present).
- If desired, `WeatherCoordinator` or the ViewModel can also:
  - Ask `LocationService` for permission.
  - On success, call `WeatherService.fetchWeather(latitude:longitude:)`.

*(To keep the sample focused, location wiring is kept small and testable; you can easily extend it.)*

### 4. Icon Caching

- `WeatherService` returns an icon code (e.g., `01d`).
- `SearchView` can call into a small helper that checks `ImageCache` (an `NSCache` wrapper) and only downloads if needed.
- This satisfies the “simple icon cache” requirement without introducing too much complexity.

---

## Setup Instructions

1. **Clone or download** this repository.
2. Open Xcode and create a new **iOS App** project named `WeatherApp` (UIKit lifecycle, no storyboard), or reuse an existing one.
3. Copy the contents of the `Sources/` and `Tests/` folders from this repo into your Xcode project:
   - Add them to the appropriate targets.
4. Create a free account on [OpenWeatherMap](https://openweathermap.org/) and obtain an API key.
5. Replace the placeholder in `WeatherService`:

```swift
private let apiKey = "<YOUR_API_KEY_HERE>"
```

6. Build & run on Simulator or device.

> Note: This repo is intentionally minimal so the reviewer can quickly scan the architecture and code.

---

## Testing

1. In Xcode, select the **WeatherApp** scheme.
2. Press **⌘U** to run all tests.
3. `WeatherSearchViewModelTests` uses a `MockWeatherService` to verify:
   - Success path populates `weather`
   - Error path populates `errorMessage`
   - Loading state is handled correctly

---

## Design Choices

- **MVVM-C:**  
  Keeps view controllers (and SwiftUI views) slim and testable. Coordinators own navigation and object graph wiring.
- **UIKit + SwiftUI:**  
  Uses `UIHostingController` so we can enjoy SwiftUI’s layout + preview benefits while still honoring the “UIKit + SwiftUI, no storyboards” requirement.
- **Dependency Injection:**  
  All services are passed via initializers, which makes them easy to mock in unit tests.
- **Simple Persistence & Cache:**  
  `UserDefaults` and `NSCache` are adequate for this small app and simple to reason about in an interview setting.

---

## Possible Enhancements

If this were a longer task or a production app, I would consider:

- Adding a proper coordinates‑based “current location” screen.
- Adding more detailed weather (wind, feels like, high/low, etc.).
- Introducing a more robust persistence layer (e.g. Core Data or SQLite).
- More thorough unit and snapshot tests.
- Localization into multiple languages and full accessibility audit.

---
Author

Aravind Chowdary Koya
Senior iOS / Frontend Engineer
Experienced in Swift, SwiftUI, React, React Native, MVVM-C, Micro-Frontends, and Cloud-native architectures.
Passionate about building scalable apps, clean architecture, and intuitive user experiences.