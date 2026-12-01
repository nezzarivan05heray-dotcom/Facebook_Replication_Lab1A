# Lab Activity 1A: File Structuring | Design Pattern

**Student Name:** Nezzar Ivan M. Heray  
**Section:** INF-242  
**Date:** November 27, 2026

## Project Title
Facebook Replication

## Project Description
This project is a simple Facebook-inspired newsfeed application developed using Flutter and Dart. It demonstrates proper file structuring, reusable widgets, and the implementation of a basic design pattern.

The application displays sample newsfeed posts containing user profiles, post content, dates, like counts, and image placeholders. It also includes navigation between the Home and Notifications screens.

## Objectives
- Practice proper Flutter project file organization.
- Implement reusable custom widgets.
- Apply a consistent color scheme using constants.
- Use Flutter ScreenUtil for responsive UI sizing.
- Understand the separation of screens, widgets, and application logic.

## Technologies Used
- Flutter
- Dart
- Visual Studio Code
- Provider
- Flutter ScreenUtil
- Git and GitHub

## Project Structure

```text
lib/
├── screens/
│   ├── home_screen.dart
│   └── newsfeed_screen.dart
├── widgets/
│   ├── custom_text.dart
│   └── newsfeed_card.dart
├── constants.dart
└── main.dart
```

## Features
- Facebook-inspired user interface
- Reusable CustomText widget
- Reusable NewsfeedCard widget
- User profile and avatar placeholders
- Newsfeed posts with dates and like counts
- Image placeholders
- Like, Comment, and Share buttons
- Bottom navigation bar
- Home and Notifications screens

## Packages Used
- provider: For state management support.
- flutter_screenutil: For responsive screen sizing.

## How to Run the Project

1. Install Flutter SDK and configure the Flutter environment.
2. Open the project folder in Visual Studio Code.
3. Open the integrated terminal.
4. Run the following commands:

```bash
flutter pub get
flutter run -d chrome
```

## Author
**Nezzar Ivan M. Heray**  
BSIT-MWA – INF-242

## Repository
GitHub Repository: [Insert your GitHub repository link here]

## Lab Activity 2A: Laboratory Discussion

For this activity, I enhanced my previous Flutter social media application by adding a Notification Screen and improving the existing newsfeed.

I managed the posts by storing their information in a list. Each post contains the user's name, post content, number of likes, date, and image placeholder setting. I used ListView.builder to display the ten posts efficiently. This helped reduce repeated code because I reused the existing NewsfeedCard widget.

For the notifications, I created a reusable NotificationItem widget inside the widgets folder. Each notification displays the person's name, activity, description, and time. I used a list containing twenty notification records and displayed them using ListView.separated.

I also implemented a dynamic AppBar title that changes depending on the selected screen. I added Home, Notifications, and Profile to the BottomNavigationBar. I changed the application name to Connectly and updated the color palette in constants.dart.

One challenge I encountered was organizing multiple posts and notifications without repeating the same widget code. I addressed this by using lists and reusable widgets. Another challenge was connecting the navigation items to their corresponding screens. I solved this by using PageView and PageController.

Through this activity, I learned how to use ListView.builder, ListView.separated, reusable widgets, and dynamic navigation in Flutter.