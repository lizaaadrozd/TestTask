# Airport Management System (Rails Domain Model)

## 📌 Overview

This project implements a **domain-driven data model** for an Airport Management System using Ruby on Rails.

No UI or controllers are included — focus is strictly on:
- data modeling
- associations
- validations
- business rules

---

## 🧠 Domain Assumptions

- An airport consists of multiple terminals
- Each terminal contains gates and check-in counters
- Airlines operate flights using aircraft
- Flights are reusable routes
- Flight instances represent scheduled occurrences of flights
- Passengers book flights via bookings (PNR)
- Tickets represent a passenger's seat on a specific flight instance
- Boarding passes are issued only after check-in
- Baggage is linked to a booking
- Airport resources (gates, counters) are assigned per flight instance in time slots

---

## 🧩 Model Relationships

### Airport Structure
- Airport → has_many Terminals
- Terminal → belongs_to Airport
- Terminal → has_many Gates
- Terminal → has_many CheckInCounters

### Airline & Aircraft
- Airline → has_many Aircraft
- Aircraft → belongs_to Airline
- Aircraft → has_many Seats

### Flights
- Flight → belongs_to Airline
- Flight → belongs_to origin_airport
- Flight → belongs_to destination_airport
- Flight → has_many FlightInstances

### Flight Instances
- FlightInstance → belongs_to Flight
- FlightInstance → has_one GateAssignment
- FlightInstance → has_one CheckInAssignment

### Booking System
- Passenger → has_many Bookings
- Booking → belongs_to Passenger
- Booking → has_many Tickets
- Booking → has_many Baggage

- Ticket → belongs_to Booking
- Ticket → belongs_to FlightInstance
- Ticket → belongs_to Seat (optional)
- Ticket → has_one BoardingPass

---

## 🔗 Key Business Rules

### ✈️ Flights
- Flight number must be unique per airline
- FlightInstance has scheduled and actual times
- Status is controlled via enum:
  - scheduled
  - boarding
  - departed
  - arrived
  - delayed
  - cancelled

---

### 🎫 Ticket Rules
- A seat can be assigned to only one Ticket per FlightInstance
- Seat assignment is optional until check-in
- Ticket belongs to a Booking and FlightInstance

---

### 🪪 Boarding Pass Rules
- BoardingPass can only be created if Ticket is checked in (seat assigned)
- One BoardingPass per Ticket

---

### 👤 Passenger Rules
- Document number must be globally unique
- Passenger has many bookings

---

### 🧳 Baggage Rules
- tag_number must be globally unique
- weight_kg must be > 0

---

### 🏗 Airport Resource Allocation

- GateAssignment and CheckInAssignment are time-based
- Each resource cannot overlap in time across FlightInstances
- Overlap validation is enforced at model level

---

## ⚙️ Validations Summary

- presence validations on required fields
- uniqueness validations:
  - PNR
  - document_number
  - seat per flight_instance
  - baggage tag_number
- inclusion validations:
  - flight status enum
- custom validations:
  - time range overlap prevention
  - seat assignment rules
  - boarding pass constraints

---

## 🧱 Database Constraints

Where possible, constraints are enforced via:
- unique indexes
- foreign keys
- composite indexes for scoped uniqueness

Example:
- (flight_instance_id, seat_id) UNIQUE
- pnr UNIQUE
- baggage.tag_number UNIQUE

---

## 🚀 Tech Stack

- Ruby on Rails 8
- ActiveRecord
- SQLite (development)

---

## 📌 Notes

This project focuses on **domain modeling quality**, not UI or API design.