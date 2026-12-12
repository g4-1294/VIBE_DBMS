# VIBE - Event Booking and Management System

## Member 4 Contribution

- Name: Anshika Attri
- Module: Triggers, Cursors, Transactions and Testing
- Database: vibe_dbms
- DBMS: MySQL 8.0.46
- Storage Engine: InnoDB

## Implemented Features

- Ticket price validation using triggers.
- Active event validation before booking.
- Duplicate seat booking prevention.
- Event and seat relationship validation.
- Automatic seat release after allocation deletion.
- Event-wise reports using cursors.
- Booking-wise reports using cursors.
- NOT FOUND and SQLEXCEPTION handlers.
- Transaction-based ticket booking.
- Transaction-based booking cancellation.
- COMMIT, ROLLBACK and SAVEPOINT.
- ACID property demonstrations.
- Concurrent booking testing.
- Database consistency testing.

## SQL Files

| File | Description |
|---|---|
| 01_consistency_check.sql | Initial and final integrity checks |
| 02_triggers.sql | Custom trigger implementation |
| 02_trigger_testing.sql | Trigger test cases |
| 03_cursors.sql | Cursor-based reporting procedures |
| 04_transactions.sql | Booking and cancellation procedures |
| 04_transaction_testing.sql | Transaction test cases |
| 05_acid_demonstration.sql | ACID and savepoint demonstrations |
| 06_isolation_testing.sql | Two-session isolation test |

## Execution Order

1. Import the original vibe_dbms.sql into a fresh test database environment.
2. Execute 01_consistency_check.sql.
3. Execute 02_triggers.sql.
4. Execute 03_cursors.sql.
5. Execute 04_transactions.sql.
6. Execute 02_trigger_testing.sql.
7. Execute 04_transaction_testing.sql.
8. Execute 05_acid_demonstration.sql.
9. Perform 06_isolation_testing.sql manually using two connections.
10. Repeat 01_consistency_check.sql.

Do not re-import the original database into an existing working database.

Run transaction tests only in a test environment.
Use fresh booking and payment references for repeated tests.
Do not execute the isolation file as a single script.

## Testing Results

- Trigger tests: 8/8 passed.
- Cursor tests: 4/4 passed.
- Transaction tests: 8/8 passed.
- Total functional tests: 20/20 passed.
- Savepoint demonstration: Passed.
- Concurrent booking outcome: Verified.
- Final integration testing: No new consistency findings.

## Existing Database Issues

The original database contained:

- Five incorrect seat availability statuses.
- One event-seat mismatch.
- One booking amount mismatch.

These findings remained unchanged after implementation.
Original sample data was not modified.

## Limitations

- Payments and refunds are simulated.
- Booking procedure supports one seat per call.
- Cancellation removes seat allocation records.
- Direct table updates may bypass procedure-level validation.
- Crash recovery was not tested.
- Concurrent lock wait duration was not independently recorded.
- Existing sample-data inconsistencies require group review.

## Conclusion

The implemented module demonstrates database-level validation,
cursor-based reporting, transaction management, error handling,
and ACID properties for the VIBE event booking system.

