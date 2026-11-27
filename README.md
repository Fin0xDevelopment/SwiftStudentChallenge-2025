# 🥗 InsulineRecipe — Swift Student Challenge 2025

<p align="center">
  <b>A comprehensive iOS cookbook and cooking companion built with SwiftUI, ActivityKit, and WidgetKit.</b>
</p>

---

## 📌 Overview

**InsulineRecipe** was created as a submission for the **Apple Swift Student Challenge 2025**. It is designed to assist individuals in preparing balanced, diabetic-friendly meals with ease. The app combines a curated collection of healthy recipes, an AI-powered custom recipe generator, a shared shopping list, and an interactive kitchen timer with **Dynamic Island** and **Live Activity** support.

---

## ✨ Features

- 📖 **Curated Healthy Recipes**: Fast access to balanced meal ideas (Baked Salmon, Grilled Chicken, Avocado bowls, healthy puddings, and more) with step-by-step instructions.
- 🍳 **AI Recipe Finder**: Generate personalized meal suggestions based on ingredients in your fridge using the Tasty API (RapidAPI).
- 🛒 **Shared Shopping List**: Add and manage grocery items in real time, synced with iOS widgets via **App Groups** and shared `UserDefaults`.
- ⏱️ **Kitchen Timer with Live Activities**: Cooking countdown timer featuring real-time updates on the **Dynamic Island** and Lock Screen using Apple's **ActivityKit**.
- 🧩 **Interactive Widgets**: Home Screen and Control widgets created with **WidgetKit** and **AppIntents**.
- 🔔 **Audio Alerts**: Audio cues powered by **AVFoundation** to ensure meals are never overcooked.

---

## 🛠️ Tech Stack & Frameworks

- **Language**: Swift 6
- **UI Framework**: SwiftUI
- **Multitasking & System Integration**:
  - `ActivityKit` (Dynamic Island & Lock Screen Live Activities)
  - `WidgetKit` & `AppIntents` (Control widgets & Home Screen widgets)
- **Networking**: `URLSession` (REST API integration)
- **Data Sharing**: App Groups & `UserDefaults` (cross-target data sharing between the app and extensions)
- **Media**: `AVFoundation`

---

## 🚀 Getting Started

### Prerequisites

- macOS Sonoma 14.0 or later (macOS Sequoia recommended)
- **Xcode 16.0+**
- iOS 17.0+ Simulator or physical device (iPhone 14 Pro or newer recommended for Dynamic Island testing)

### Installation & Setup

1. **Clone the repository**:
   ```bash
   git clone https://github.com/<your-username>/InsulineRecipe.git
   cd InsulineRecipe
   ```

2. **Open the project in Xcode**:
   ```bash
   open SwiftStudent.xcodeproj
   ```

3. **Configure Code Signing**:
   - In Xcode, select the **SwiftStudent** project in the Project Navigator.
   - For both the main target (`SwiftStudent`) and widget targets (`RecipeWidget`, `TimerLiveActivity`), navigate to **Signing & Capabilities**.
   - Select your personal Apple Developer Team under **Team**.

4. **Add RapidAPI Key (for Recipe Generator)**:
   - Obtain a free API key from [RapidAPI — Tasty API](https://rapidapi.com/apidojo/api/tasty).
   - Open `SwiftStudent/RecipeAIService.swift`.
   - Replace `"YOUR_RAPIDAPI_KEY"` with your key:
     ```swift
     private let apiKey = "YOUR_ACTUAL_API_KEY"
     ```

5. **Build and Run**:
   - Choose an iOS 17/18 Simulator (e.g., iPhone 16 Pro) or your connected physical device.
   - Press `Cmd + R` to build and run.

---

## 👤 Author

**Bartłomiej Kędzierski**  
- Project for **Swift Student Challenge 2025**  
- GitHub: [@Finox](https://github.com/) *(or your GitHub handle)*

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
