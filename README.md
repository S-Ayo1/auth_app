# Auth App

A Flutter app with sign up, login, a dashboard and an editable profile. It uses Firebase Authentication to manage accounts and Cloud Firestore to store each user's details.

This app has a React web version with a matching design: [auth-web](https://github.com/S-Ayo1/auth-web). Both use the **same Firebase project**, so an account created in the app works on the website, and the other way around.

## Features

- Welcome screen with Sign Up and Log In buttons
- Sign up with first name, last name, date of birth, state, country, email and password
- Confirm-password check and a show/hide eye icon on the password fields
- Log in with friendly error messages
- Dashboard with a profile card (initials avatar, full name and email), an Edit button, and tiles for date of birth, state and country
- Edit profile screen that saves changes to Firestore
- Stays logged in after the app is closed, and log out

## Built with

- Flutter and Dart
- Firebase Authentication
- Cloud Firestore
- Provider (state management)

## Matching design

The sign-up, dashboard and edit-profile screens follow the same design as the website:

- Blue-to-lavender gradient with soft blurred shapes and a frosted glass card on the sign-up screen
- Light lavender dashboard background with a white top bar and a blue app name
- Blue gradient profile card, and white rounded tiles with soft shadows
- Black pill-shaped buttons and outlined pill buttons

## Companion web app

The website ([auth-web](https://github.com/S-Ayo1/auth-web), built with React and Vite) has the same flow: sign up, log in, dashboard and edit profile. It connects to the same Firebase project and the same `users` collection, so both apps read and write the same data.

Small differences between the two: on the website, country and state are chosen from dropdowns, while in the app they are typed in. Date of birth can be edited on the website only.

## How the data is stored

Each user has one document in the `users` collection, named after their user ID. The app and the website use the same fields:

| Field | Example |
| --- | --- |
| firstName | Sherif |
| lastName | Ayo |
| dateOfBirth | 5/11/1978 |
| state | Lagos |
| country | Nigeria |
| email | name@example.com |

Dates are stored as text in day/month/year order, the same in both apps.

## How it works

- Accounts are created and checked by Firebase Authentication.
- Each user's details are saved in a Firestore `users` collection, in a document named after their user ID.
- Firestore rules allow users to read and write only their own document.
- Provider shares the logged-in user across the app, and an auth gate shows the welcome screen or the dashboard depending on whether someone is logged in.

## Run it yourself

1. Install Flutter and clone this repository.
2. Create your own Firebase project and turn on **Email/Password** sign-in and **Firestore**.
3. Run `flutterfire configure` inside the project folder to connect it to your Firebase project.
4. Run `flutter pub get`, then `flutter run`.

To share accounts with the website, connect both apps to the **same** Firebase project.

## Author

Sherif Ayo - [GitHub](https://github.com/S-Ayo1)