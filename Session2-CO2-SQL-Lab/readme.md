# Session 02 – CO2: MySQL DML and SELECT Statements

## Student Information

| Field | Details |
|---|---|
| Name | Alex Siby |
| Register Number | 26PMC112 |
| Programme | MCA |
| Academic Year | 2026–2027 |
| Subject | Database Management Systems |
| Course Outcome | CO2 |
| DATE | 29/12/2026 |

## Project Title

College Training and Placement Management System

## Overview

This session focuses on the practical implementation of Data Manipulation Language (DML), transaction management, basic SELECT statements, comparison operators and logical operators using MySQL.

The practical exercises are based on a College Training and Placement Management System that maintains student information, training programmes, registrations and scholarship eligibility.

The existing database and tables created during CO1 are reused and extended to implement the requirements of CO2.

## Objectives

- Understand and implement DML commands.
- Insert, update and delete database records.
- Retrieve information using SELECT statements.
- Perform calculations using arithmetic operators.
- Filter records using comparison and logical operators.
- Implement subqueries for conditional data retrieval.
- Understand transaction management using COMMIT and ROLLBACK.
- Maintain database consistency and referential integrity.
- Document practical activities using Git and GitHub.

## Database Structure

**Database Name:** `college_db`

| Table | Description |
|---|---|
| department | Stores department information |
| student | Maintains student personal and academic details |
| course | Stores training programme details |
| registrations | Maintains student training registrations and scores |
| scholarship_students | Stores scholarship-eligible student details |

## Practical Activities

### Day 01 – Database Setup and INSERT

- Reuse the existing CO1 database.
- Insert student records.
- Insert training programme details.
- Create the registrations table.
- Insert student registration records.
- Create the scholarship_students table.
- Verify inserted records using SELECT.

**Concepts:** INSERT INTO, VALUES, PRIMARY KEY, FOREIGN KEY.

### Day 02 – UPDATE Operations

- Update student city and CGPA.
- Increase training programme fees.
- Modify registration status.
- Update student training scores.
- Verify updated records.

**Concepts:** UPDATE, SET, WHERE, arithmetic expressions.

### Day 03 – DELETE Operations

- Delete individual registration records.
- Delete cancelled registrations.
- Delete registrations belonging to a specific course.
- Understand foreign key restrictions.
- Verify deleted records.

**Concepts:** DELETE, WHERE, referential integrity.

### Day 04 – Subqueries, Transactions and SELECT

#### INSERT Using Subquery

- Identify students with CGPA greater than or equal to 8.0.
- Insert eligible students into the scholarship table.
- Update scholarship eligibility.
- Prevent duplicate scholarship records.

#### COMMIT

- Start a database transaction.
- Update training programme fees.
- Permanently save changes using COMMIT.
- Verify committed records.

#### ROLLBACK

- Perform temporary database modifications.
- Undo uncommitted changes using ROLLBACK.
- Verify restoration of original values.

#### Simple SELECT

- Retrieve all records from tables.
- Retrieve specific columns.
- Display information using column aliases.
- Retrieve related information using JOIN.

**Concepts:** INSERT INTO SELECT, subqueries, COMMIT,
ROLLBACK, SELECT, AS, JOIN.

### Day 05 – SQL Operators

| Operator / Concept | Description |
|---|---|
| Arithmetic | Perform mathematical calculations |
| DISTINCT | Eliminate duplicate records |
| Comparison | Compare values using relational operators |
| BETWEEN | Retrieve values within a specified range |
| IN | Match values against a specified list |
| ALL | Compare a value with all subquery results |
| LIKE | Search records using pattern matching |
| IS NULL | Identify missing values |
| IS NOT NULL | Identify available values |
| AND | Retrieve records satisfying all conditions |
| OR | Retrieve records satisfying any condition |
| NOT | Exclude records satisfying a condition |

## Consolidated Activity – Placement Officer's Report

The consolidated activity combines the SQL concepts learned
throughout CO2 to generate a placement eligibility report.

### Operations Performed

- Identify students belonging to MCA and MBA departments.
- Shortlist students based on academic performance.
- Compare CGPA using subqueries and ALL.
- Filter students based on city and name.
- Identify students who completed training successfully.
- Identify registrations with missing scores.
- Calculate discounted training programme fees.
- Insert eligible scholarship students.
- Update selected registration records.
- Delete cancelled registrations.
- Demonstrate COMMIT and ROLLBACK operations.

## Activity Summary

| Session | Topics Covered |
|---|---|
| Day 01 | Database Setup and INSERT |
| Day 02 | UPDATE Operations |
| Day 03 | DELETE Operations |
| Day 04 | Subqueries, COMMIT, ROLLBACK and SELECT |
| Day 05 | Arithmetic, Comparison and Logical Operators |
| Activity | Consolidated Placement Challenge |

## SQL Concepts Covered

- INSERT INTO
- UPDATE
- DELETE
- SELECT
- WHERE
- DISTINCT
- AS
- JOIN
- Subqueries
- Arithmetic Operators
- Comparison Operators
- BETWEEN
- IN
- ALL
- LIKE
- IS NULL
- IS NOT NULL
- AND
- OR
- NOT
- START TRANSACTION
- COMMIT
- ROLLBACK

## Tools and Technologies

| Tool | Purpose |
|---|---|
| MySQL | Relational database management |
| MySQL Workbench | SQL execution and database administration |
| Visual Studio Code | SQL script development |
| Git | Version control |
| GitHub | Repository management and documentation |

## Execution Instructions

1. Open MySQL Workbench or the MySQL command-line client.
2. Connect to the MySQL server.
3. Select the existing database:

   ```sql
   USE college_db;