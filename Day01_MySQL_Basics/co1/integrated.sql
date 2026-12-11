-- Select the library database.
USE library_db;

-- Display all available tables.
SHOW TABLES;

-- Display the structure of the book table.
DESCRIBE book;

-- Display the structure of the member table.
DESCRIBE member;

-- Create an index on the book title.
CREATE INDEX idx_book_title
ON book(title);

-- Add a publisher column to the book table.
ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

-- Rename publisher to publisher_name.
ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

-- Display the final book table structure.
DESCRIBE book;

-- Verify the index.
SHOW INDEX FROM book;


-- Select the library database.
USE library_db;

-- Remove all records from the book table.
-- TRUNCATE also resets the AUTO_INCREMENT counter.
TRUNCATE TABLE book;

-- Confirm that the table contains zero records.
SELECT COUNT(*) AS total_books
FROM book;

-- Check the next AUTO_INCREMENT value.
SHOW TABLE STATUS LIKE 'book';