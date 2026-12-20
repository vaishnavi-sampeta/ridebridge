# RideBridge — Project Documentation
### Yugmora Hackathon 2026 | Problem Statements 1 & 2

---

## 1. Problem Statement

College students and office commuters in India rely on WhatsApp groups and Instagram DMs to find carpooling partners. This manual process has three core problems:

1. **No matching system** — people post in groups and hope someone replies who is going the same way at the same time. It is slow, unreliable, and only works within existing social circles.
2. **No fair cost split** — when a match is found, the cost split is negotiated manually with no transparency or formula. The driver often absorbs the detour cost silently.
3. **No accountability** — no verification, no ratings, no record of who rode with whom.

These problems cause people to either drive alone (wasteful, costly) or drop out of carpooling entirely.

---

## 2. Proposed Solution

**RideBridge** is a carpooling platform that automates matching and fare splitting for daily commuters.

### Core flow
1. A driver registers their vehicle, gets verified, and posts a ride with their route, departure time, and flexibility window.
2. Passengers browse live driver posts and request to join with their own pickup and drop points.
3. The server measures route overlap between the passenger's route and the driver's route and rejects requests where the overlap is below 20%, so drivers only see relevant requests.
4. The driver reviews pending requests and accepts them one by one until the seat count is reached.
5. The fare is split automatically based on shared kilometres, solo kilometres, and any detour the driver takes to pick up the passenger — not a flat 50/50.
6. The passenger pays via UPI (GPay/PhonePe) with the amount pre-filled in a single tap.
7. After the ride, the passenger rates the driver. The driver's rating and average score are visible on their profile.

### Key design decisions
- **One account per phone number** — no duplicate accounts, no email or OTP needed for the demo.
- **Verified drivers only** — a driver must submit licence number, vehicle RC, and vehicle details before posting rides. Editing those details resets verification.
- **Route-based matching, not social** — the engine works on GPS coordinates, not mutual contacts.
- **Offline capable** — route scoring uses the Haversine formula with no external map API dependency.

---

## 3. Technical Documentation

### 3.1 Architecture

```
Flutter (Web/Mobile)
        │
        │  HTTP (Serverpod protocol)
        ▼
Serverpod Backend (Dart)
        │
        ▼
PostgreSQL Database
        │
        ▼
Serverpod Cloud (Hosting)
```

The Flutter app communicates with the Serverpod backend through a type-safe auto-generated client. All business logic lives on the server.

### 3.2 Tech Stack

| Layer | Technology | Version |
|-------|------------|---------|
| Backend | Serverpod (Dart) | 4.2.0 |
| Frontend | Flutter | 3.50 |
| Database | PostgreSQL | — |
| Hosting | Serverpod Cloud | — |
| Distance calculation | Haversine formula | — |
| Payments | UPI deep link | — |

### 3.3 Project Structure

```
ridebridge/
├── ridebridge_server/
│   ├── lib/src/
│   │   ├── rides/
│   │   │   ├── guest_endpoint.dart       # All app endpoints (no-auth)
│   │   │   ├── match_endpoint.dart       # Match accept/reject
│   │   │   ├── ride.spy.yaml             # Ride model
│   │   │   ├── ride_match.spy.yaml       # RideMatch model
│   │   │   └── ride_rating.spy.yaml      # RideRating model
│   │   ├── services/
│   │   │   ├── matching_engine.dart      # Route + time scoring
│   │   │   └── geo.dart                  # Haversine distance
│   │   └── generated/                    # Auto-generated ORM
│   └── migrations/                       # Database migrations
│
├── ridebridge_client/                    # Auto-generated typed client
│
└── ridebridge_flutter/
    └── lib/
        ├── screens/                      # All app screens
        ├── widgets/                      # Reusable widgets
        └── client.dart                   # Server connection config
```

### 3.4 Database Models

