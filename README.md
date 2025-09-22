# VoiceDating

VoiceDating is a SwiftUI-based dating application for iOS. This project serves as a template for a modern dating app with a clean, tab-based interface and a well-defined theme.

## Features

- **Tab-Based Navigation:** The app uses a main tab bar for easy navigation between the core sections.
- **Cards:** A placeholder for a card-swiping interface to browse user profiles.
- **Bonfire:** A placeholder for a group or social feature.
- **Matches:** A dedicated section to view and manage user matches.
- **Profile:** A screen for users to view and edit their profiles.
- **Custom Theme:** The app features a custom theme with a defined color palette, fonts, and spacing for a consistent user experience.

## Getting Started

To get started with this project, you'll need Xcode and the iOS SDK.

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   ```
2. **Open the project in Xcode:**
   ```bash
   open VoiceDating/VoiceDating.xcodeproj
   ```
3. **Build and run the project:**
   - Select a simulator or a connected device.
   - Click the "Run" button or press `Cmd+R`.

## Project Structure

The project is organized into the following directories:

- `VoiceDating/`: The main project directory.
  - `VoiceDatingApp.swift`: The entry point of the application.
  - `ContentView.swift`: The main view of the app.
  - `UI/`: Contains the UI components, organized into `Tabs` and `Screens`.
  - `Theme/`: Includes `AppTheme.swift`, which defines the app's color palette, fonts, and styling.
  - `Assets.xcassets/`: Contains the app's assets, such as images and icons.

## Theme and Styling

The app's visual design is defined in `Theme/AppTheme.swift`. This file includes:

- **`AppColor`:** An enumeration of the app's color palette, including primary, secondary, and accent colors.
- **`Radius`:** Defines the corner radius values for UI elements.
- **`Spacing`:** Defines the spacing values for layout and padding.
- **`AppFont`:** Provides custom font styles for titles and body text.


