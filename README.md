# Flutter Contacts App – Assignment Submission

## 📌 Assignment Overview

This project was developed as part of the Flutter Developer assignment.

The objective was to build an application similar to Google Contacts using Flutter, implementing Material UI, database integration, and core contact management functionalities.

---

# 🧩 Key Points Covered

## 1️⃣ User Interface

- Designed using Material UI principles.
- Modern and intuitive layout.
- Responsive across different screen sizes.
- Light and Dark theme support.
- Smooth animations and transitions.
- Animated splash screen.
- Bottom Navigation Bar with two tabs:
    - Contacts
    - Favorites

---

## 2️⃣ Database Integration

- Implemented SQLite for offline data storage.
- Persistent local storage.
- Contact data stored securely in local database.
- Favorites stored in database.
- Image path stored locally.

---

# 📱 Home Screen

The home screen includes:

- Bottom Navigation Bar:
    - Contacts Tab: Displays all added contacts.
    - Favorites Tab: Displays only favorite contacts.
- Floating Action Button to add new contact.
- Search bar to filter contacts.
- Swipe gestures for edit and delete actions.

---

# ✅ Core Features Implementation

## 🔹 View Contacts
Displays a list of all added contacts in a card-based layout.

## 🔹 Add Contact
Users can add:
- Name
- Phone Number
- Email
- Profile Image (Optional)

## 🔹 Edit Contact
Users can modify existing contact details.

## 🔹 Delete Contact
Contacts can be deleted with a confirmation dialog to prevent accidental deletion.

## 🔹 Contact Profile
Detailed contact screen shows:
- Profile Image
- Name
- Phone
- Email
- Call button
- Favorite toggle

## 🔹 Call Contact
Integrated using URL Launcher.
Opens device dialer directly from the app.

## 🔹 Favorite Contacts
Users can mark/unmark contacts as favorites.
Favorites appear in the separate "Favorites" tab.

---

# 🎨 UI / UX Best Practices Followed

- Clean Material Design layout.
- Proper spacing and typography.
- Card-based design.
- Hero animations.
- Smooth transitions between screens.
- Confirmation dialogs for destructive actions.
- Responsive layout tested on multiple screen sizes.

---

# 🧪 Testing & Debugging

- Tested on Android Emulator.
- Tested on physical Android device.
- Verified responsiveness on multiple screen sizes.
- All CRUD operations tested.
- No runtime crashes.
- Error handling implemented for call functionality.

---

# 🛠 Technical Stack

- Flutter
- Dart
- GetX (State Management & Navigation)
- SQLite (Offline Database)
- GetStorage (Theme Persistence)
- URL Launcher (Call Integration)

---

# 📂 Project Structure
lib/
├── controllers/
│ ├── contact_controller.dart
│ └── theme_controller.dart
│
├── core/
│ └── app_theme.dart
│
├── model/
│ └── contact_model.dart
│
├── services/
│ └── database_helper.dart
│
├── views/
│ ├── splash_screen.dart
│ ├── home_screen.dart
│ ├── add_edit_contact_screen.dart
│ └── contact_detail_screen.dart
│
└── main.dart



---

# ⚙️ Installation Instructions

## Step 1: Clone Repository
  git clone https://github.com/anshulverma9731/flutter_assesment_anshul_verma.git

## Step 2: Install Dependencies

  flutter pub get 


## Step 3: Run Application

  flutter run


---

# 📦 APK

Release APK generated using:
flutter build apk --release



APK file included in submission package.

---

# 🎥 Screenshots / Demo
for apk download :- https://drive.google.com/file/d/1NHssrhozO3P2183_EkZpApkLi4vpaNGi/view?usp=sharing

for video :- https://drive.google.com/file/d/1eZFl5s9Uzaty1ckMmia4gIN34KQ2-KVg/view?usp=sharing

for screenshot :- https://drive.google.com/drive/folders/1HhZQ5IbscN4T8rJwV3gcE3yHbmuJu2bc?usp=sharing


---

# 👨‍💻 Developer

Anshul Verma  
Flutter Developer

Assignment Submission Date: 25th February 2026
