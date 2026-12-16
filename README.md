# FocusForest

Grow a forest from focused study sessions.

## Problem
Phones break concentration every few minutes.

## What makes it smart
Rewards long sessions and penalises interruptions.

## Run
The platform folders are not included. Generate them once, then run:
```
flutter create .
flutter pub get
flutter run
```
Tests: `flutter test`

## Structure
- `lib/domain` – scoring and insights (the part worth showing judges)
- `lib/data` – local storage and sample data
- `lib/state` – app state
- `lib/screens`, `lib/widgets` – UI

## Demo limits
Data stays on the device. Sample data is made up.

## Ideas to build next
- Built-in countdown timer
- Tree animations
- Study groups
