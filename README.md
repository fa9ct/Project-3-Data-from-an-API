# Project 3 · Data from an API

A Flutter app with one Home page. It downloads products from
[DummyJSON](https://dummyjson.com/products) with one GET request and shows them
in a list (title, price and picture). A spinner shows while the list is empty.

## API

- URL: `https://dummyjson.com/products`
- The answer starts with `{`, so it is a map. The list is under `products`.
- Shown for each item: `title`, `price`, `thumbnail`

## Requirements and where they are

| # | Requirement | File |
|---|-------------|------|
| 1 | Pick one API (DummyJSON · Products) | `lib/services/products_api.dart` |
| 2 | Install the `http` package (`flutter pub add http`) | `pubspec.yaml` |
| 3 | A model class with `fromJson` (3 fields) | `lib/models/product.dart` |
| 4 | An async function with one GET request | `lib/services/products_api.dart` |
| 5 | Home page: list starts empty, `initState` + `setState` | `lib/pages/home_page.dart` |
| 6 | `CircularProgressIndicator` while the list is empty | `lib/pages/home_page.dart` |
| 7 | `ListView.builder` with text + `Image.network` | `lib/pages/home_page.dart` |
| — | INTERNET permission | `android/app/src/main/AndroidManifest.xml` |

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
```
