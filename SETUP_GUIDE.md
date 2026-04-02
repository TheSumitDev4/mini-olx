# Setup Guide for Mini OLX App

This app uses Flutter and Firebase (Authentication & Cloud Firestore). Since Firebase requires a unique configuration per project, you must set up a Firebase project and link it to this Flutter app via the Firebase Console and CLI.

> [!WARNING]
> Please complete these steps before attempting to run the app. If you don't connect Firebase, the app will throw errors on startup.

## Step 1: Create a Firebase Project

1. Go to the [Firebase Console](https://console.firebase.google.com/).
2. Click **Add project** (or **Create a project**).
3. Name your project (e.g., "Mini OLX App").
4. Choose whether to enable Google Analytics (optional, you can disable it).
5. Click **Create project** and wait for it to finish.

## Step 2: Configure Firebase Services

### Enable Authentication
1. In the left menu of the Firebase Console, expand **Build** and select **Authentication**.
2. Click **Get started**.
3. Go to the **Sign-in method** tab and select **Email/Password**.
4. Enable the **Email/Password** toggle and click **Save**.

### Enable Cloud Firestore
1. In the left menu, under **Build**, select **Firestore Database**.
2. Click **Create database**.
3. Choose **Start in test mode** (this allows you to read/write without complex rules while testing).
   *Note: In production, you would configure secure rules based on user `uid`.*
4. Choose a location close to you and click **Enable**.

## Step 3: Connect Firebase to Flutter

Use the official `flutterfire_cli` to automatically configure your Flutter project for Android, iOS, and Web.

1. Install the Firebase CLI if you haven't already:
   ```cmd
   npm install -g firebase-tools
   ```
   *(Requires Node.js installed on your machine)*

2. Log in to Firebase from your terminal:
   ```cmd
   firebase login
   ```

3. Install the FlutterFire CLI globally via Dart:
   ```cmd
   dart pub global activate flutterfire_cli
   ```

4. Run the configuration tool in your project folder (`d:\Downloads\mini olx`):
   ```cmd
   flutterfire configure
   ```
   - When prompted, select the Firebase project you created in Step 1.
   - Choose the platforms you want to support (at least `android`).
   - The CLI will automatically create `lib/firebase_options.dart` and modify your Android/iOS setup files.

> [!IMPORTANT]
> Change the top of your `lib/main.dart` from `await Firebase.initializeApp();` to:
> ```dart
> import 'firebase_options.dart';
> // ...
> await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
> ```

## Step 4: Run the Application

Once configured, run the app on a connected Android phone or Android Emulator:

1. Fetch dependencies:
   ```cmd
   flutter pub get
   ```

2. Run the application:
   ```cmd
   flutter run
   ```

3. Build an APK for distribution:
   ```cmd
   flutter build apk --release
   ```
   The APK will be saved at `build/app/outputs/flutter-apk/app-release.apk`.
