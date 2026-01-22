# Electronics Store POS 📱✨

A modern Point of Sale (POS) application for electronics retailers, built with Flutter, Firebase, and Clean Architecture.

![App Screenshot](https://via.placeholder.com/300x600?text=App+Screenshot)

## 🚀 Features

### Phase 1: Core Sales (MVP)
-   **Visual Product Grid**: Browse products with images.
-   **Cart System**: Add/remove items, view real-time totals.
-   **Offline-First**: Products are cached locally (Hive) for offline access.
-   **Data Seeding**: Easy "Seed Data" button to populate dummy products.

### Phase 2: Security
-   **Authentication**: Secure Login and Registration (Firebase Auth).
-   **Route Protection**: Auto-redirect unauthenticated users.

### Phase 3: Administration
-   **Add Products**: Merchants can add new inventory directly from the app.
-   **Image Upload**: Take photos or pick from gallery (Firebase Storage).

### Phase 4: Sales History
-   **Checkout**: Process sales transactions.
-   **Invoices**: View detailed history of past sales.

## 🛠 Tech Stack

-   **Framework**: Flutter (Dart)
-   **Backend**: Firebase (Auth, Firestore, Storage)
-   **State Management**: Bloc / Cubit
-   **Architecture**: Clean Architecture (Presentation, Domain, Data)
-   **DI**: GetIt
-   **Local DB**: Hive

## 🔧 Setup & Run

1.  **Prerequisites**:
    -   Flutter SDK installed.
    -   Firebase Project set up with `google-services.json` in `android/app/`.

2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run Application**:
    ```bash
    flutter run
    ```
    *Note: Use `flutter run -d chrome` for web (requires extra config) or an Emulator/Device.*

## 📂 Project Structure

```
lib/
├── core/           # Utilities, DI, Services
├── data/           # Models, Repositories (Impl), Data Sources
├── domain/         # Entities, Repository Interfaces (Contracts)
├── presentation/   # Pages, Widgets, Cubits (State)
└── main.dart       # Entry Point
```

## 🔒 Firebase Rules

For development, allow read/write in Firestore Rules:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```
*Remember to secure these rules for production!*
