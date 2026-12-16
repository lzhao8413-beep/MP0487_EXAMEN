import 'package:airlines/src/internal.dart';
import 'package:airlines/src/constants.dart';
import 'package:test/test.dart';

void main() {
  group('Airline Domain Models', () {
    test('Flight should be created with correct properties', () {
      final flight = Flight(
        id: AppConstants.flight1Id,
        flightNumber: AppConstants.flight1Number,
        departure: AppConstants.flight1From,
        destination: AppConstants.flight1To,
        departureTime: DateTime(2024, 10, 26, 14, 30),
        arrivalTime: DateTime(2024, 10, 26, 16, 0),
        availableSeats: AppConstants.flight1Seats,
        ticketPrice: AppConstants.flight1Price,
        status: AppConstants.flightStatusOnTime,
        airline: AppConstants.flight1Airline,
      );
      expect(flight.id, AppConstants.flight1Id);
      expect(flight.flightNumber, AppConstants.flight1Number);
      expect(flight.availableSeats, AppConstants.flight1Seats);
      expect(flight.status, AppConstants.flightStatusOnTime);
    });

    test('Booking should be created with correct properties', () {
      final booking = Booking(
        id: 5001,
        flightId: 1,
        passengerName: 'John Smith',
        passengerEmail: 'john@example.com',
        seatNumber: '12A',
        totalPrice: 89.99,
        bookingStatus: AppConstants.bookingStatusConfirmed,
        bookingDate: DateTime(2024, 10, 20),
      );
      expect(booking.id, 5001);
      expect(booking.flightId, 1);
      expect(booking.passengerName, 'John Smith');
      expect(booking.bookingStatus, AppConstants.bookingStatusConfirmed);
    });

    test('Passenger should be created with correct properties', () {
      final passenger = Passenger(
        id: 201,
        name: 'John Smith',
        email: 'john@example.com',
        passportNumber: 'JK123456',
        dateOfBirth: '1990-05-15',
        nationality: 'USA',
        bookingIds: [5001],
      );
      expect(passenger.id, 201);
      expect(passenger.name, 'John Smith');
      expect(passenger.email, 'john@example.com');
      expect(passenger.bookingIds.length, 1);
    });
  });

  group('Flight Management Functions', () {
    test('findFlightById should locate flights correctly', () {
      final flights = [
        Flight(
          id: 1,
          flightNumber: 'SPA101',
          departure: 'Madrid (MAD)',
          destination: 'Barcelona (BCN)',
          departureTime: DateTime(2024, 10, 26, 14, 30),
          arrivalTime: DateTime(2024, 10, 26, 16, 0),
          availableSeats: 150,
          ticketPrice: 89.99,
          status: AppConstants.flightStatusOnTime,
          airline: 'Spanair',
        ),
        Flight(
          id: 2,
          flightNumber: 'IBE205',
          departure: 'Barcelona (BCN)',
          destination: 'Valencia (VLC)',
          departureTime: DateTime(2024, 10, 26, 16, 30),
          arrivalTime: DateTime(2024, 10, 26, 17, 45),
          availableSeats: 120,
          ticketPrice: 59.99,
          status: AppConstants.flightStatusDelayed,
          airline: 'Iberia',
        ),
      ];
      expect(findFlightById(flights, 1)?.flightNumber, 'SPA101');
      expect(findFlightById(flights, 2)?.flightNumber, 'IBE205');
      expect(findFlightById(flights, 999), isNull);
    });

    test('validateFlightId should accept valid IDs and reject invalid ones', () {
      final flights = [
        Flight(
          id: 1,
          flightNumber: 'SPA101',
          departure: 'Madrid (MAD)',
          destination: 'Barcelona (BCN)',
          departureTime: DateTime(2024, 10, 26, 14, 30),
          arrivalTime: DateTime(2024, 10, 26, 16, 0),
          availableSeats: 150,
          ticketPrice: 89.99,
          status: AppConstants.flightStatusOnTime,
          airline: 'Spanair',
        ),
        Flight(
          id: 2,
          flightNumber: 'IBE205',
          departure: 'Barcelona (BCN)',
          destination: 'Valencia (VLC)',
          departureTime: DateTime(2024, 10, 26, 16, 30),
          arrivalTime: DateTime(2024, 10, 26, 17, 45),
          availableSeats: 120,
          ticketPrice: 59.99,
          status: AppConstants.flightStatusDelayed,
          airline: 'Iberia',
        ),
      ];
      expect(validateFlightId('1', flights), 1);
      expect(validateFlightId('2', flights), 2);
      expect(validateFlightId('3', flights), isNull);
      expect(validateFlightId('abc', flights), isNull);
      expect(validateFlightId(null, flights), isNull);
    });

    test('isFlightAvailable should verify availability correctly', () {
      final availableFlight = Flight(
        id: 1,
        flightNumber: 'SPA101',
        departure: 'Madrid (MAD)',
        destination: 'Barcelona (BCN)',
        departureTime: DateTime(2024, 10, 26, 14, 30),
        arrivalTime: DateTime(2024, 10, 26, 16, 0),
        availableSeats: 150,
        ticketPrice: 89.99,
        status: AppConstants.flightStatusOnTime,
        airline: 'Spanair',
      );
      
      final fullyBookedFlight = Flight(
        id: 2,
        flightNumber: 'IBE205',
        departure: 'Barcelona (BCN)',
        destination: 'Valencia (VLC)',
        departureTime: DateTime(2024, 10, 26, 16, 30),
        arrivalTime: DateTime(2024, 10, 26, 17, 45),
        availableSeats: 0,
        ticketPrice: 59.99,
        status: AppConstants.flightStatusOnTime,
        airline: 'Iberia',
      );

      final cancelledFlight = Flight(
        id: 3,
        flightNumber: 'VUE301',
        departure: 'Madrid (MAD)',
        destination: 'Valencia (VLC)',
        departureTime: DateTime(2024, 10, 26, 18, 30),
        arrivalTime: DateTime(2024, 10, 26, 20, 15),
        availableSeats: 50,
        ticketPrice: 69.99,
        status: AppConstants.flightStatusCancelled,
        airline: 'Vueling',
      );

      expect(isFlightAvailable(availableFlight), true);
      expect(isFlightAvailable(fullyBookedFlight), false);
      expect(isFlightAvailable(cancelledFlight), false);
    });
  });

  group('Booking Management Functions', () {
    test('findBookingById should locate bookings correctly', () {
      final bookings = [
        Booking(
          id: 5001,
          flightId: 1,
          passengerName: 'John Smith',
          passengerEmail: 'john@example.com',
          seatNumber: '12A',
          totalPrice: 89.99,
          bookingStatus: AppConstants.bookingStatusConfirmed,
          bookingDate: DateTime(2024, 10, 20),
        ),
        Booking(
          id: 5002,
          flightId: 2,
          passengerName: 'Maria Garcia',
          passengerEmail: 'maria@example.com',
          seatNumber: '8C',
          totalPrice: 59.99,
          bookingStatus: AppConstants.bookingStatusConfirmed,
          bookingDate: DateTime(2024, 10, 18),
        ),
      ];
      expect(findBookingById(bookings, 5001)?.passengerName, 'John Smith');
      expect(findBookingById(bookings, 5002)?.passengerName, 'Maria Garcia');
      expect(findBookingById(bookings, 9999), isNull);
    });

    test('getPassengerBookings should filter bookings by passenger', () {
      final passengers = [
        Passenger(
          id: 201,
          name: 'John Smith',
          email: 'john@example.com',
          passportNumber: 'JK123456',
          dateOfBirth: '1990-05-15',
          nationality: 'USA',
          bookingIds: [5001, 5003],
        ),
      ];

      final bookings = [
        Booking(
          id: 5001,
          flightId: 1,
          passengerName: 'John Smith',
          passengerEmail: 'john@example.com',
          seatNumber: '12A',
          totalPrice: 89.99,
          bookingStatus: AppConstants.bookingStatusConfirmed,
          bookingDate: DateTime(2024, 10, 20),
        ),
        Booking(
          id: 5002,
          flightId: 2,
          passengerName: 'Maria Garcia',
          passengerEmail: 'maria@example.com',
          seatNumber: '8C',
          totalPrice: 59.99,
          bookingStatus: AppConstants.bookingStatusConfirmed,
          bookingDate: DateTime(2024, 10, 18),
        ),
        Booking(
          id: 5003,
          flightId: 3,
          passengerName: 'John Smith',
          passengerEmail: 'john@example.com',
          seatNumber: '5B',
          totalPrice: 69.99,
          bookingStatus: AppConstants.bookingStatusConfirmed,
          bookingDate: DateTime(2024, 10, 15),
        ),
      ];

      final johnBookings = getPassengerBookings(bookings, 201, passengers);
      expect(johnBookings.length, 2);
      expect(johnBookings[0].id, 5001);
      expect(johnBookings[1].id, 5003);
    });

    test('calculateTotalRevenue should sum confirmed bookings', () {
      final bookings = [
        Booking(
          id: 5001,
          flightId: 1,
          passengerName: 'John Smith',
          passengerEmail: 'john@example.com',
          seatNumber: '12A',
          totalPrice: 89.99,
          bookingStatus: AppConstants.bookingStatusConfirmed,
          bookingDate: DateTime(2024, 10, 20),
        ),
        Booking(
          id: 5002,
          flightId: 2,
          passengerName: 'Maria Garcia',
          passengerEmail: 'maria@example.com',
          seatNumber: '8C',
          totalPrice: 59.99,
          bookingStatus: AppConstants.bookingStatusConfirmed,
          bookingDate: DateTime(2024, 10, 18),
        ),
        Booking(
          id: 5003,
          flightId: 3,
          passengerName: 'Carlos Lopez',
          passengerEmail: 'carlos@example.com',
          seatNumber: '5B',
          totalPrice: 69.99,
          bookingStatus: AppConstants.bookingStatusCancelled,
          bookingDate: DateTime(2024, 10, 15),
        ),
      ];

      final revenue = calculateTotalRevenue(bookings);
      expect(revenue, closeTo(149.98, 0.01)); // Only confirmed bookings
    });
  });

  group('Passenger Management Functions', () {
    test('findPassengerById should locate passengers correctly', () {
      final passengers = [
        Passenger(
          id: 201,
          name: 'John Smith',
          email: 'john@example.com',
          passportNumber: 'JK123456',
          dateOfBirth: '1990-05-15',
          nationality: 'USA',
          bookingIds: [5001],
        ),
        Passenger(
          id: 202,
          name: 'Maria Garcia',
          email: 'maria@example.com',
          passportNumber: 'MG789012',
          dateOfBirth: '1988-03-22',
          nationality: 'Spain',
          bookingIds: [5002],
        ),
      ];
      expect(findPassengerById(passengers, 201)?.name, 'John Smith');
      expect(findPassengerById(passengers, 202)?.name, 'Maria Garcia');
      expect(findPassengerById(passengers, 999), isNull);
    });
  });

  group('Flight Status Functions', () {
    test('getDelayedFlights should return only delayed flights', () {
      final flights = [
        Flight(
          id: 1,
          flightNumber: 'SPA101',
          departure: 'Madrid (MAD)',
          destination: 'Barcelona (BCN)',
          departureTime: DateTime(2024, 10, 26, 14, 30),
          arrivalTime: DateTime(2024, 10, 26, 16, 0),
          availableSeats: 150,
          ticketPrice: 89.99,
          status: AppConstants.flightStatusOnTime,
          airline: 'Spanair',
        ),
        Flight(
          id: 2,
          flightNumber: 'IBE205',
          departure: 'Barcelona (BCN)',
          destination: 'Valencia (VLC)',
          departureTime: DateTime(2024, 10, 26, 16, 30),
          arrivalTime: DateTime(2024, 10, 26, 17, 45),
          availableSeats: 120,
          ticketPrice: 59.99,
          status: AppConstants.flightStatusDelayed,
          airline: 'Iberia',
        ),
        Flight(
          id: 3,
          flightNumber: 'VUE301',
          departure: 'Madrid (MAD)',
          destination: 'Valencia (VLC)',
          departureTime: DateTime(2024, 10, 26, 18, 30),
          arrivalTime: DateTime(2024, 10, 26, 20, 15),
          availableSeats: 180,
          ticketPrice: 69.99,
          status: AppConstants.flightStatusDelayed,
          airline: 'Vueling',
        ),
      ];

      final delayedFlights = getDelayedFlights(flights);
      expect(delayedFlights.length, 2);
      expect(delayedFlights[0].flightNumber, 'IBE205');
      expect(delayedFlights[1].flightNumber, 'VUE301');
    });
  });
}
