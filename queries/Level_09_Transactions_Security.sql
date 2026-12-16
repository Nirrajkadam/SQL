-- Extracted SQL examples from markdown_notes/Level_09_Transactions_Security.md

-- Section 1
-- Start Transaction
BEGIN;

-- Operation 1: Deduct from Sender
UPDATE accounts SET balance = balance - 1000.00 WHERE user_id = 101;

-- Savepoint creation (A checkpoint to roll back to if needed)
SAVEPOINT deducted;

-- Operation 2: Add to Receiver
UPDATE accounts SET balance = balance + 1000.00 WHERE user_id = 102;

-- If check fails (e.g. invalid receiver), rollback to savepoint
-- ROLLBACK TO SAVEPOINT deducted;

-- Final Commit to save changes permanently
COMMIT;

-- Section 2
-- Create a new database role
CREATE USER read_only_analyst WITH PASSWORD 'SecurePass123';

-- Grant SELECT access on table to user
GRANT SELECT ON employees TO read_only_analyst;

-- Revoke DELETE access on table
REVOKE DELETE ON employees FROM read_only_analyst;
