<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/images/logo.png" />
    <img src="assets/images/logoV2.png" alt="WanderList logo" width="320" />
  </picture>
</p>

<h3 align="center">Plan the trip. Track the budget. Go wander.</h3>

<p align="center">
  A Flutter travel app for building your bucket list, discovering destinations
  that match your interests, and keeping every trip on budget.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Material_3-2D3536?style=for-the-badge&logo=materialdesign&logoColor=white" alt="Material 3" />
  <img src="https://img.shields.io/badge/University_Project-98AA9D?style=for-the-badge" alt="University project" />
</p>

---

## 📖 About

**WanderList** is a mobile travel app built as a team project for the
*Professional Training in Mobile Apps Programming* course.

Dream trips usually live in scattered notes, and their costs live in a
spreadsheet somewhere else. WanderList keeps both in one calm place: save the
places you want to see, get suggestions based on what you love, and track what
each trip will cost, from flights to food.

## ✨ Features

### 🚀 Getting in
- **Animated splash screen** with the WanderList logo scaling in.
- **Landing screen** with a full-screen travel background and two clear choices: *Sign in* or *Create an account*.
- **Sign in & Register** with **Firebase Authentication** (email + password), with validation (required fields, email format, passwords of at least 6 characters) and friendly error messages.
- Already signed in? The splash screen takes you straight to Home.

### 🧭 Travel Preferences
- Pick your **interests** (beaches, adventure, culture & history, food and more) with filter chips.
- Add the **places you want to visit**, by city or country, with popular picks to choose from.
- Set a **total budget** and **currency**, then save and continue to Home.
- Your choices decide what Home shows, and you can change them any time from **Settings → Edit interests & destinations**.

### 🧭 Bottom Navigation
- Four tabs: **Home**, **Explore**, **Bucket List** and **Profile**.
- The bar shows on **every screen after sign-in**, including destination details, budgets and settings. Tapping a tab from any screen takes you straight there.

### 🏠 Home
- A dark **logo banner** with a personal *Welcome back, &lt;name&gt;!*.
- **Live search** across all destinations, by name or country.
- A **Featured Destination** taken from the places you picked, and a **Recommended for You** row (your places first, then ones matching your interests). Picking a country such as *Egypt* brings up Giza, Luxor, Cairo and more.
- Tap the ♥ on any destination to add it to or remove it from your **bucket list**.
- **My Bucket List** section where you tick off places as *Visited*.
- Quick buttons to **Bucket List** and **Trip Budgets**.

### 🗺️ 45 Destinations
- Places from every continent, from the **Pyramids of Giza**, **Luxor**, **Aswan** and **Dahab** to **Paris**, **Kyoto**, **Machu Picchu**, **Banff** and **Niagara Falls**.
- Each one has a landmark photo, a description, a rating, a category and a typical trip price.
- All photos are saved in `assets/images/` (1600 px), so they show up **without internet**.

### 🔖 Bucket List
- A grid of every destination you've saved, with visited / to-visit status.
- A wallet button that opens **Trip Budgets**.
- **Add your own destination**: name, location, estimated budget, personal notes and a photo from your gallery.
- **Destination details**: description, trip costs you can edit, remaining budget, and *Mark as Visited*.

### 💰 Budget Tracker
- **Trip Budgets overview**: total spent across all trips, plus each trip's progress and money left.
- **Per-trip tracker**: enter what you spend on ✈️ flights, 🏨 hotel, 🚗 transportation and 🍽️ food, with a progress bar and your remaining balance updating as you type.

### 🌍 Explore & 👤 Profile
- **Explore**: search and filter destinations by category (Beaches, Mountains, Cities, Historical Places) and open their details.
- **Profile**: your photo, travel budget, stats (countries visited, places visited, bucket list size) and a grid of visited destinations.
- **Settings**: change your name, profile photo, budget and currency, edit your interests & destinations, and log out.

### ☁️ Saved to the cloud
- Everything you save (preferences, profile, bucket list, trip budgets and visited places) is stored in **Cloud Firestore**, so it's still there when you sign in again on any device.

## 📱 Screenshots

### Getting in

| Landing | Sign in | Register | Travel Preferences |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/after/landing.png" width="200" /> | <img src="screenshots/after/sign_in.png" width="200" /> | <img src="screenshots/after/register.png" width="200" /> | <img src="screenshots/after/preferences.png" width="200" /> |

### Main tabs

| Home | Explore | Bucket List | Profile |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/after/home.png" width="200" /> | <img src="screenshots/after/explore.png" width="200" /> | <img src="screenshots/after/bucket_list.png" width="200" /> | <img src="screenshots/after/profile.png" width="200" /> |

### Trips & settings

| Destination Details | Trip Budgets | Budget Tracker | Settings |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/after/destination_details.png" width="200" /> | <img src="screenshots/after/trip_budgets.png" width="200" /> | <img src="screenshots/after/budget_tracker.png" width="200" /> | <img src="screenshots/after/settings.png" width="200" /> |

### 🕰️ Where it started

Our very first version had just three pages: a welcome page, a features grid, and a details page with placeholder text.

