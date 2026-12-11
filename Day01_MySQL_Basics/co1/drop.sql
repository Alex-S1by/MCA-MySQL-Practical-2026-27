-- Create a temporary test table.
-- Note: This is a regular table, not a session-only TEMPORARY TABLE.
CREATE TABLE temp_test
(
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

-- Insert one sample record.
INSERT INTO temp_test
(id, note)
VALUES
(1, 'Testing DROP TABLE');

-- Display the record.
SELECT *
FROM temp_test;

-- Permanently remove the table.
DROP TABLE temp_test;

-- Verify the table is no longer present.
SHOW TABLES;