# E-Commerce App

A Flutter e-commerce app with authentication and product browsing, built using the BLoC/Cubit pattern.

## Project Board

Track progress and open issues on Trello:
🔗 [Project Board](https://trello.com/b/jsFyNfxx)

## Features

- User login (via DummyJSON API)
- Persistent login using cached access tokens
- Product listing (DummyJSON API)
- Clean architecture: data / presentation layers per feature

## Tech Stack

- **Flutter** — UI framework
- **flutter_bloc** — state management (Cubit)
- **dio** — HTTP client
- **shared_preferences** — local token caching

## Project Structure

lib/
├── core/
│ ├── constants/ # API endpoints
│ ├── router/ # App routing
│ └── services/ # Dio provider, local storage
├── features/
│ ├── auth/
│ │ ├── data/ # Models, repository
│ │ └── presentation/
│ │ ├── cubit/ # AuthCubit, AuthState
│ │ └── pages/ # LoginPage, SignUpPage
│ └── products/
│ ├── data/
│ └── presentation/
└── main.dart

## Getting Started

### Prerequisites

-Flutter SDK (version 3.24.3 or higher)

- Dart SDK

### Installation

```bash
git clone <your-repo-url>
cd e_commerce
flutter pub get
```

### Running the app

```bash
flutter run
```

## API

This app uses [DummyJSON](https://dummyjson.com) as a mock backend.

**Test credentials:**

username: emilys
password: emilyspass

## Environment Notes

- Base URL is set in `lib/core/services/dio_provider.dart`
- Auth token is cached locally and attached to authenticated requests automatically

## Known Issues

- See project board for open issues (e.g. token null under certain conditions)
