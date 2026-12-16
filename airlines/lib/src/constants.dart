/// App constants for airline management system
class AppConstants {
  // ===== Welcome & Main Menu Messages =====
  static const String welcomeMessage = '=== Welcome to AirlineFlow - Airline Management System ===';
  static const String mainMenuTitle = '--- MAIN MENU ---';
  static const String menuOption1 = '1. View Available Flights';
  static const String menuOption2 = '2. Book a Flight';
  static const String menuOption3 = '3. View Delayed Flights';
  static const String menuOption4 = '4. Cancel a Booking';
  static const String menuOption5 = '5. View My Bookings';
  static const String menuOption6 = '6. Exit';
  static const String menuPrompt = 'Please select an option (1-6): ';

  // ===== Flight Messages =====
  static const String flightsTitle = '--- Available Flights ---';
  static const String flightsSeparator = '--------------------------------------------';
  static const String noFlightsMessage = '(No flights available)';
  
  // ===== Delayed Flights Messages =====
  static const String delayedFlightsTitle = '--- Delayed Flights ---';
  static const String noDelayedFlightsMessage = '(No delayed flights)';

  // ===== Booking Messages =====
  static const String bookingTitle = '--- Flight Booking ---';
  static const String bookingsSeparator = '--------------------------------------------';
  static const String noBookingsMessage = '(No bookings found)';
  static const String enterFlightIdPrompt = 'Enter the Flight ID to book: ';
  static const String enterPassengerNamePrompt = 'Enter passenger name: ';
  static const String enterPassengerEmailPrompt = 'Enter passenger email: ';
  static const String enterSeatNumberPrompt = 'Enter seat number (e.g., 12A): ';
  static const String enterBookingIdPrompt = 'Enter the Booking ID to cancel: ';

  // ===== Success & Error Messages =====
  static const String flightViewedSuccess = '--> [Success] Viewing available flights';
  static const String bookingCreatedSuccess = '--> [Success] Booking created with ID: {0}';
  static const String bookingCancelledSuccess = '--> [Success] Booking {0} has been cancelled';
  static const String invalidFlightIdError = '--> [Error] Invalid Flight ID. Please try again.';
  static const String invalidBookingIdError = '--> [Error] Invalid Booking ID. Please try again.';
  static const String flightNotAvailableError = '--> [Error] Flight is not available for booking.';
  static const String invalidMenuChoiceError = '--> [Error] Invalid choice. Please enter a number between 1 and 6.';
  static const String sessionExitMessage = '\nThank you for using AirlineFlow. Safe travels!';

  // ===== Flight Status Constants =====
  static const String flightStatusOnTime = 'On-Time';
  static const String flightStatusDelayed = 'Delayed';
  static const String flightStatusCancelled = 'Cancelled';
  static const String flightStatusBoarding = 'Boarding';
  static const String flightStatusInFlight = 'In-Flight';
  static const String flightStatusLanded = 'Landed';

  // ===== Booking Status Constants =====
  static const String bookingStatusConfirmed = 'Confirmed';
  static const String bookingStatusPending = 'Pending';
  static const String bookingStatusCancelled = 'Cancelled';

  // ===== Airline Names =====
  static const String airlineSpanair = 'Spanair';
  static const String airlineIberia = 'Iberia';
  static const String airlineVueling = 'Vueling';
  static const String airlineRyanair = 'Ryanair';

  // ===== Default Flights =====
  static const int flight1Id = 1;
  static const String flight1Number = 'SPA101';
  static const String flight1From = 'Madrid (MAD)';
  static const String flight1To = 'Barcelona (BCN)';
  static const int flight1Seats = 150;
  static const double flight1Price = 89.99;
  static const String flight1Airline = airlineSpanair;

  static const int flight2Id = 2;
  static const String flight2Number = 'IBE205';
  static const String flight2From = 'Barcelona (BCN)';
  static const String flight2To = 'Valencia (VLC)';
  static const int flight2Seats = 120;
  static const double flight2Price = 59.99;
  static const String flight2Airline = airlineIberia;

  static const int flight3Id = 3;
  static const String flight3Number = 'VUE301';
  static const String flight3From = 'Madrid (MAD)';
  static const String flight3To = 'Valencia (VLC)';
  static const int flight3Seats = 180;
  static const double flight3Price = 69.99;
  static const String flight3Airline = airlineVueling;

  static const int flight4Id = 4;
  static const String flight4Number = 'RYR410';
  static const String flight4From = 'Valencia (VLC)';
  static const String flight4To = 'Madrid (MAD)';
  static const int flight4Seats = 200;
  static const double flight4Price = 49.99;
  static const String flight4Airline = airlineRyanair;
}
