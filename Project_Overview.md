# VIBE – Event Booking and Management System

## 1. Introduction

VIBE (Event Booking and Management System) is a database-driven application designed to simplify the process of managing events and booking tickets. The system focuses on three major categories of events: movies, concerts and comedy shows.

The system maintains information about administrators, customers, events, seats, bookings and payments. It provides a structured way to manage event details, maintain seat availability, record customer bookings and store payment transactions.

The project uses MySQL as its relational database management system. The database consists of seven interconnected tables with primary keys, foreign keys, unique constraints and check constraints to maintain data integrity and consistency.

## 2. Case Study

Traditional event booking processes may involve manual record maintenance, making it difficult to manage customer information, event schedules, seat availability and payment records efficiently.

VIBE addresses these challenges through a centralized relational database.

The system involves two primary user categories: administrators and customers.

Administrators maintain event information, including event names, categories, descriptions, venues, dates, timings and ticket prices. Customers can register and make bookings for available events.

Each event has multiple seats, and bookings are associated with customers and events. The booking_seats table maintains the relationship between bookings and selected seats, while the payments table stores transaction details and payment statuses.

The database supports different booking statuses, including PENDING, CONFIRMED and CANCELLED, and payment statuses such as SUCCESS, FAILED and REFUNDED.

## 3. Problem Statement

Managing event information, customer registrations, seat availability, ticket bookings and payment transactions independently can lead to data redundancy, inconsistencies and difficulties in retrieving information.

A centralized database system is therefore required to organize and manage these operations efficiently.

The objective of this project is to design and implement a relational database for VIBE that maintains relationships between different entities, enforces data integrity through constraints and supports efficient storage, retrieval and management of event booking information.

## 4. Objectives

The main objectives of the VIBE project are:

1. To design and implement a relational database for an event booking and management system.
2. To maintain administrator and customer information securely.
3. To store and manage movie, concert and comedy event details.
4. To maintain seat information and event-wise seat availability.
5. To manage customer bookings and booking references.
6. To maintain payment transaction details and payment statuses.
7. To establish relationships between entities using primary and foreign keys.
8. To enforce data integrity using appropriate constraints.
9. To support efficient data retrieval and reporting through SQL queries.
10. To demonstrate database concepts such as normalization, joins, stored procedures, triggers and transactions.

## 5. Scope

The scope of the VIBE project includes the following functionalities:

- Administrator management and account maintenance.
- Customer registration and information management.
- Event creation and management for movies, concerts and comedy shows.
- Event-wise seat management and availability tracking.
- Customer ticket booking and booking status management.
- Association of selected seats with individual bookings.
- Payment transaction recording and payment status management.
- Retrieval and reporting of event, customer, booking and payment information.

The project focuses on the database design and implementation aspects of an event booking system using MySQL. It demonstrates relational database concepts, SQL operations and database programming techniques as part of the DBMS project evaluation.