# Day 13A – Extended DDL Assignment


## Student Information

| Detail | Information |
|---|---|
| **Name** | ALEX SIBY |
| **Register Number** | 26PMC112 |
| **Programme** | Master of Computer Applications (MCA) |
| **Academic Year** | 2026–2027 |
| **Date** | 11-12-2026 |


## Overview

This practical session focuses on advanced Data Definition Language (DDL) operations in MySQL. It covers creating and managing indexes, modifying existing table structures, truncating tables, dropping database objects, and understanding referential integrity.

The exercises are performed using the `college_db` and `library_db` databases.

## Objectives

- Understand how indexes improve data retrieval.
- Create, inspect, and drop different types of indexes.
- Modify existing table structures using `ALTER TABLE`.
- Add and manage CHECK and DEFAULT constraints.
- Understand the differences between `TRUNCATE`, `DELETE`, and `DROP`.
- Work with foreign key constraints and referential integrity.
- Perform integrated DDL operations on an existing database.
- Maintain SQL scripts with meaningful comments and documentation.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL Community Server | Relational database management |
| MySQL Workbench | SQL query execution and database management |
| Git | Version control |
| GitHub | Online code hosting and documentation |

## Topics Covered

### Part A – CREATE INDEX

| Question | Exercise | Concept |
|---|---|---|
| Q1 | Create an index on `student_name` | CREATE INDEX |
| Q2 | Create a unique index on `course_code` | UNIQUE INDEX |
| Q3 | Create a composite index on `department_id` and `status` | Composite Index |
| Q4 | Remove an existing index | DROP INDEX |
| Q5 | Compare PRIMARY KEY and UNIQUE index | Index concepts |

### Part B – ALTER TABLE

| Question | Exercise | Concept |
|---|---|---|
| Q6 | Add a phone column | ADD COLUMN |
| Q7 | Modify column size and position | MODIFY COLUMN, AFTER |
| Q8 | Rename phone to mobile_number | RENAME COLUMN |
| Q9 | Add a maximum age constraint | CHECK Constraint |
| Q10 | Set a default building value | SET DEFAULT |
| Q11 | Remove mobile_number | DROP COLUMN |
| Q12 | Rename the course table and restore its name | RENAME TABLE |

### Part C – TRUNCATE TABLE

| Question | Exercise | Concept |
|---|---|---|
| Q13 | Create a department copy and truncate it | CREATE TABLE AS SELECT, TRUNCATE |
| Q14 | Compare TRUNCATE and DELETE | DDL and DML differences |
| Q15 | Test truncation of a referenced table | Foreign Key Restriction |

### Part D – DROP TABLE

| Question | Exercise | Concept |
|---|---|---|
| Q16 | Create and remove a test table | CREATE TABLE, DROP TABLE |
| Q17 | Drop a table only if it exists | DROP TABLE IF EXISTS |
| Q18 | Understand dropping a referenced parent table | Referential Integrity |

### Part E – Integrated Challenge

| Question | Exercise | Concept |
|---|---|---|
| Q19 | Perform multiple DDL operations on the library database | Integrated DDL |
| Q20 | Reset the book table for a fresh test | TRUNCATE, AUTO_INCREMENT |
| Q21 | Compare ALTER TABLE with DROP and recreate | Database Design and Maintenance |

## Databases Used

### 1. College Database – `college_db`

The following tables are used:

- `student` – Stores student information.
- `department` – Stores department details.
- `course` – Stores course information.
- `department_copy` – Used for truncate practice.
- `temp_test` – Used for drop table practice.

### 2. Library Database – `library_db`

The following tables are used:

- `book` – Stores book information.
- `member` – Stores library member information.

## Important SQL Commands Practised

| Command | Purpose |
|---|---|
| `CREATE INDEX` | Creates an index on a table column |
| `CREATE UNIQUE INDEX` | Creates an index that prevents duplicate values |
| `SHOW INDEX` | Displays table indexes |
| `DROP INDEX` | Removes an index |
| `ALTER TABLE` | Modifies table structure |
| `ADD COLUMN` | Adds a new column |
| `MODIFY COLUMN` | Changes a column definition |
| `RENAME COLUMN` | Changes a column name |
| `DROP COLUMN` | Removes a column |
| `ADD CONSTRAINT` | Adds a table constraint |
| `TRUNCATE TABLE` | Removes all rows from a table |
| `DROP TABLE` | Permanently removes a table |
| `DROP TABLE IF EXISTS` | Removes a table only if it exists |
| `SHOW TABLES` | Lists tables in the selected database |
| `DESCRIBE` | Displays table structure |

## Key Concepts Learned

### Indexes

Indexes help MySQL locate records more efficiently. The practical covers normal indexes, unique indexes, and composite indexes.

### ALTER TABLE

The `ALTER TABLE` statement allows existing table structures to be modified without recreating the entire table.

### TRUNCATE vs DELETE vs DROP

- **TRUNCATE:** Removes all records while preserving the table structure.
- **DELETE:** Removes selected or all records while preserving the table structure.
- **DROP:** Removes the entire table, including its structure.

### Foreign Key Constraints

Foreign keys maintain relationships between tables and protect referential integrity. They prevent certain operations, such as truncating or dropping a referenced parent table, while dependent relationships exist.

### AUTO_INCREMENT

TRUNCATE resets the AUTO_INCREMENT counter, making it useful when preparing a table for a fresh test run.

## Learning Outcomes

After completing this practical, I gained hands-on experience in:

- Creating and managing database indexes.
- Modifying table columns and constraints.
- Understanding table renaming and structural changes.
- Removing records using TRUNCATE.
- Dropping tables safely.
- Identifying foreign key restrictions.
- Understanding database object dependencies.
- Performing multiple DDL operations across databases.

## Practical Verification

The following commands are useful for verifying the results:

```sql
-- Display tables
SHOW TABLES;

-- Display table structure
DESCRIBE student;

-- Display indexes
SHOW INDEX FROM student;

-- Display table creation statement
SHOW CREATE TABLE student;

-- Count records
SELECT COUNT(*) FROM student;

-- Check library tables
USE library_db;
SHOW TABLES;
DESCRIBE book;
DESCRIBE member;
```

## Important Notes

- Execute structural changes carefully because some operations are not easily reversible.
- Check existing indexes before creating new indexes.
- Verify column names before modifying or dropping columns.
- Do not truncate or drop tables containing important data.
- Record expected and actual errors in the practical lab record.
- Ensure that foreign key relationships are considered before modifying parent tables.
- Keep the SQL script updated with meaningful comments.

## Practical Status

- [ ] Part A – CREATE INDEX
- [ ] Part B – ALTER TABLE
- [ ] Part C – TRUNCATE TABLE
- [ ] Part D – DROP TABLE
- [ ] Part E – Integrated Challenge
- [ ] Written answers completed
- [ ] Outputs and error messages recorded
- [ ] SQL script pushed to GitHub

---

**Course:** Master of Computer Applications (MCA)  
**Academic Year:** 2026–2027  
**Practical:** Day 13A – Extended DDL Assignment  
**Database:** MySQL