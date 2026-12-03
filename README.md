# iHSE 2.0 Mobile

The Flutter companion app for [iHSE 2.0](https://github.com/dhiazrionaldo/ihse-2.0). Field staff use it to check fire-protection readiness, report equipment damage and incidents, and see safety KPIs on their phone.

## Features

- Login with a persistent session (`shared_preferences`)
- Readiness dashboard with charts (Syncfusion) and progress indicators
- Equipment, incident and unsafe-condition reporting through the iHSE REST API
- Cached images, SVG assets, splash screen and launcher icons

## Tech stack

Flutter · Dart · http · Syncfusion Charts · percent_indicator · Google Fonts

## Run

```bash
flutter pub get
flutter run
```

Set the API base URL in the app config before running.

## Author

**Dhiaz Rionaldo**
