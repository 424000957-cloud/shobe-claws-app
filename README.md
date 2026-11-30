# Shobe.claws — Nail Salon Booking & Studio Management App

A multi-role Flutter mobile application built for **PC16 – Mobile Development (Week 18 Terminal Assessment)** that streamlines appointment scheduling, client aftercare education, and studio financial tracking.

## Group Members & Contributions
- **Atibagos, Angela (Group Leader):** Centralized state management (`StudioDataStore`), booking workflow, downpayment/cancellation rules, and notifications.
- **Ardales, Ma. Jaslene:** Boutique UI/UX theming, Client Home, Services catalog, customization options, and nail aftercare guides.
- **Gabriel, Sam Jared:** Dual-role Sign In / Sign Up authentication, Nail Tech booking approval queue, and interactive Calendar slot manager.
- **Nabayat, Charisse:** Monthly Profit & free-text Expense tracker, Client Profile & Claw Rewards loyalty card, and QA testing.

## Features

### Client Side
- **Unified Sign-In & Sign-Up:** Single authentication portal with automatic role routing (`Client` vs. `Nail Tech`).
- **Services Menu & Customization:** Browse BIAB, Soft Gel, Gel-X Extensions, Nail Art, and Removal services with live price calculation for nail shape, length tiers, and add-ons.
- **Smart Booking Calendar:** Clients can only select dates and time slots opened by the Nail Technician, paired with a mandatory **₱200 Downpayment & Cancellation Policy** confirmation.
- **Schedule, Reminders & Loyalty Card:** Track booking status, receive upcoming appointment reminders, view nail aftercare tips, and collect stamps on the **Claw Rewards Card**.

### Nail Technician (Admin) Side
- **Bookings Queue:** Approve, decline, or mark client sessions as completed (automatically awarding client loyalty stamps).
- **Calendar Slot Management:** Open or close full days or toggle individual time slots in real time.
- **Monthly Sales, Weekly Profit & Expenses:** Track gross sales (including non-refundable cancellation fees), weekly profit, client counts across months, and log studio expenses to compute monthly net profit.

## Demo Accounts
- **Client:** `angela@shobeclaws.ph` / `password123`
- **Nail Tech:** `tech@shobeclaws.ph` / `admin123`
- **Nail Tech Registration Invite Code:** `SHOBE2026`

## How to Run
```bash
flutter pub get
flutter run -d chrome
