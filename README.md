# Mini OLX App

A simple, clean, and beginner-friendly Flutter mobile application for buying and selling products, integrated with Firebase Authentication and Cloud Firestore.

## Features List

*   **Firebase Authentication:** Secure email and password login and signup.
*   **Real-time Database:** Products are fetched and displayed in real-time from Cloud Firestore.
*   **Add Product Form:** Users can post their name, price, and description for a product.
*   **Product Details View:** Expand a product listing to see full text.
*   **Delete Management:** Users can delete *only* the products that they themselves have posted.
*   **Modern UI:** Built using Flutter's Material Design 3 guidelines with a clean deep purple and teal theme.

## Architecture & Logic

This app keeps logic separated cleanly from the UI:
1.  **`/lib/services/`**: Contains `auth_service.dart` and `firestore_service.dart` which wrap the Firebase complexities.
2.  **`/lib/screens/`**: Contains all the pure Flutter widgets. Screens handle local state like text field controllers and loading spinners, but pass the heavy lifting to the services layer.
3.  **App State**: Basic `setState` is used since the requirements specified a simple structure. Auth state is managed globally using Firebase's `authStateChanges` stream via a StreamBuilder wrapper in `main.dart`.

## Setup
Please read the [SETUP_GUIDE.md](SETUP_GUIDE.md) document to learn how to connect this code to your own Firebase project.
