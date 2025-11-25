# Firebase Setup Guide for MyBank App

## Prerequisites
1. Create a Firebase project at https://console.firebase.google.com/
2. Enable Firebase Authentication (Email/Password method)
3. Create a Firestore Database

## Steps to Configure Firebase:

### 1. Install Firebase CLI
```bash
npm install -g firebase-tools
```

### 2. Login to Firebase
```bash
firebase login
```

### 3. Install FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
```

### 4. Configure Firebase for your Flutter project
Run this command in your project directory:
```bash
flutterfire configure
```

This will:
- Create a Firebase project (or use existing one)
- Register your app with Firebase
- Generate `firebase_options.dart` file automatically
- Configure platforms (Android, iOS, Web, Windows)

### 5. Firestore Database Structure

The app uses the following collections:

#### **users** collection:
```
users/{userId}
├── firstName: string
├── lastName: string
├── email: string
├── phone: string
├── dateOfBirth: string
├── education: string
├── address: string
├── createdAt: timestamp
```

#### **loan_applications** collection:
```
loan_applications/{applicationId}
├── userId: string
├── applicationId: string
├── loanType: string
├── loanAmount: number
├── tenure: string
├── purpose: string
├── interestRate: number
├── monthlyEMI: number
├── totalInterest: number
├── totalPayable: number
├── firstName: string
├── lastName: string
├── email: string
├── phone: string
├── dateOfBirth: string
├── employmentStatus: string
├── employerName: string
├── jobTitle: string
├── monthlyIncome: number
├── workExperience: number
├── existingLoans: number
├── creditScore: number
├── hasCollateral: string
├── isEligible: boolean
├── status: string (Pending, Approved, Rejected)
├── appliedAt: timestamp
├── updatedAt: timestamp
```

### 6. Firestore Security Rules

Set up these security rules in Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null && request.auth.uid == userId;
      allow create: if request.auth != null && request.auth.uid == userId;
      allow update: if request.auth != null && request.auth.uid == userId;
      allow delete: if false; // Users cannot delete their own account
    }
    
    // Loan applications collection
    match /loan_applications/{applicationId} {
      allow read: if request.auth != null && 
                     resource.data.userId == request.auth.uid;
      allow create: if request.auth != null && 
                       request.resource.data.userId == request.auth.uid;
      allow update: if false; // Only admin can update status
      allow delete: if false; // Applications cannot be deleted
    }
  }
}
```

### 7. Firebase Authentication Setup

In Firebase Console:
1. Go to Authentication > Sign-in method
2. Enable "Email/Password" provider
3. (Optional) Enable "Google" provider for social login

### 8. Run the Configuration Command

After installing FlutterFire CLI, run:
```bash
flutterfire configure
```

Choose:
- Select your Firebase project
- Select platforms: android, ios, windows, web
- This will create `lib/firebase_options.dart`

### 9. Test the Connection

Run your app and check the console for Firebase connection messages.

## Manual Configuration (if flutterfire configure doesn't work):

### For Windows:
Create `lib/firebase_options.dart` manually with your Firebase config from the Firebase Console.

## Environment Variables (Optional)
For production, consider using environment variables for sensitive data.

## Next Steps After Setup:
1. Run `flutter pub get`
2. Hot restart your app
3. Try creating an account
4. Check Firebase Console to see the user created
5. Apply for a loan and see it in Firestore

## Troubleshooting:
- If you get "Firebase not initialized" error, make sure `Firebase.initializeApp()` is called in main.dart
- Check that `firebase_options.dart` exists in the lib folder
- Verify internet connection
- Check Firebase Console for any quota limits

## Important Notes:
- The app is configured to work WITH or WITHOUT Firebase
- If Firebase is not configured, it will work with local state
- For production, you MUST configure Firebase
- Keep your `firebase_options.dart` secure (don't commit API keys)
