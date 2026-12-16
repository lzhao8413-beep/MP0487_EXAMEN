# AirlineFlow - Airline Management System
<img width="511" height="278" alt="image" src="https://github.com/user-attachments/assets/2f55eac4-4f27-477a-940d-70df9968486e" />

A command-line airline management application built with Dart. This application demonstrates interactive CLI development, collection management, flight/booking operations, and test-driven development practices for the airline industry.

## Project Focus

AirlineFlow provides a complete airline management solution with:
- **Flight Management**: View, track, and manage available flights with real-time status updates
- **Booking System**: Reserve flights, manage passenger information, and track bookings
- **Flight Operations**: Monitor flight status (On-Time, Delayed, Cancelled, Boarding, In-Flight, Landed)
- **Passenger Management**: Store passenger details, track booking history, and manage reservations
- **Order Management**: Book flights, cancel reservations, and view booking details
- **Command-line Interface**: User-friendly interactive menu for airline operations

## Features

### Flight Management
- View all available flights with departure/arrival times
- Check flight status in real-time (On-Time, Delayed, Cancelled, etc.)
- Monitor available seats per flight
- Track ticket pricing by route and airline
- View delayed flights to notify passengers

### Booking System
- Book flights by selecting flight ID and providing passenger information
- Create new passenger profiles during booking
- Assign seat numbers to passengers
- Generate booking confirmations with booking ID
- View booking history per passenger

### Passenger Management
- Store passenger personal information (name, email, passport, DOB, nationality)
- Track multiple bookings per passenger
- View all reservations for a specific passenger using email
- Calculate total bookings per passenger

### Operations
- Cancel bookings with automatic refund processing
- Update available seats when bookings are made/cancelled
- Track booking status (Confirmed, Pending, Cancelled)
- View revenue from confirmed bookings

## How to Run the Project Locally

### 1. Get Dependencies
First, fetch all project dependencies:

```bash
cd airlines
dart pub get
```

### 2. Run the Application
Execute the main application with:

```bash
dart run bin/main.dart
```

Or alternatively:

```bash
dart run
```

## Interactive Menu Options

The application provides the following menu options:

1. **View Available Flights** - Display all scheduled flights with details
2. **Book a Flight** - Reserve a flight for a passenger
3. **View Delayed Flights** - Check all flights with delays
4. **Cancel a Booking** - Cancel an existing reservation and process refund
5. **View My Bookings** - Look up all bookings for a passenger by email
6. **Exit** - Close the application

## Example Usage

```
=== Welcome to AirlineFlow - Airline Management System ===

--- MAIN MENU ---
1. View Available Flights
2. Book a Flight
3. View Delayed Flights
4. Cancel a Booking
5. View My Bookings
6. Exit

Please select an option (1-6): 1

--- Available Flights ---
Flight #1: SPA101 (Spanair) | Madrid (MAD) → Barcelona (BCN) | Depart: 2024-10-26 14:30:00 | Arrive: 2024-10-26 16:00:00 | Seats: 150 | Price: $89.99 | Status: On-Time
Flight #2: IBE205 (Iberia) | Barcelona (BCN) → Valencia (VLC) | Depart: 2024-10-26 16:30:00 | Arrive: 2024-10-26 17:45:00 | Seats: 120 | Price: $59.99 | Status: Delayed
Flight #3: VUE301 (Vueling) | Madrid (MAD) → Valencia (VLC) | Depart: 2024-10-26 18:30:00 | Arrive: 2024-10-26 20:15:00 | Seats: 180 | Price: $69.99 | Status: On-Time
Flight #4: RYR410 (Ryanair) | Valencia (VLC) → Madrid (MAD) | Depart: 2024-10-27 08:30:00 | Arrive: 2024-10-27 09:50:00 | Seats: 200 | Price: $49.99 | Status: On-Time
--------------------------------------------
```

## Data Structures

### Flight
Represents an airline flight with the following properties:
- Flight ID and flight number
- Departure and destination airports
- Departure and arrival times
- Available seats and ticket price
- Current flight status
- Operating airline name

### Booking
Represents a passenger's reservation with:
- Booking ID and associated flight
- Passenger name and email
- Assigned seat number
- Total price and booking status
- Booking date/time

### Passenger
Stores passenger information including:
- Passenger ID and personal details
- Email and passport number
- Date of birth and nationality
- List of associated booking IDs

## Testing

To run the test suite:

```bash
dart test
```

Or with verbose output:

```bash
dart test -v
```

Tests are located in the `test/` directory and cover:
- Flight lookup and validation
- Booking creation and cancellation
- Passenger management
- Flight status operations

## Project Structure

```
airlines/
├── bin/
│   └── main.dart                 # Main entry point
├── lib/
│   └── src/
│       ├── constants.dart        # App constants and messages
│       └── internal.dart         # Domain models and utility functions
├── test/
│   └── airlines_test.dart        # Test suite
├── pubspec.yaml                  # Package configuration
├── analysis_options.yaml         # Linter rules
└── README.md                      # Documentation
```

## Dependencies

- **lints**: ^6.0.0 - Dart linting rules for code quality
- **test**: ^1.25.6 - Testing framework for Dart

## Airlines Included

- **Spanair** - Premium European carrier with routes between Madrid, Barcelona, and Valencia
- **Iberia** - Spain's flagship airline with comprehensive flight network
- **Vueling** - Low-cost European airline with competitive pricing
- **Ryanair** - Budget airline option for price-conscious travelers

## Core Functions

### Flight Operations
- `findFlightById()` - Locate a flight by its ID
- `validateFlightId()` - Validate flight ID input
- `isFlightAvailable()` - Check if a flight can be booked
- `getDelayedFlights()` - Retrieve all delayed flights

### Booking Management
- `findBookingById()` - Locate a booking by its ID
- `getPassengerBookings()` - Get all bookings for a passenger
- `getBookingDetails()` - Display complete booking information
- `calculateTotalRevenue()` - Sum confirmed booking revenue

### Passenger Operations
- `findPassengerById()` - Locate a passenger by their ID

## Future Enhancements

- Database integration for persistent storage
- Payment processing integration
- Email confirmation system
- Seat map visualization
- Mobile app interface (Flutter)
- Frequent flyer program management
- Real-time flight notifications
- Multi-language support
- Advanced search filters for flights
- Luggage management system
