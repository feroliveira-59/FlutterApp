# Blueprint: Flutter AI App

## Overview

This document outlines the design, features, and development plan for a modern Flutter application developed with AI assistance. The goal is to create a visually appealing, well-structured, and maintainable application.

## Style, Design, and Features

### Version 1.0 (Current)

*   **Initial Setup:** Default Flutter counter application.

### Version 2.0 (This Update)

*   **Project Structure:**
    *   `lib/main.dart`: Main application entry point.
    *   `blueprint.md`: Project documentation.
*   **Architecture:**
    *   **State Management:** Using `provider` for theme management.
    *   **Dependency Injection:** `provider` will be used to provide the `ThemeProvider` to the widget tree.
*   **UI and Design:**
    *   **Theming:**
        *   Centralized theme management in `lib/main.dart`.
        *   Support for **Light and Dark modes** with a user-toggle.
        *   **Color Palette:** Based on Material 3 `ColorScheme.fromSeed` with `Colors.deepPurple` as the seed color for a consistent and modern look.
        *   **Typography:** Using `google_fonts` (`Oswald` for headlines, `Roboto` for titles, and `Open Sans` for body text) to create a clean and readable hierarchy.
        *   **Component Styling:** Custom themes for `AppBar` and `ElevatedButton`.
    *   **Layout:**
        *   A main `Scaffold` with a themed `AppBar`.
        *   The `AppBar` includes actions for toggling between light and dark themes.
        *   The body of the home page will be centered and display sample text and widgets to demonstrate the theme.
*   **Features:**
    *   **Theme Toggle:** User can switch between light and dark themes.
    *   **System Theme:** User can set the theme to follow the system setting.

## Current Plan: Update 2.0

1.  **[COMPLETED]** Read `lib/main.dart` to understand the current code.
2.  **[COMPLETED]** Create this `blueprint.md` file to document the project plan.
3.  **[UP NEXT]** Add `provider` and `google_fonts` packages to `pubspec.yaml`.
4.  **[UP NEXT]** Refactor `lib/main.dart` to implement:
    *   A `ThemeProvider` class for state management.
    *   Light and Dark `ThemeData` using `google_fonts` and `ColorScheme.fromSeed`.
    *   A redesigned `MyHomePage` with a theme toggle in the `AppBar`.
5.  **[LATER]** Run `flutter format .` to ensure code is well-formatted.
6.  **[LATER]** Verify that the application runs without errors.
