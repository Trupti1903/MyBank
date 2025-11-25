# Software Requirements Specification (SRS)

## MyBank - Loan Management Application

**Version:** 1.0  
**Date:** November 26, 2025  
**Prepared By:** Development Team

---

## Table of Contents

1. [Introduction](#1-introduction)
2. [Overall Description](#2-overall-description)
3. [System Features](#3-system-features)
4. [External Interface Requirements](#4-external-interface-requirements)
5. [Non-Functional Requirements](#5-non-functional-requirements)
6. [Other Requirements](#6-other-requirements)

---

## 1. Introduction

### 1.1 Purpose
This Software Requirements Specification (SRS) document provides a complete description of all functionalities and requirements for the MyBank Loan Management Application. It is intended for developers, testers, project managers, and stakeholders involved in the development and deployment of the system.

### 1.2 Scope
MyBank is a mobile application designed to streamline the loan application and management process for banking customers. The application enables users to:
- Register and authenticate securely
- Apply for various types of loans
- Track loan application status
- Calculate EMI (Equated Monthly Installment)
- Manage user profiles
- View bank information

### 1.3 Definitions, Acronyms, and Abbreviations
- **SRS**: Software Requirements Specification
- **EMI**: Equated Monthly Installment
- **UI**: User Interface
- **IFSC**: Indian Financial System Code
- **KYC**: Know Your Customer

### 1.4 References
- Flutter Framework Documentation
- Shared Preferences Package Documentation
- Material Design Guidelines

### 1.5 Overview
This document is organized into six main sections covering the introduction, overall description, system features, interface requirements, non-functional requirements, and other requirements.

---

## 2. Overall Description

### 2.1 Product Perspective
MyBank is a standalone mobile application built using Flutter framework. It operates on both Android and iOS platforms and uses local storage (shared_preferences) for data persistence. The application is designed to work offline with plans for future cloud integration.

### 2.2 Product Features
- **User Authentication**: Secure registration and login system
- **Loan Application**: Multi-step form for various loan types
- **Loan Tracking**: View and monitor loan application status
- **EMI Calculator**: Real-time calculation tool
- **Profile Management**: User information management
- **Information Display**: About bank and services

### 2.3 User Classes and Characteristics

#### 2.3.1 End Users (Banking Customers)
- **Technical Expertise**: Basic to intermediate smartphone users
- **Age Group**: 18-65 years
- **Usage Frequency**: Occasional (during loan application process)
- **Primary Goals**: Apply for loans, track applications, calculate EMI

#### 2.3.2 Bank Staff (Future Scope)
- **Technical Expertise**: Intermediate
- **Usage Frequency**: Daily
- **Primary Goals**: Review applications, approve/reject loans

### 2.4 Operating Environment
- **Mobile OS**: Android 6.0+ and iOS 12.0+
- **Device**: Smartphones and tablets
- **Storage**: Minimum 50 MB free space
- **Internet**: Optional (required for future cloud features)

### 2.5 Design and Implementation Constraints
- Must use Flutter framework
- Local data storage using shared_preferences
- Compliance with material design guidelines
- Must work offline
- Data security considerations for sensitive user information

### 2.6 Assumptions and Dependencies
- Users have basic smartphone literacy
- Users provide accurate information during registration
- Device has sufficient storage space
- Future backend integration will be available

---

## 3. System Features

### 3.1 User Registration

#### 3.1.1 Description
Allows new users to create an account in the MyBank system.

#### 3.1.2 Functional Requirements
- **FR-UR-001**: System shall provide input fields for full name, email, mobile number, education, and password
- **FR-UR-002**: System shall validate email format (must contain @)
- **FR-UR-003**: System shall validate mobile number (minimum 10 digits)
- **FR-UR-004**: System shall validate password (minimum 6 characters)
- **FR-UR-005**: System shall store user data locally using shared_preferences
- **FR-UR-006**: System shall display success message upon successful registration
- **FR-UR-007**: System shall navigate to login screen after registration

### 3.2 User Login

#### 3.2.1 Description
Enables registered users to authenticate and access the application.

#### 3.2.2 Functional Requirements
- **FR-UL-001**: System shall provide input fields for email and password
- **FR-UL-002**: System shall verify credentials against stored user data
- **FR-UL-003**: System shall display error message if no account exists
- **FR-UL-004**: System shall display error message for incorrect credentials
- **FR-UL-005**: System shall set user session status to logged in upon successful authentication
- **FR-UL-006**: System shall navigate to dashboard upon successful login
- **FR-UL-007**: System shall provide password visibility toggle

### 3.3 Dashboard

#### 3.3.1 Description
Main navigation hub displaying key features and user information.

#### 3.3.2 Functional Requirements
- **FR-DB-001**: System shall display personalized welcome message with user's name
- **FR-DB-002**: System shall provide navigation cards for: EMI Calculator, Apply Loan, My Loans, and About Bank
- **FR-DB-003**: System shall display profile avatar with navigation to profile screen
- **FR-DB-004**: System shall load user name dynamically from storage

### 3.4 Loan Application

#### 3.4.1 Description
Multi-step form process for applying for various types of loans.

#### 3.4.2 Functional Requirements
- **FR-LA-001**: System shall support the following loan types: Personal, Home, Education, Business, Auto
- **FR-LA-002**: System shall provide 6-step application process:
  - Step 1: Loan Details (type, amount, tenure, purpose)
  - Step 2: Personal Information (name, DOB, phone, email)
  - Step 3: Employment Details (status, employer, income, experience)
  - Step 4: Financial Information (existing loans, credit score, collateral)
  - Step 5: Bank Details (bank name, account number, IFSC)
  - Step 6: Review and Submit
- **FR-LA-003**: System shall calculate EMI in real-time based on loan amount, interest rate, and tenure
- **FR-LA-004**: System shall display EMI breakdown (principal, interest, total payable)
- **FR-LA-005**: System shall validate all input fields:
  - Loan amount: minimum ₹10,000
  - Credit score: 300-900 range
  - Account number: minimum 9 digits
  - IFSC code: exactly 11 characters
- **FR-LA-006**: System shall check eligibility based on:
  - Credit score ≥ 650
  - Debt-to-income ratio ≤ 0.5
  - Monthly income ≥ 3x EMI
- **FR-LA-007**: System shall allow submission even if not eligible (with warning)
- **FR-LA-008**: System shall assign unique application ID
- **FR-LA-009**: System shall save application data to local storage
- **FR-LA-010**: System shall display success message with application ID

### 3.5 My Loans

#### 3.5.1 Description
Display list of all loan applications submitted by the user.

#### 3.5.2 Functional Requirements
- **FR-ML-001**: System shall display all submitted loan applications in reverse chronological order
- **FR-ML-002**: System shall show for each loan: type, amount, status, date, and application ID
- **FR-ML-003**: System shall color-code status badges:
  - Green: Approved
  - Orange: Pending
  - Red: Rejected
- **FR-ML-004**: System shall allow user to tap on loan to view full details
- **FR-ML-005**: System shall display "No loans applied yet" message if list is empty
- **FR-ML-006**: System shall show appropriate icon based on loan type

### 3.6 Loan Details

#### 3.6.1 Description
Detailed view of a specific loan application.

#### 3.6.2 Functional Requirements
- **FR-LD-001**: System shall display loan amount and status prominently
- **FR-LD-002**: System shall show application details (date, ID)
- **FR-LD-003**: System shall show loan terms (tenure, EMI, purpose)
- **FR-LD-004**: System shall show bank details (bank name, account, IFSC)
- **FR-LD-005**: System shall format Application ID as "LN" prefix + timestamp

### 3.7 EMI Calculator

#### 3.7.1 Description
Interactive tool for calculating loan EMI.

#### 3.7.2 Functional Requirements
- **FR-EC-001**: System shall provide sliders for:
  - Loan Amount (₹10,000 - ₹50,00,000)
  - Interest Rate (5% - 20%)
  - Tenure (1 - 30 years)
- **FR-EC-002**: System shall calculate EMI using the formula:
  ```
  EMI = [P × r × (1+r)^n] / [(1+r)^n-1]
  where P = Principal, r = monthly rate, n = months
  ```
- **FR-EC-003**: System shall display:
  - Monthly EMI
  - Total Principal
  - Total Interest
  - Total Amount Payable
- **FR-EC-004**: System shall update calculations in real-time as user adjusts sliders

### 3.8 Profile Management

#### 3.8.1 Description
View and manage user profile information.

#### 3.8.2 Functional Requirements
- **FR-PM-001**: System shall display:
  - Profile picture (default avatar)
  - Username
  - Email
  - Phone number
  - Education
- **FR-PM-002**: System shall load profile data from local storage
- **FR-PM-003**: System shall provide logout functionality
- **FR-PM-004**: System shall clear session and navigate to login screen on logout

### 3.9 About Bank

#### 3.9.1 Description
Information about MyBank services and contact details.

#### 3.9.2 Functional Requirements
- **FR-AB-001**: System shall display bank information:
  - Vision statement
  - Mission statement
  - Contact information (address, phone, email)
- **FR-AB-002**: System shall provide professional, informative content

### 3.10 Forgot Password

#### 3.10.1 Description
Password recovery functionality.

#### 3.10.2 Functional Requirements
- **FR-FP-001**: System shall provide email input field
- **FR-FP-002**: System shall validate email format
- **FR-FP-003**: System shall display success message
- **FR-FP-004**: System shall auto-redirect to login after 3 seconds

---

## 4. External Interface Requirements

### 4.1 User Interface Requirements

#### 4.1.1 General UI Requirements
- **UI-001**: Application shall follow Material Design guidelines
- **UI-002**: Application shall use consistent color scheme:
  - Primary: Purple (#9C27B0)
  - Secondary: Deep Purple (#6A1B9A, #4A148C)
  - Accent colors: Orange, Teal, Blue
- **UI-003**: Application shall be responsive across different screen sizes
- **UI-004**: All interactive elements shall provide visual feedback
- **UI-005**: Loading states shall be indicated with progress indicators

#### 4.1.2 Screen-Specific Requirements
- **UI-006**: Splash screen shall display for 3 seconds with logo animation
- **UI-007**: Forms shall validate input on submission
- **UI-008**: Error messages shall be clear and actionable
- **UI-009**: Success messages shall be visually distinct

### 4.2 Hardware Interfaces
- **HW-001**: Application shall utilize device local storage
- **HW-002**: Application shall adapt to device screen resolution
- **HW-003**: Application shall support both portrait and landscape orientations

### 4.3 Software Interfaces
- **SW-001**: Application shall use Flutter SDK
- **SW-002**: Application shall use shared_preferences package for local storage
- **SW-003**: Application shall support Android API level 21+ and iOS 12+

---

## 5. Non-Functional Requirements

### 5.1 Performance Requirements
- **NFR-P-001**: Application shall launch within 3 seconds
- **NFR-P-002**: Screen transitions shall complete within 300ms
- **NFR-P-003**: EMI calculations shall complete within 100ms
- **NFR-P-004**: Data retrieval from local storage shall complete within 500ms
- **NFR-P-005**: Application shall support up to 100 loan applications per user

### 5.2 Security Requirements
- **NFR-S-001**: User passwords shall be stored in local storage (Note: For production, encryption required)
- **NFR-S-002**: Application shall validate all user inputs
- **NFR-S-003**: Sensitive data shall not be logged
- **NFR-S-004**: Application shall enforce session management
- **NFR-S-005**: Application shall log user out after extended inactivity (future scope)

### 5.3 Usability Requirements
- **NFR-U-001**: Application shall be intuitive for users with basic smartphone knowledge
- **NFR-U-002**: All labels and messages shall be in clear, simple language
- **NFR-U-003**: Application shall provide meaningful error messages
- **NFR-U-004**: Help text shall be provided for complex fields
- **NFR-U-005**: Font size shall be readable (minimum 14px for body text)

### 5.4 Reliability Requirements
- **NFR-R-001**: Application shall function correctly offline
- **NFR-R-002**: Data shall persist across app restarts
- **NFR-R-003**: Application shall handle invalid data gracefully
- **NFR-R-004**: Application shall not crash on edge cases

### 5.5 Maintainability Requirements
- **NFR-M-001**: Code shall follow Flutter/Dart best practices
- **NFR-M-002**: Code shall be modular and well-organized
- **NFR-M-003**: Functions shall have single responsibility
- **NFR-M-004**: Code shall include appropriate comments

### 5.6 Portability Requirements
- **NFR-PT-001**: Application shall run on both Android and iOS platforms
- **NFR-PT-002**: Application shall adapt to different screen sizes
- **NFR-PT-003**: Application shall support devices with varying processing power

---

## 6. Other Requirements

### 6.1 Legal Requirements
- **LR-001**: Application shall comply with data protection regulations
- **LR-002**: Application shall display appropriate disclaimers
- **LR-003**: User consent shall be obtained for data storage

### 6.2 Future Enhancements
- Cloud backup and synchronization
- Push notifications for loan status updates
- Document upload (KYC verification)
- Credit score integration
- Transaction history
- Money transfer functionality
- Biometric authentication
- Multi-language support

### 6.3 Database Requirements
- **DB-001**: Current implementation uses shared_preferences
- **DB-002**: Data structure shall be easily migrated to cloud database
- **DB-003**: Data shall be stored in key-value format

---

## Appendix A: Loan Interest Rates

| Loan Type | Interest Rate (p.a.) |
|-----------|---------------------|
| Personal Loan | 10.5% |
| Home Loan | 8.5% |
| Education Loan | 9.0% |
| Business Loan | 11.0% |
| Auto Loan | 9.5% |

---

## Appendix B: Tenure Options

- 6 months
- 12 months (1 year)
- 24 months (2 years)
- 36 months (3 years)
- 48 months (4 years)
- 60 months (5 years)
- 120 months (10 years)
- 180 months (15 years)
- 240 months (20 years)

---

## Document History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | Nov 26, 2025 | Development Team | Initial SRS creation |

---

## Approval

This SRS document requires approval from:

- [ ] Project Manager
- [ ] Technical Lead
- [ ] Quality Assurance Lead
- [ ] Product Owner
- [ ] Stakeholder Representative

---

**End of Document**