**RideUser** — one row per phone number  
Fields: `id`, `name`, `phone`, `email`, `role`, `upiId`, `emergencyContact`, `photoUrl`, `collegeCompanyId`, `reliabilityScore`, `totalRides`

**DriverProfile** — driver documents, one row per user  
Fields: `authUserId`, `licenceNumber`, `licencePhoto`, `rcNumber`, `vehicleModel`, `vehicleNumber`, `seatsAvailable`, `verified`, `verifiedAt`

**Ride** — one row per posted ride (driver) or request stub (passenger)  
Fields: `id`, `userId`, `pickupLat`, `pickupLng`, `pickupAddress`, `dropLat`, `dropLng`, `dropAddress`, `rideType`, `role`, `availableSeats`, `departureTime`, `flexMinutes`, `isRecurring`, `recurringDays`, `status`, `createdAt`

**RideMatch** — links a driver ride to a passenger ride  
Fields: `id`, `rideAId` (driver), `rideBId` (passenger), `overlapPercent`, `matchScore`, `status`, `fareTotal`, `fareShareA`, `fareShareB`, `detourKm`, `createdAt`

**RideRating** — passenger rates a driver  
Fields: `id`, `driverUserId`, `passengerUserId`, `stars`, `comment`, `createdAt`

### 3.5 Matching Engine

The engine scores each driver-passenger pair on three factors:

| Factor | Weight | Method |
|--------|--------|--------|
| Route overlap | 50% | Haversine proximity of pickup and drop points relative to route length |
| Time compatibility | 30% | Overlap of the two flexibility windows as a fraction of the larger window |
| Recurring alignment | 20% | Fraction of common days for recurring commuters |

**Route overlap formula:**
```
pickupGap  = haversineKm(driverPickup, passengerPickup)
dropGap    = haversineKm(driverDrop, passengerDrop)
avgLen     = (driverRouteKm + passengerRouteKm) / 2
proximity  = (pickupGap + dropGap) / 2
overlap    = max(0, 1 − proximity / avgLen)
```

Requests with overlap below 0.20 (20%) are rejected before a match row is created.

**Last-mile metro rule:** When both rides end within 1.5 km of the same Hyderabad metro station, the drop gap is counted as zero — two people pooling to the same station match on pickup proximity alone.

**Minimum threshold:** overlap ≥ 20% AND time compatibility > 0.

### 3.6 Fare Split Formula

```
sharedKm        = min(driverRouteKm, passengerRouteKm)
soloDriverKm    = driverRouteKm − sharedKm
soloPassengerKm = passengerRouteKm − sharedKm
detourKm        = haversineKm(driverPickup, passengerPickup)

costPerKm       = fuelPrice / mileage          (₹103/L ÷ 15 km/L = ₹6.87/km)

sharedFuel      = sharedKm × costPerKm
driver pays     = sharedFuel / 2 + soloDriverKm × costPerKm
passenger pays  = sharedFuel / 2 + soloPassengerKm × costPerKm + detourKm × costPerKm
```

The passenger pays for the detour the driver made to pick them up. This is the key difference from a flat 50/50 split.

### 3.7 Key Endpoints (GuestEndpoint)

| Endpoint | Purpose |
|----------|---------|
| `registerUser` | Register or retrieve a user by phone number |
| `postRideAsUser` | Driver posts a ride (requires verified profile) |
| `getDriverPosts` | List of open driver rides with free seats |
| `requestRide` | Passenger requests to join a driver ride; runs overlap check |
| `getPendingRequestsForDriver` | Driver polls for incoming passenger requests |
| `acceptRequest` | Driver accepts a request; calculates fare split |
| `rejectRequest` | Driver rejects a request |
| `getRequestStatus` | Passenger polls for accept/reject decision |
| `rateDriver` | Passenger submits a star rating after a completed ride |
| `saveDriverProfile` | Save driver documents; editing key fields resets verification |
| `verifyDriverProfile` | Mark a driver as verified (operator action) |

### 3.8 App Screens