| Welcome | Features | Details |
|:---:|:---:|:---:|
| <img src="screenshots/before/welcome.png" width="200" /> | <img src="screenshots/before/features.png" width="200" /> | <img src="screenshots/before/details.png" width="200" /> |

## 🎨 Design

The whole app shares **one theme** (`AppTheme.light` in `lib/core/theme/app_theme.dart`), so every screen feels like part of the same journey.

| Colour | Hex | Used for |
|---|---|---|
| 🟫 **Ivory** | `#F2EFE2` | Background |
| ⬛ **Soot** | `#2D3536` | Primary colour, buttons and text |
| 🟩 **Eucalyptus** | `#98AA9D` | Secondary colour, borders and selected chips |
| 🟦 **Mist** | `#B3C9D6` | Surfaces, cards and text fields |

- **Typography:** [IBM Plex Serif](https://fonts.google.com/specimen/IBM+Plex+Serif) for all text, loaded with `google_fonts`.
- **Material 3** components with rounded corners (14–32 px) and flat, borderless app bars.
- **Reusable widgets** (`PhotoCard`, `DestinationTile`, `AppTextField`) keep screens short and consistent.

## 🛠️ Built With

- [Flutter](https://flutter.dev) & [Dart](https://dart.dev)
- [`google_fonts`](https://pub.dev/packages/google_fonts) for IBM Plex Serif
- [`image_picker`](https://pub.dev/packages/image_picker) for destination and profile photos
- [`firebase_core`](https://pub.dev/packages/firebase_core), [`firebase_auth`](https://pub.dev/packages/firebase_auth) and [`cloud_firestore`](https://pub.dev/packages/cloud_firestore) for accounts and saved data
- Core Flutter widgets: `ListView`, `GridView`, `Stack`, `Card`, `Form`, `TextField`, `FilterChip`, `BottomNavigationBar`, `LinearProgressIndicator`
- Navigation with `Navigator.push`, `pushReplacement`, `pushAndRemoveUntil` and `pop`

## 📂 Project Structure

```
lib/
├── main.dart                          # Starts Firebase, then runs TravelApp
├── firebase_options.dart              # Firebase project settings (generated)
├── app/
│   └── app.dart                       # MaterialApp + theme, starts at SplashScreen
├── core/
│   ├── data/
│   │   ├── app_data.dart              # Signed-in user's data, loads/saves Firestore
│   │   └── destinations.dart          # Destination model, 45 destinations, recommendations
│   ├── theme/app_theme.dart           # AppColors + AppTheme.light
│   ├── utils/validators.dart          # Form validation rules
│   └── widgets/
│       ├── app_text_field.dart        # Styled text field
│       ├── app_widgets.dart           # PhotoCard, DestinationTile, UserAvatar
│       └── bottom_navbar.dart         # 4-tab main screen + AppBottomNav
└── features/
    ├── splash/                        # Animated logo splash
    ├── landing/                       # Welcome screen
    ├── auth/                          # Sign in + Register
    ├── preferences/                   # Travel preferences
    ├── home/                          # Home screen
    ├── explore/                       # Explore & filter destinations
    ├── bucket_list/                   # Saved destinations
    ├── add_destination/               # Add your own destination
    ├── destination_details/           # Destination info + trip costs
    ├── budget/                        # Budget overview + tracker
    └── profile/                       # Profile + settings

assets/images/                         # Logos, landing background, destination photos
```

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK 3.13 or newer)
- Android Studio or VS Code with the Flutter and Dart plugins
- An **Android emulator** or an Android phone. Firebase is set up for Android, so don't run it as a Windows desktop app.

### Run the app

```bash
# 1. Clone the repository
git clone <your-repo-url>
cd WanderList

# 2. Install packages
flutter pub get

# 3. Start your Android emulator, then run it
flutter run
```

> 🌐 Destination photos are built into the app, but signing in and saving need an internet connection.

### 🔥 Firebase setup

The app is already connected to the team's Firebase project (`android/app/google-services.json` and `lib/firebase_options.dart`). In the [Firebase console](https://console.firebase.google.com), make sure that:

1. **Authentication → Sign-in method → Email/Password** is turned on.
2. A **Firestore Database** has been created.
3. The **Firestore rules** let each user read and write only their own document:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```

Each account gets one document at `users/{uid}`, holding the name, email, budget, currency, interests, preferred destinations, profile photo and bucket list (with each trip's costs and visited status).

## 👥 Team

| Member | Screens |
|---|---|
| **Alia Hussein** | J. Explore · K. Profile · L. Profile Settings |
| **Farah Mohamed** | F. Bucket List · G. Add Destination · H. Destination Details |
| **Karen Aziz** | C. Login & Register · D. Travel Preferences |
| **Mona Khaled** | E. Home Dashboard · I. Budget Tracker |
| **Rokaya Ayman** | A. Splash Screen · B. Welcome Screen |

## ♥️ Acknowledgements

Built during **Professional Training in Mobile Apps Programming**, with thanks to
our instructors **Eng. Sara Ashraf**, **Eng. Andrew Amged** and **Eng. Youssof Osama**.

---

<p align="center">Made with 💚 and Flutter by the WanderList team</p>
