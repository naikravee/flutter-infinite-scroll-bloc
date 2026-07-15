# Flutter Infinite Scroll with BLoC

A Flutter application demonstrating API integration, infinite scrolling (lazy loading), and BLoC state management using a clean project structure.

## Features

- Fetches products from the DummyJSON API
- Infinite scrolling with pagination
- BLoC for state management
- Clean Architecture
- Dependency Injection using GetIt
- Loading and error handling

## Project Structure

```
lib/
├── core
├── data
├── domain
├── presentation
└── main.dart
```

## Tech Stack

- Flutter
- flutter_bloc
- get_it
- http
- equatable

## API Used

```
https://dummyjson.com/products
```

Pagination is implemented using the `limit` and `skip` query parameters.

## Run the Project

```bash
flutter pub get
flutter run
```

## Author

Raveena Naik
