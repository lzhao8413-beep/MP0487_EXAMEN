import 'package:airlines/src/constants.dart';

/// Represents a Flight in the airline system
class Flight {
  final int id;
  final String flightNumber;
  final String departure;
  final String destination;
  final DateTime departureTime;
  final DateTime arrivalTime;
  int availableSeats; // Mutable to track seat changes
  final double ticketPrice;
  final String status; // On-Time, Delayed, Cancelled, Boarding, In-Flight, Landed
  final String airline;

  Flight({
    required this.id,
    required this.flightNumber,
    required this.departure,
    required this.destination,
    required this.departureTime,
    required this.arrivalTime,
    required this.availableSeats,
    required this.ticketPrice,
    required this.status,
    required this.airline,
  });

  @override
  String toString() {
    final depTime = departureTime.toString().split('.')[0];
    final arrTime = arrivalTime.toString().split('.')[0];
    return 'Flight #$id: $flightNumber ($airline) | $departure → $destination | Depart: $depTime | Arrive: $arrTime | Seats: $availableSeats | Price: \$$ticketPrice | Status: $status';
  }
}

/// Represents a Booking/Reservation for a flight
class Booking {
  final int id;
  final int flightId;
  final String passengerName;
  final String passengerEmail;
  final String seatNumber;
  final double totalPrice;
  final String bookingStatus; // Confirmed, Pending, Cancelled
  final DateTime bookingDate;

  Booking({
    required this.id,
    required this.flightId,
    required this.passengerName,
    required this.passengerEmail,
    required this.seatNumber,
    required this.totalPrice,
    required this.bookingStatus,
    required this.bookingDate,
  });

  @override
  String toString() {
    final bookDate = bookingDate.toString().split(' ')[0];
    return 'Booking #$id | Flight #$flightId | Passenger: $passengerName | Email: $passengerEmail | Seat: $seatNumber | Price: \$$totalPrice | Status: $bookingStatus | Date: $bookDate';
  }
}

/// Represents Passenger Information
class Passenger {
  final int id;
  final String name;
  final String email;
  final String passportNumber;
  final String dateOfBirth;
  final String nationality;
  final List<int> bookingIds; // List of booking IDs for this passenger

  Passenger({
    required this.id,
    required this.name,
    required this.email,
    required this.passportNumber,
    required this.dateOfBirth,
    required this.nationality,
    required this.bookingIds,
  });

  @override
  String toString() =>
      'Passenger #$id: $name | Email: $email | Passport: $passportNumber | DOB: $dateOfBirth | Nationality: $nationality | Bookings: ${bookingIds.length}';
}

/// Finds a flight by ID in the flight list
///
/// [flights] The list of available flights
/// [flightId] The ID of the flight to find
/// Returns the Flight if found, null otherwise
Flight? findFlightById(List<Flight> flights, int flightId) {
  try {
    return flights.firstWhere((f) => f.id == flightId);
  } catch (e) {
    return null;
  }
}

/// Finds a booking by ID in the booking list
///
/// [bookings] The list of all bookings
/// [bookingId] The ID of the booking to find
/// Returns the Booking if found, null otherwise
Booking? findBookingById(List<Booking> bookings, int bookingId) {
  try {
    return bookings.firstWhere((b) => b.id == bookingId);
  } catch (e) {
    return null;
  }
}

/// Finds a passenger by ID in the passenger list
///
/// [passengers] The list of all passengers
/// [passengerId] The ID of the passenger to find
/// Returns the Passenger if found, null otherwise
Passenger? findPassengerById(List<Passenger> passengers, int passengerId) {
  try {
    return passengers.firstWhere((p) => p.id == passengerId);
  } catch (e) {
    return null;
  }
}

/// Validates user input as a valid flight ID
///
/// [input] The user input to parse
/// [flightsList] The list of available flights
/// Returns the parsed flight ID if valid, null otherwise
int? validateFlightId(String? input, List<Flight> flightsList) {
  int? chosenId = int.tryParse(input ?? '');
  if (chosenId != null && flightsList.any((f) => f.id == chosenId)) {
    return chosenId;
  }
  return null;
}

/// Parses a double from user input (for ticket prices)
///
/// [input] The user input to parse
/// Returns the parsed double if valid, null otherwise
double? parseAmount(String? input) {
  return double.tryParse(input ?? '');
}

/// Checks flight availability for booking
///
/// [flight] The flight to check
/// Returns true if flight has available seats and is not cancelled
bool isFlightAvailable(Flight flight) {
  return flight.availableSeats > 0 && flight.status != 'Cancelled';
}

/// Gets all delayed flights
///
/// [flights] The list of all flights
/// Returns a list of flights with 'Delayed' status
List<Flight> getDelayedFlights(List<Flight> flights) {
  return flights.where((f) => f.status == AppConstants.flightStatusDelayed).toList();
}

/// Gets booking history for a specific passenger
///
/// [bookings] The list of all bookings
/// [passengerId] The passenger ID to filter by
/// [passengers] The list of all passengers
/// Returns a list of bookings for the given passenger
List<Booking> getPassengerBookings(List<Booking> bookings, int passengerId, List<Passenger> passengers) {
  final passenger = findPassengerById(passengers, passengerId);
  if (passenger == null) return [];
  return bookings.where((b) => passenger.bookingIds.contains(b.id)).toList();
}

/// Calculates total revenue from confirmed bookings
///
/// [bookings] The list of all bookings
/// Returns the sum of all confirmed booking prices
double calculateTotalRevenue(List<Booking> bookings) {
  double total = 0.0;
  for (var booking in bookings) {
    if (booking.bookingStatus == AppConstants.bookingStatusConfirmed) {
      total += booking.totalPrice;
    }
  }
  return total;
}

/// Gets booking details including flight and passenger information
///
/// [bookingId] The booking ID to look up
/// [bookings] The list of all bookings
/// [flights] The list of all flights
/// [passengers] The list of all passengers
/// Returns a formatted string with complete booking details
String getBookingDetails(int bookingId, List<Booking> bookings, List<Flight> flights, List<Passenger> passengers) {
  final booking = findBookingById(bookings, bookingId);
  if (booking == null) return 'Booking not found';

  final flight = findFlightById(flights, booking.flightId);
  if (flight == null) return 'Flight not found for this booking';

  return 'Booking #${booking.id} | Flight ${flight.flightNumber} | Passenger: ${booking.passengerName} | Seat: ${booking.seatNumber} | Total: \$${booking.totalPrice} | Status: ${booking.bookingStatus}';
}
