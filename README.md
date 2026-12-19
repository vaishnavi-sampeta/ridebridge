# 🚗 RideBridge

> Smart carpooling for college and office commuters — match, ride, split, pay.

Built at **Yugmora Hackathon 2026** · Problem Statements 1 & 2  
Stack: **Serverpod 4.2** · **Flutter 3.50** · **PostgreSQL** · **Serverpod Cloud**

---

## 🧩 What It Does

RideBridge replaces WhatsApp/Instagram DM-based ride coordination with an automated system:

1. **Post a ride** — enter pickup, drop, time, ride type (car/bike), flexibility window, recurring schedule
2. **Get matched** — engine scores partners by route overlap, time compatibility and recurring alignment
3. **Split fare** — transparent breakdown of fuel + tolls + detour per person
4. **Pay via UPI** — one tap opens GPay/PhonePe with pre-filled amount

---

## 👥 Team

| Name | Role | GitHub |
|------|------|--------|
| Vaishnavi Sampeta | Backend – Matching Engine + Post Ride | @vaishnavi-sampeta |
| Person 2 | Backend – Fare Split + Match Accept/Reject | — |
| Person 3 | Flutter – Post Ride Screen + Match Results | — |
| Person 4 | Flutter – Fare Split Screen + Profile | — |

---

## 📁 Project Structure

```
ridebridge/
├── ridebridge_server/          # Serverpod backend
│   ├── lib/src/
│   │   ├── rides/              # Ride & Match models + endpoints
│   │   ├── services/           # Matching engine logic
│   │   └── generated/          # Auto-generated (don't edit)
│   ├── config/                 # Dev/prod/staging configs
│   └── migrations/             # Database migrations
│
├── ridebridge_client/          # Auto-generated client (don't edit)
│
└── ridebridge_flutter/         # Flutter app
    └── lib/
        ├── screens/            # All app screens
        ├── widgets/            # Reusable widgets
        └── main.dart
```

---

## 🚀 Getting Started

### Prerequisites

- [Serverpod App Studio](https://serverpod.dev/appstudio) — installs Flutter, Dart & Serverpod CLI
- Docker (for local PostgreSQL) — bundled with App Studio
- Git

### 1. Clone the repo

```bash
git clone https://github.com/vaishnavi-sampeta/ridebridge.git
cd ridebridge
```

### 2. Open in App Studio

Launch Serverpod App Studio → **Open Project** → select the `ridebridge` folder.

App Studio will automatically:
- Start the PostgreSQL database
- Start the Serverpod backend
- Launch the Flutter web app preview

### 3. Open in Cursor

```bash
cursor .
```

Paste the project prompt from `AGENTS.md` into the Cursor AI chat to get context.

---

## 🏗️ Development Setup (Manual)

If you prefer the terminal:

```bash
# Start the backend (from ridebridge_server/)
cd ridebridge_server
dart pub get
dart run bin/main.dart --apply-migrations

# Start the Flutter app (from ridebridge_flutter/)
cd ridebridge_flutter
flutter pub get
flutter run -d chrome
```

---

## 🔀 Git Workflow

Each person works on their own branch:

```bash
# Create your branch
git checkout -b feature/your-name

# After making changes
git add .
git commit -m "Add matching engine endpoint"
git push origin feature/your-name
```

Then open a Pull Request on GitHub to merge into `main`.

---

## 🧠 Matching Engine

The engine scores ride partners on three factors:

| Factor | Weight | Description |
|--------|--------|-------------|
| Route overlap | 50% | Haversine distance between pickup/drop points |
| Time compatibility | 30% | Departure time overlap within flex windows |
| Recurring alignment | 20% | Common days for daily commuters |

Minimum thresholds: **20% route overlap**, **non-zero time compatibility**.  
Returns top 3 matches sorted by composite score.

---

## 💸 Fare Split Formula

```
Total cost = (distance_km / mileage_kmpl) × fuel_price_per_litre + toll_amount + detour_cost
Each person pays = Total cost / 2
```

UPI deep link format:
```
upi://pay?pa=USER_UPI_ID&pn=RideBridge&am=AMOUNT&cu=INR&tn=RideBridge+Fare
```

---

## 📱 Screens

| Screen | Description |
|--------|-------------|
| Home | Active ride, quick post button |
| Post Ride | Pickup, drop, time, type, flex, recurring |
| Match Results | Top 3 matches with score bar + overlap % |
| Fare Split | Breakdown per person + UPI pay button |
| Profile | Name, phone, UPI ID, reliability score |

---

## ☁️ Deploy to Serverpod Cloud

```bash
# From App Studio
Click "Publish to Cloud" → follow the steps

# Or via CLI
serverpod cloud deploy
```

---

## 📌 Problem Statements Addressed

- **PS1 — Automating Manual Matching:** matching engine with route overlap, time flex, recurring schedules
- **PS2 — Fair Cost Splitting:** transparent fare calculator with UPI settlement

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Backend | Serverpod 4.2 (Dart) |
| Database | PostgreSQL |
| Frontend | Flutter 3.50 |
| Maps/Distance | Haversine formula (offline), Google Maps API (optional) |
| Payments | UPI deep link (GPay/PhonePe) |
| Hosting | Serverpod Cloud |
| AI Editor | Cursor + Grok 4.7 |
