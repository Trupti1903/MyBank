# MyBank - Loan Management Application

## Overview
MyBank is a modern Flutter application for loan management with a beautiful purple-themed UI design. The app provides a complete user experience from onboarding to loan management.

## Features

### 1. **Splash Screen**
   - Displays MyBank logo with animation
   - Auto-navigates to Welcome screen after 3 seconds

### 2. **Welcome Screen**
   - Purple gradient background
   - Bank icon with welcome message
   - Login and Register buttons

### 3. **Login Screen**
   - Email and password fields
   - Form validation
   - Forgot Password option
   - Beautiful purple gradient background

### 4. **Registration Screen**
   - Full Name field
   - Email field
   - Education field
   - Password field (minimum 6 characters)
   - Form validation
   - Link to Login screen

### 5. **Dashboard**
   - Four colorful cards:
     - **Profile** (Blue) - View user profile
     - **About Bank** (Teal) - Bank information
     - **Apply Loan** (Purple) - Apply for new loans
     - **My Loans** (Dark Purple) - View existing loans

### 6. **Profile Screen**
   - User avatar
   - Personal information cards (Email, Education, Phone, Address)
   - Edit Profile button

### 7. **About Bank Screen**
   - Bank logo and description
   - Services offered (Home, Education, Business, Auto loans)
   - Contact information

### 8. **Apply Loan Screen**
   - Loan type selection dropdown
   - Loan amount input
   - Tenure selection
   - Purpose description
   - Form validation and submission

### 9. **My Loans Screen**
   - List of active loans with details
   - Loan cards showing:
     - Loan type with icon
     - Status badge
     - Loan amount and remaining balance
     - Monthly payment
   - Summary card with total outstanding amount

## Color Scheme
- **Primary Purple**: `#8B3A9C`
- **Dark Purple**: `#6A1B9A`
- **Profile Blue**: `#4A5BC7`
- **About Bank Teal**: `#00A896`
- **Apply Loan Purple**: `#9C27B0`
- **My Loans Purple**: `#7B1FA2`

## Technology Stack
- **Framework**: Flutter
- **Language**: Dart
- **UI Components**: Material Design 3
- **Platforms Supported**: Windows, Android, iOS, Web, Linux, macOS

## Project Structure
```
lib/
├── main.dart                          # App entry point
└── screens/
    ├── splash_screen.dart            # Splash/Loading screen
    ├── welcome_screen.dart           # Welcome page with Login/Register
    ├── login_screen.dart             # User login
    ├── register_screen.dart          # User registration
    ├── dashboard_screen.dart         # Main dashboard
    ├── profile_screen.dart           # User profile
    ├── about_bank_screen.dart        # Bank information
    ├── apply_loan_screen.dart        # Loan application form
    └── my_loans_screen.dart          # View existing loans
```

## How to Run

### Prerequisites
- Flutter SDK installed
- Visual Studio (for Windows development)
- Android Studio (for Android development)

### Commands

1. **Run on Windows:**
   ```bash
   flutter run -d windows
   ```

2. **Run on Chrome (Web):**
   ```bash
   flutter run -d chrome
   ```

3. **Run on Android:**
   ```bash
   flutter run -d android
   ```

4. **Build Release (Windows):**
   ```bash
   flutter build windows
   ```

## Navigation Flow
```
Splash Screen (3s)
    ↓
Welcome Screen
    ├── Login → Dashboard
    └── Register → Login → Dashboard
                      ↓
                 Dashboard
                      ├── Profile
                      ├── About Bank
                      ├── Apply Loan
                      └── My Loans
```

## Key Features
✅ Beautiful gradient UI matching the design mockups
✅ Form validation on all input fields
✅ Smooth navigation between screens
✅ Responsive design
✅ Material Design 3 components
✅ Purple color theme throughout
✅ User-friendly interface

## Future Enhancements
- Backend integration for authentication
- Real loan application processing
- Payment gateway integration
- Loan calculator
- Notifications for payment reminders
- Document upload functionality
- Credit score checking
- Firebase/Supabase integration

## Developer Notes
- All forms include proper validation
- Navigation uses MaterialPageRoute
- Screens are organized in separate files for maintainability
- Color scheme is consistent with the UI designs provided
- Currently uses mock data for demonstration

---
Created with Flutter 💙 by MyBank Team
