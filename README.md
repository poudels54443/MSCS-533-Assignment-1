# Measures Converter (Flutter)

Convert between **metric** and **imperial** units for **Length** and **Weight**. Clean UI, simple logic, and well-commented code designed for coursework and quick demos.

## Features
- Two categories: **Length** and **Weight**
- Common units (meters, feet, miles, km, inches, yards, grams, kilograms, pounds, ounces, stones, etc.)
- Accurate conversion using factors to a base unit (meter / gram)
- Live recalculation as you type + explicit **Convert** button
- Clear, accessible layout close to the assignment’s reference image

## Tech
- Flutter (Material)
- Single screen with small reusable widgets
- No external packages required

## Requirements (macOS)
- Flutter SDK
- Xcode + iOS Simulator
- CocoaPods

## Quick Start
```bash
# Verify toolchain
flutter doctor

# Install dependencies
flutter pub get

# Open an iOS Simulator
open -a Simulator

# Run on the simulator (replace with your simulator name/ID as needed)
flutter run -d "iPhone 16 Plus"
# or: flutter run -d <simulator-uuid>