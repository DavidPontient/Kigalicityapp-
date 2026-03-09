# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Kigali City Services Directory App

## Overview

The **Kigali City Services Directory App** is a Flutter-based mobile and web application designed to help users discover and manage service listings within Kigali. The app allows users to browse available services, view details about each place, and add or edit their own listings.

The goal of the application is to provide a centralized digital directory where businesses and services in Kigali can be easily discovered.

---

## Features

### User Authentication

* User registration (Sign Up)
* User login
* Secure authentication using Firebase

### Service Directory

* View a list of available service listings
* Browse different categories of services
* Access detailed information about each listing

### Listings Management

* Add a new service listing
* Edit existing listings
* View your personal listings

### Map Integration

* View locations of services on a map
* Display coordinates of listings

### Settings

* Access application settings
* Manage basic preferences

---

## Technologies Used

* **Flutter** – Cross-platform UI framework
* **Dart** – Programming language used by Flutter
* **Firebase** – Backend services

  * Firebase Authentication
  * Cloud Firestore database
* **Provider** – State management

---

## Project Structure

```
lib/
│
├── main.dart
│
├── models/
│   └── place.dart
│
├── providers/
│   ├── auth_provider.dart
│   └── place_provider.dart
│
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   │
│   ├── directory/
│   │   └── directory_screen.dart
│   │
│   ├── listings/
│   │   ├── my_listings_screen.dart
│   │   └── add_edit_listing_screen.dart
│   │
│   ├── details/
│   │   └── place_detail_screen.dart
│   │
│   ├── map/
│   │   └── map_screen.dart
│   │
│   └── settings/
│       └── settings_screen.dart
```

---

## Installation and Setup

### 1. Install Flutter

Download and install Flutter from the official website:

https://flutter.dev/docs/get-started/install

Verify installation:

```
flutter doctor
```

---

### 2. Clone the Project

```
git clone https://github.com/your-username/kigali-city-services.git
```

Navigate to the project folder:

```
cd kigali-city-services
```

---

### 3. Install Dependencies

Run:

```
flutter pub get
```

---

### 4. Configure Firebase

1. Create a Firebase project.
2. Enable:

   * Firebase Authentication
   * Cloud Firestore
3. Add your Flutter app to Firebase.
4. Run:

```
flutterfire configure
```

This will generate the **firebase_options.dart** file.

---

### 5. Run the Application

To run on Chrome:

```
flutter run -d chrome
```

To run on Android:

```
flutter run
```

---

## How the App Works

1. A user creates an account or logs in.
2. The user can browse available services in the directory.
3. Users can view detailed information about each place.
4. Users can add their own service listings.
5. Listings can be edited or updated through the listings management screen.

---

## Future Improvements

* Image upload for service listings
* Rating and review system
* Search and filter services
* Category dropdown selection
* Location auto-detection using GPS
* Improved UI/UX design

---

## Author

Project developed by:

**Student Name:** DavidPontient
**Course:** Mobile Application Development
**Institution:**ALU
**Year:** 2026

---

## License

Assignment
