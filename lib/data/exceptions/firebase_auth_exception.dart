class AppFirebaseAuthException implements Exception {
  /// The error code associated with the exception.
  final String code;

  /// Constructor that takes an error code.
  AppFirebaseAuthException(this.code);

  /// Get the corresponding error message based on the error code.
  String get message {
    switch (code) {
      case 'email-already-in-use':
        return 'The email address is already registered. Please use a different email.';
      case 'invalid-email':
        return 'The email address provided is invalid. Please enter a valid email.';
      case 'weak-password':
        return 'The password is too weak. Please choose a stronger password.';
      case 'user-disabled':
        return 'This user account has been disabled. Please contact support for assistance.';
      case 'user-not-found':
        return 'Invalid login details. User not found.';
      case 'wrong-password':
        return 'Incorrect password. Please check your password and try again.';
      case 'invalid-verification-code':
        return 'Invalid verification code. Please enter a valid code.';
      case 'invalid-verification-id':
        return 'Invalid verification ID. Please request a new verification code.';
      case 'quota-exceeded':
        return 'Quota exceeded. Please try again later.';
      case 'email-already-exists':
        return 'The email address already exists. Please use a different email.';
      case 'provider-already-linked':
        return 'The account is already linked with another provider.';
      case 'requires-recent-login':
        return 'This operation is sensitive and requires recent authentication. Please log in again.';
      case 'credential-already-in-use':
        return 'This credential is already associated with a different user account.';
      case 'user-mismatch':
        return 'The supplied credentials do not correspond to the previously signed in user.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with the same email but different sign-in credentials.';
      case 'operation-not-allowed':
        return 'This operation is not allowed. Contact support for assistance.';
      case 'expired-action-code':
        return 'The action code has expired. Please request a new action code.';
      case 'invalid-action-code':
        return 'The action code is invalid. Please check the code and try again.';
      case 'missing-action-code':
        return 'The action code is missing. Please provide a valid action code.';
      case 'user-token-expired':
        return 'The user\'s token has expired, and authentication is required. Please sign in again.';
      case 'invalid-credential':
        return 'The supplied credential is invalid. Please check the credential and try again.';
      case 'user-token-revoked':
        return 'The user\'s token has been revoked. Please sign in again.';
      case 'invalid-message-payload':
        return 'The email template verification message payload is invalid.';
      case 'invalid-sender':
        return 'The email template sender is invalid. Please verify the sender\'s email.';
      case 'invalid-recipient-email':
        return 'The recipient email address is invalid. Please provide a valid recipient email.';
      case 'missing-iframe-start':
        return 'The email template is missing the iframe start tag.';
      case 'missing-iframe-end':
        return 'The email template is missing the iframe end tag.';
      case 'missing-iframe-src':
        return 'The email template is missing the iframe src attribute.';
      case 'auth-domain-config-required':
        return 'The authDomain configuration is required for the action code verification link.';
      case 'missing-app-credential':
        return 'The app credential is missing. Please provide valid app credentials.';
      case 'invalid-app-credential':
        return 'The app credential is invalid. Please provide a valid app credential.';
      case 'session-cookie-expired':
        return 'The Firebase session cookie has expired. Please sign in again.';
      case 'uid-already-exists':
        return 'The provided user ID is already in use by another user.';
      case 'invalid-cordova-configuration':
        return 'The provided Cordova configuration is invalid.';
      case 'app-deleted':
        return 'This instance of FirebaseApp has been deleted.';
      case 'user-token-mismatch':
        return 'The provided user\'s token has a mismatch with the authenticated user\'s user ID.';
      case 'web-storage-unsupported':
        return 'Web storage is not supported or is disabled.';
      case 'app-not-authorized':
        return 'The app is not authorized to use Firebase Authentication with the provided API key.';
      case 'keychain-error':
        return 'A keychain error occurred. Please check the keychain and try again.';
      case 'internal-error':
        return 'An internal authentication error occurred. Please try again later.';
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'Invalid login credentials.';
      default:
        return 'An unexpected authentication error occurred. Please try again.';
    }
  }
}











// // Use AppFirebaseAuthException for Firebase authentication-related errors
//
// class FirebaseAuthException implements Exception {
//   /// The associated error message.
//   final String message;
//
//   /// Default constructor with a generic error message.
//   const FirebaseAuthException(
//       [this.message = 'An unexpected error occurred. Please try again.']);
//
//   /// Create an authentication exception from a Firebase authentication exception code.
//   factory FirebaseAuthException.fromCode(String code) {
//     switch (code) {
//       case 'email-already-in-use':
//         return const FirebaseAuthException(
//             'The email address is already registered. Please use a different email.');
//       case 'invalid-email':
//         return const FirebaseAuthException(
//             'The email address provided is invalid. Please enter a valid email.');
//       case 'weak-password':
//         return const FirebaseAuthException(
//             'The password is too weak. Please choose a stronger password.');
//       case 'user-disabled':
//         return const FirebaseAuthException(
//             'This user account has been disabled. Please contact support for assistance.');
//       case 'user-not-found':
//         return const FirebaseAuthException(
//             'Invalid login details. User not found.');
//       case 'wrong-password':
//         return const FirebaseAuthException(
//             'Incorrect password. Please check your password and try again.');
//       case 'INVALID_LOGIN_CREDENTIALS':
//         return const FirebaseAuthException(
//             'Invalid login credentials. Please double-check your information.');
//       case 'too-many-requests':
//         return const FirebaseAuthException(
//             'Too many requests. Please try again later.');
//       case 'invalid-argument':
//         return const FirebaseAuthException(
//             'Invalid argument provided to the authentication method.');
//       case 'invalid-password':
//         return const FirebaseAuthException(
//             'Incorrect password. Please try again.');
//       case 'invalid-phone-number':
//         return const FirebaseAuthException(
//             'The provided phone number is invalid.');
//       case 'operation-not-allowed':
//         return const FirebaseAuthException(
//             'The sign-in provider is disabled for your Firebase project.');
//       case 'session-cookie-expired':
//         return const FirebaseAuthException(
//             'The Firebase session cookie has expired. Please sign in again.');
//       case 'uid-already-exists':
//         return const FirebaseAuthException(
//             'The provided user ID is already in use by another user.');
//       case 'sign_in_failed':
//         return const FirebaseAuthException('Sign-in failed. Please try again.');
//       case 'network-request-failed':
//         return const FirebaseAuthException(
//             'Network request failed. Please check your internet connection.');
//       case 'internal-error':
//         return const FirebaseAuthException(
//             'Internal error. Please try again later.');
//       case 'invalid-verification-code':
//         return const FirebaseAuthException(
//             'Invalid verification code. Please enter a valid code.');
//       case 'invalid-verification-id':
//         return const FirebaseAuthException(
//             'Invalid verification ID. Please request a new verification code.');
//       case 'quota-exceeded':
//         return const FirebaseAuthException(
//             'Quota exceeded. Please try again later.');
//       default:
//         return const FirebaseAuthException();
//     }
//   }
// }
