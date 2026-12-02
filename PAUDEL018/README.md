# PAUDEL018 - DSD2026 Exercise Set 1

This is my work for Exercise Set 1 (basic INSERT operations).

## What is inside

- `All code/SET 1.sql` - all the exercises from 1.1 to 1.10 in one file.
- `Seperate code file/` - the same exercises, split into separate files.
- `Screenshot/` - screenshots of the output.

## How to run

I used MySQL 8.0 and MySQL Workbench. Open `All code/SET 1.sql` and run the whole script.

If the `DreamHome` database is already there from a previous run, drop it first:

```sql
DROP DATABASE DreamHome;
```

Then run the script again. The separate files also work, but they need to be run in order from 1.1 to 1.10.

## Notes

The exercise sheet did not give the table structure, so I used these columns for `Staff`: `StaffID`, `FirstName`, `LastName`, `Position`, `Salary`, `DOB`, and `DepartmentID`.

The sheet also did not give names for 1.2, 1.8, and 1.9, so I used Nepali names for those. I kept John Smith, Sarah Johnson, Peter Miller, and Jessica Thompson because they are named in the questions.

Exercise 1.10 uses a small `Bench` table to compare a single insert with a 20-row bulk insert.

The screenshots are from running the code in MySQL Workbench.
