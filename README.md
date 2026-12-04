# Taxi Ads Driver App

A Flutter mobile application for Taxi Drivers to securely log in and access Taxi Ads services.

## Features

✅ Driver Login

✅ REST API Integration

✅ JWT Authentication

✅ Token Storage using SharedPreferences

✅ Provider State Management

✅ Clean MVVM Architecture

✅ Error Handling

✅ Android Support

---

## Tech Stack

### Frontend
- Flutter
- Dart
- Provider
- HTTP Package
- Shared Preferences

### Backend
- Spring Boot
- Spring Security
- JWT Authentication
- MySQL

---

## Project Structure

```text
lib/
│
├── main.dart
│
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│
├── models/
│   └── taxi_login_response.dart
│
├── services/
│   └── auth_service.dart
│
├── providers/
│   └── auth_provider.dart
│
├── storage/
│   └── token_storage.dart
│
├── screens/
│   ├── login/
│   │   └── login_screen.dart
│   │
│   └── home/
│       └── home_screen.dart
│
└── widgets/
    └── custom_textfield.dart
```

---

## API Configuration

### Login API

```http
POST /api/taxi/login
```

Request:

```json
{
  "email": "ajay@example.in",
  "password": "MyTaxi@2026"
}
```

Response:

```json
{
  "id": "TAXI02",
  "ownerName": "ajay",
  "email": "ajay@example.in",
  "plateNumber": "JH13R2026",
  "token": "JWT_TOKEN"
}
```

---

## Installation

Clone Repository

```bash
git clone https://github.com/your-repository/taxiads.git
```

Move to project folder

```bash
cd taxiads
```

Install dependencies

```bash
flutter pub get
```

Run application

```bash
flutter run
```

---

## Required Packages

```yaml
dependencies:
  flutter:
    sdk: flutter

  provider: ^6.1.2
  http: ^1.2.2
  shared_preferences: ^2.5.3
```

---

## Authentication Flow

1. User enters Email and Password
2. Flutter sends login request to Spring Boot API
3. Backend validates credentials
4. JWT Token is generated
5. Flutter stores token locally
6. User is redirected to Home Screen
7. Future API requests use Bearer Token Authentication

---

## Environment Setup

### Android Emulator

```text
http://10.0.2.2:8080/api
```

### Physical Device

```text
http://YOUR_PC_IP:8080/api
```

Example:

```text
http://192.168.1.10:8080/api
```

---

## Completed Tasks

### Phase 1 - Authentication

- [x] Flutter Project Setup
- [x] Login UI Screen
- [x] Email Validation
- [x] Password Validation
- [x] REST API Integration
- [x] JWT Login
- [x] Provider State Management
- [x] Shared Preferences Storage
- [x] Error Handling
- [x] Navigation to Home Screen

---

## Next Development Tasks

### Phase 2

- [ ] Splash Screen
- [ ] Auto Login using JWT
- [ ] Driver Profile
- [ ] Logout
- [ ] Token Refresh

### Phase 3

- [ ] Dashboard
- [ ] Active Ads
- [ ] Ad History
- [ ] Earnings Screen
- [ ] Notifications

### Phase 4

- [ ] Google Maps Integration
- [ ] Real-time Tracking
- [ ] Analytics Dashboard

---

## Author

Akshay Kumar Prajapati

Taxi Ads Driver Application
Flutter + Spring Boot + JWT Authentication
