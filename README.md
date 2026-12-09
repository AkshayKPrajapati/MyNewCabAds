# TaxiAds Driver App

A Flutter mobile app for **taxi drivers** on the TaxiAds platform, an in-cab taxi advertising system. Screens (usually tablets) mounted inside taxis play short video ads to passengers during rides, and drivers earn from the ads played in their cab.

This app is the driver-side client for the [TaxiAds Backend](https://github.com/AkshayKPrajapati/TaxiAdsBackend) (Spring Boot REST API). Today it covers driver login; the roadmap below follows the backend's phases (vehicles and devices, active ads, playback, earnings).

## How the Platform Works

```
 Advertiser ──► uploads video ad, picks campaign, budget, targeting
      │
      ▼
   Admin ──► reviews and approves ads and campaigns
      │
      ▼
 Backend ──► schedules ads and serves a playlist to each taxi screen
      │
      ▼
 Taxi tablet ──► plays ads during rides, reports playback back
      │
      ▼
 Backend ──► analytics for advertisers, earnings for drivers   ◄── this app (driver side)
```

| Role | What they do |
|---|---|
| **Advertiser** | Creates ad campaigns, uploads videos, sets budget and targeting, views reports |
| **Driver** (this app) | Registers, logs in, links a vehicle and a screen, earns from ads played in the cab |
| **Admin** | Approves drivers, advertisers, ads and campaigns; manages devices |

## Current Status

| Module | Status |
|---|---|
| Driver login (email or phone), JWT storage | Done |
| Home screen after login | Done (placeholder) |
| Driver registration screen | Planned |
| Auto login, profile, logout | Planned |
| Vehicle and device linking, active ads, earnings | Planned (needs backend Phases 2 to 6) |

## Features (Implemented)

- Driver login with **email or phone number** and password
- REST API integration with the Spring Boot backend
- JWT authentication (token sent as a Bearer token on protected requests)
- Token storage using SharedPreferences
- Provider state management
- MVVM-style architecture
- Form validation and error handling
- Android support

## Tech Stack

### App

| Area | Technology |
|---|---|
| Framework | Flutter, Dart |
| State management | Provider |
| Networking | `http` package |
| Local storage | `shared_preferences` |

### Backend

| Area | Technology |
|---|---|
| Framework | Spring Boot, Spring Web, Spring Data JPA |
| Security | Spring Security, JWT (JJWT), BCrypt |
| Database | PostgreSQL |
| API docs | Swagger / OpenAPI |

## Project Structure

```text
lib/
│
├── main.dart
│
├── core/
│   └── constants/
│       └── api_constants.dart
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
│   └── home/
│       └── home_screen.dart
│
└── widgets/
    └── custom_textfield.dart
```

## Backend Setup

Run the backend first. See the [backend README](https://github.com/AkshayKPrajapati/TaxiAdsBackend) for full steps. In short:

1. Install JDK 17+ and PostgreSQL
2. Create the database: `CREATE DATABASE taxiadsdb;`
3. Set the datasource, `jwt.secret` and admin values in `application.properties`
4. Start it with `./mvnw spring-boot:run` (runs on `http://localhost:8080`)

A driver account is needed to log in. Create one with the register endpoint below.

## API Configuration

Endpoints used by this app (driver endpoints of the backend):

| Method | Endpoint | Access | Used for |
|---|---|---|---|
| POST | `/api/drivers/register` | Public | Create a driver account |
| POST | `/api/drivers/login` | Public | Log in, receive JWT |
| GET | `/api/drivers/me` | Logged-in driver | Load driver profile |

### Register

```http
POST /api/drivers/register
```

```json
{
  "name": "Ravi Kumar",
  "email": "ravi@example.com",
  "phone": "9876543210",
  "password": "Password@123",
  "vehicleNumber": "BR01AB1234"
}
```

The backend normalises the vehicle number (uppercase, no spaces) and generates a driver code such as `Driver01`. A duplicate email or phone returns `409 Conflict`.

### Login

```http
POST /api/drivers/login
```

Request (`identifier` is an email **or** a phone number):

```json
{
  "identifier": "ravi@example.com",
  "password": "Password@123"
}
```

Response: the backend returns a JWT token along with the driver's details. Check the exact response fields in Swagger (or the backend `DriverController`) and keep `taxi_login_response.dart` in sync with them.

### Protected requests

```http
GET /api/drivers/me
Authorization: Bearer <your_jwt_token>
```

Tokens carry a `type` claim, so a driver token cannot be used on admin or advertiser endpoints.

### Error responses

| Status | Meaning |
|---|---|
| 400 | Validation failed |
| 401 | Invalid credentials or missing/invalid token |
| 403 | Authenticated but not allowed |
| 404 | Resource not found |
| 409 | Duplicate email or phone |

## Installation

```bash
git clone https://github.com/your-repository/taxiads.git
cd taxiads
flutter pub get
flutter run
```

### Required packages

```yaml
dependencies:
  flutter:
    sdk: flutter

  provider: ^6.1.2
  http: ^1.2.2
  shared_preferences: ^2.5.3
```

## Environment Setup

Set the base URL in `lib/core/constants/api_constants.dart`.

| Environment | Base URL |
|---|---|
| Android emulator | `http://10.0.2.2:8080/api` |
| Physical device | `http://YOUR_PC_IP:8080/api` (for example `http://192.168.1.10:8080/api`) |

The phone and the PC must be on the same network, and the PC firewall must allow port 8080. Plain `http` on Android needs cleartext traffic enabled for development.

> Never commit real secrets or production URLs. Use HTTPS in any shared or production build.

## Authentication Flow

1. Driver enters email or phone, and password
2. App sends `POST /api/drivers/login` to the backend
3. Backend validates credentials and returns a JWT
4. App stores the token with SharedPreferences
5. Driver is taken to the Home screen
6. Later requests send `Authorization: Bearer <token>`
7. On `401`, the app should clear the token and return to login

## Completed Tasks

### Phase 1: Authentication

- [x] Flutter project setup
- [x] Login UI
- [x] Email / phone and password validation
- [x] REST API integration
- [x] JWT login
- [x] Provider state management
- [x] Token storage with SharedPreferences
- [x] Error handling
- [x] Navigation to Home screen

## Roadmap

Phases follow the backend roadmap, since each app feature depends on a backend module.

### Phase 2: Account and session

- [ ] Align login request with the backend (`identifier` instead of `email`) and update the model
- [ ] Driver registration screen (name, email, phone, password, vehicle number)
- [ ] Splash screen
- [ ] Auto login using the stored JWT
- [ ] Driver profile from `GET /api/drivers/me`
- [ ] Logout (clear token)
- [ ] Handle expired token and `401` globally
- [ ] Show account approval status (admin approves drivers)

### Phase 3: Vehicle and in-cab device (backend Phase 2)

- [ ] Vehicle details screen (registration number, type, city, documents, approval status)
- [ ] Pair the cab's screen with the vehicle (device code or QR)
- [ ] Device online / offline status

### Phase 4: Ads and playback (backend Phases 3 to 5)

- [ ] Dashboard
- [ ] Active ads in my cab
- [ ] Ad history
- [ ] Hours online and ads played
- [ ] Notifications

### Phase 5: Earnings (backend Phase 6)

- [ ] Earnings screen
- [ ] Payout requests
- [ ] Transaction history

### Phase 6: Production readiness

- [ ] Secure token storage (for example `flutter_secure_storage`) instead of SharedPreferences
- [ ] Refresh tokens (when the backend adds them)
- [ ] Environment-based API configuration (dev / prod)
- [ ] Unit and widget tests
- [ ] CI pipeline
- [ ] iOS support

### Ideas for Later

- Google Maps and real-time tracking
- Analytics dashboard
- Emergency and public-service messages
- Multi-language support

## Related Projects

- [TaxiAds Backend](https://github.com/AkshayKPrajapati/TaxiAdsBackend): Spring Boot REST API

## Author

**Akshay Kumar Prajapati**: [@AkshayKPrajapati](https://github.com/AkshayKPrajapati)
