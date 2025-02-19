# 📌 Chat Model Documentation

**Version:** 1.0  
**Author:** Rajat Khoware  
**Last Updated:** February 2025

---

## 📖 Overview

This documentation explains how to set up and integrate our independent chat model into any Flutter application. Our chat model is designed to be reusable across multiple projects, making it easier to add real-time messaging functionality with Firebase.

---

## 🚀 Prerequisites

Before you begin, ensure you have the following:
✅ **Flutter installed** (Latest stable version)  
✅ **Firebase configured** in your project  
✅ **Basic knowledge of Dart & Flutter**

---

## 🔹 Step 1: Set Up Required Folders

You need to create a `data` folder in your project. This folder will contain:

### 1️⃣ Exception Handling

- Create an `exceptions.dart` file to handle Firebase errors gracefully.
- This will ensure that users get meaningful error messages rather than generic Firebase exceptions.

### 2️⃣ Operation Handler

- Create an `operation_handler.dart` file.
- This file is used to handle Firebase function calls efficiently.
- It manages **loading states, error messages, and responses.**

---

## 🔹 Step 2: Add Utility Files

You need the following utility files to improve user experience:

### 1️⃣ Snackbar Utility (`app_snack_bar.dart`)

- Use `showSnack()` to display different types of snackbars (success, error, warning).
- This ensures users receive real-time feedback.

### 2️⃣ Debouncer (`app_debouncer.dart`)

- This file ensures that only the last snackbar is shown if multiple snackbars are triggered within 2 seconds.
- Example: If a button is pressed multiple times quickly, only the last press will display a snackbar.

---

## 🔹 Step 3: User Models

You need two user models to handle chat interactions properly:

1️⃣ **Current User Model** (Represents the logged-in user)  
2️⃣ **Sender User Model** (Represents the person the user is chatting with)

These models store essential information such as:
✔️ `userID`  
✔️ `name`  
✔️ `profilePictureURL`

If both users are the same, you can use a single model. Otherwise, define separate models for clarity.

---

## 🔹 Step 4: Install Required Dependencies

Add the following dependencies to your `pubspec.yaml` file:

### 1️⃣ Utilities & UI Enhancements

```yaml
dependencies:
  intl: ^0.19.0
  loader_overlay: ^5.0.0
  shimmer: ^3.0.0
  google_fonts: ^6.2.1
  permission_handler: ^11.3.1
  get: ^4.6.6
```

### 2️⃣ Firebase Packages

```yaml
dependencies:
  firebase_core: ^3.8.1
  firebase_auth: ^5.3.4
  cloud_firestore: ^5.5.1
  firebase_messaging: ^15.1.6
  firebase_storage: ^12.3.7
  google_sign_in: ^6.2.1
  device_preview: ^1.2.0
```

### 3️⃣ Chat-Specific Dependencies

```yaml
dependencies:
  image_picker: ^1.1.2
  path_provider: ^2.1.5
  flutter_sound: ^9.21.1
  speech_to_text: ^7.0.0
  file_picker: ^8.3.1
  open_file: ^3.5.10
  dio: ^5.8.0+1
```

Run:

```sh
flutter pub get
```

to install the dependencies.

---

## 🔹 Step 5: Configure Firebase Collection

Navigate to the **`chat_constants.dart`** file and update the chat collection name:

```dart
const String chatCollection = "your_chat_collection_name";
```

This ensures that all chat messages are stored in the correct Firebase collection.

---

## 🔹 Step 6: Creating a Chat Room

To create a chat room between two users, use the `createChatRoom` function:

```dart
ChatController().createChatRoom(
  currentUserID: "user_123",
  otherUserID: "user_456",
);
```

This function initializes a chat room between `user_123` and `user_456`.

---

## 📌 Conclusion

Congratulations! 🎉 You have successfully set up and integrated the chat model into your app.

With this setup, you now have:
✅ **Real-time chat with Firebase Firestore**  
✅ **Efficient error handling & state management**  
✅ **Optimized user experience with snackbars & debouncers**

Now, you can easily customize and expand the chat model to suit your project. 🚀

---

## ❓ Need Help?

If you face any issues, feel free to:
📌 Check Firebase logs  
📌 Debug using `print()` statements  
📌 Reach out to the developer community

Happy coding! 😊🔥
