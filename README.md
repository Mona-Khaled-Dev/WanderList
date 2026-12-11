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
- **Sign in & Register** forms with validation (required fields, email format, passwords of at least 6 characters).

### 🧭 Travel Preferences
- Pick your **interests** (beaches, mountains, food, museums and more) with filter chips.
- Add the **places you want to visit**, with popular picks to choose from.
- Set a **total budget** and **currency**, then save and continue to Home.

### 🏠 Home
- A dark **logo banner** with a warm *Welcome back!*.
- **Live search** across all destinations.
- A **Featured Destination** card and a horizontal **Recommended for You** row based on your interests.
- Tap the ♥ on any destination to add it to or remove it from your **bucket list**.
- **My Bucket List** section where you tick off places as *Visited*.
- Quick buttons to **Bucket List** and **Trip Budgets**.

### 🔖 Bucket List
- A grid of every destination you've saved, with visited / to-visit status.
- **Add your own destination**: name, location, estimated budget, personal notes and a photo from your gallery.
- **Destination details**: description, trip costs you can edit, remaining budget, and *Mark as Visited*.

### 💰 Budget Tracker
- **Trip Budgets overview**: total spent across all trips, plus each trip's progress and money left.
- **Per-trip tracker**: enter what you spend on ✈️ flights, 🏨 hotel, 🚗 transportation and 🍽️ food, with a progress bar and your remaining balance updating as you type.

### 🌍 Explore & 👤 Profile
- **Explore**: search and filter destinations by category (Beaches, Mountains, Cities, Historical Places) and open their details.
- **Profile**: your stats and visited destinations, plus **settings** to edit your details, change your password, manage notifications and log out.

## 📱 Screenshots

| Landing | Home | Bucket List | Budget Tracker |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/landing.png" width="200" /> | <img src="screenshots/home.png" width="200" /> | <img src="screenshots/bucket_list.png" width="200" /> | <img src="screenshots/budget_tracker.png" width="200" /> |

> 📸 *Add your screenshots to a `screenshots/` folder in the project root using the file names above.*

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
- [`image_picker`](https://pub.dev/packages/image_picker) for destination photos
- Core Flutter widgets: `ListView`, `GridView`, `Stack`, `Card`, `Form`, `TextField`, `FilterChip`, `LinearProgressIndicator`
- Navigation with `Navigator.push`, `pushReplacement` and `pop`

## 📂 Project Structure

```
lib/
├── main.dart                          # Runs TravelApp
├── app/
│   └── app.dart                       # MaterialApp + theme, starts at SplashScreen
├── core/
│   ├── data/destinations.dart         # Destination model, sample trips, bucket list
│   ├── theme/app_theme.dart           # AppColors + AppTheme.light
│   ├── utils/validators.dart          # Form validation rules
│   └── widgets/
│       ├── app_text_field.dart        # Styled text field
│       ├── app_widgets.dart           # PhotoCard, DestinationTile
│       └── bottom_navbar.dart         # Bottom navigation bar
└── features/
    ├── splash/                        # Animated logo splash
    ├── landing/                       # Welcome screen
    ├── auth/                          # Sign in + Register
    ├── preferences/                   # Travel preferences
    ├── home/                          # Home screen
    ├── explore/                       # Explore & filter destinations
    ├── bucket list/                   # Saved destinations
    ├── add destination/               # Add your own destination
    ├── destination details/           # Destination info + trip costs
    ├── budget/                        # Budget overview + tracker
    └── profile/                       # Profile + settings

assets/images/                         # Logos and landing background
```

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK 3.13 or newer)
- Android Studio or VS Code with the Flutter and Dart plugins
- An emulator, a phone, or Windows desktop

### Run the app

```bash
# 1. Clone the repository
git clone <your-repo-url>
cd WanderList

# 2. Install packages
flutter pub get

# 3. Run it
flutter run
```

> 🌐 Destination photos load from the internet, so keep a connection on while using the app.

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
