# Recipes App - 233231

Lab 2 for Mobile Information Systems. A Flutter app that shows recipes from TheMealDB API.

## Features

- List of all meal categories, with search by name
- Each category shows the name, image and a short description
- Tapping a category opens a grid of its meals, with search
- Tapping a meal opens the full recipe: image, name, ingredients, instructions and YouTube link (if available)
- Button in the AppBar that shows a random recipe of the day

## Screenshots
<img width="1080" height="2400" alt="Screenshot_20261226_225841" src="https://github.com/user-attachments/assets/456eb1b6-4a11-4556-935b-9fc2a11dc256" />
<img width="1080" height="2400" alt="Screenshot_20261226_225933" src="https://github.com/user-attachments/assets/bae76ec5-3ba9-4b4d-9233-605e6be7fd25" />
<img width="1080" height="2400" alt="Screenshot_20261226_230035" src="https://github.com/user-attachments/assets/a60623ab-bbbe-452c-a0bc-60f06e3d52fa" />
<img width="1080" height="2400" alt="Screenshot_20261226_230022" src="https://github.com/user-attachments/assets/a43ce6f9-dcca-490f-a136-f6a40ef2e9d2" />
<img width="1080" height="2400" alt="Screenshot_20261226_230053" src="https://github.com/user-attachments/assets/097b0dfe-5519-40e8-a0b1-3fe65a08a081" />

## Structure

```
lib/
├── main.dart
├── models/      category, meal, recipe and ingredient models
├── services/    API requests
├── screens/     home, meals and details screens
└── widgets/     cards, lists, search field, recipe parts
```

## Run

```
flutter pub get
flutter run
```