| Screen | Description |
|--------|-------------|
| Register | Name + phone sign-up |
| Role Selection | Pick driver or passenger |
| Driver Profile | Submit licence, RC, vehicle details |
| Home (Driver) | Active ride status, post ride button |
| Post Ride | Pickup, drop, time, type, flex, recurring |
| Driver Waiting | Live list of incoming requests; accept/reject |
| Fare Split | Breakdown per person + UPI pay button |
| Home (Passenger) | Browse open driver posts |
| Match Results | Filtered rides sorted by match score |
| Passenger Waiting | Poll for driver's accept/reject decision |
| Profile | Edit name, UPI ID, view driver ratings |

---

## 4. Future Scope

- **OTP phone verification** — the backend already has a `PhoneAuthEndpoint`; connecting it to the UI adds real identity verification.
- **Live GPS tracking** — replace preset locations with real-time location during the ride.
- **Google Maps integration** — replace Haversine straight-line distance with actual road distance for more accurate fare splits.
- **In-app chat** — allow driver and passenger to coordinate pickup details without leaving the app.
- **Scheduled/recurring rides** — automatically re-post a recurring ride daily and notify matched regular partners.
- **Driver earnings dashboard** — show total rides, earnings, and reliability score over time.
- **Admin panel** — web interface for operators to review and approve driver documents instead of the current demo `verifyDriverProfile` endpoint.
- **Toll integration** — pull actual toll data for the route and include it in the fare split.
- **Android/iOS apps** — the Flutter frontend is already cross-platform; building native apps adds push notifications for new requests and matches.

---

## 5. Real-World Applications

**College campuses**  
Students commuting from the same area to the same college every day form a natural recurring carpooling pool. RideBridge matches them automatically instead of relying on batch WhatsApp messages.

**IT corridors**  
Large office parks (Hyderabad HITEC City, Bangalore Electronic City) have thousands of employees arriving within a narrow time window. RideBridge reduces solo-car traffic and parking pressure.

**Last-mile connectivity**  
The metro station pooling rule specifically targets commuters who drive to a metro station. Two people from different areas heading to the same station can share that leg, reducing per-person cost significantly.

**Smaller cities**  
Cities with limited public transport options see high private vehicle use. A route-overlap-based carpooling tool reduces fuel costs and road congestion without requiring government infrastructure investment.

**Environmental impact**  
Every shared ride removes one car from the road for that trip. At scale — even 10,000 daily shared rides — the reduction in fuel consumption and emissions is measurable.

---

## 6. Team Contribution Details

| Name | Role | Contributions |
|------|------|---------------|
| Vaishnavi Sampeta | Backend Lead | Matching engine, ride posting endpoint, route overlap algorithm, server architecture, Serverpod Cloud deployment |
| Person 2 | Backend | Fare split calculation, match accept/reject endpoints, driver ratings system |
| Person 3 | Flutter | Post Ride screen, Match Results screen, preset location picker widget |
| Person 4 | Flutter | Fare Split screen, Profile screen, Driver Waiting screen, UPI payment deep link |

All team members collaborated on model design, database schema, and end-to-end testing.

---

## 7. Declaration of Originality

We, the team behind RideBridge, declare that:

1. The project submitted is our own original work, conceived and built during the Yugmora Hackathon 2026.
2. The codebase, matching algorithm, fare split formula, and application design are created by us and have not been copied from any other project or submission.
3. We have used open-source frameworks and libraries (Flutter, Serverpod, PostgreSQL) in accordance with their respective licences.
4. The Haversine formula used for distance calculation is a standard mathematical formula available in the public domain; our implementation is our own.
5. No part of this project was submitted to any other hackathon or competition before this event.
6. We acknowledge that any breach of this declaration may result in disqualification.

**Team:** Vaishnavi Sampeta and teammates  
**Hackathon:** Yugmora Hackathon 2026  
**Live URL:** https://ridebridge.serverpod.space  
**Repository:** https://github.com/vaishnavi-sampeta/ridebridge
