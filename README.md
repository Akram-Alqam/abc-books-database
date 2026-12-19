# ABC Books Database

Database course project: design and implementation of a database for ABC Books, a book publisher with several branches.

## Contents
- `abc_books.sql`: Oracle SQL script that creates the 7 tables and inserts sample data.

## Tables
| Table | Description |
|---|---|
| Book | Books identified by ISBN |
| Subjects | Subjects of each book (multivalued attribute) |
| Branch | Publisher branches, each with one director |
| Employee | Employees, each assigned to one branch |
| EmployeeCellPhone | Cell phones of each employee (multivalued attribute) |
| ProductionPeriod | The four daily production periods |
| Publication | Number of books a branch produces per book, period and day |

## How to run
1. Connect to an Oracle 21c database (for example with SQL Developer).
2. Open `abc_books.sql` and run it as a script (F5).

## Notes
- Oracle has no `TIME` type, so `startHour` and `endHour` are stored as `VARCHAR2(5)` in `HH:MM` format.
- The foreign key from `Branch.directorId` to `Employee` is added with `ALTER TABLE` and is deferred, because `Branch` and `Employee` reference each other.
