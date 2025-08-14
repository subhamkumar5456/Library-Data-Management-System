# Design Document

By SUBHAM KUMAR

Video overview: https://youtu.be/Bi7lXzMfBdg

## Scope


The primary purpose of the library management system database is to organize and manage the operations of a library. It serves as a centralized system to store, retrieve, and manage information related to the library's core functions.
The database maintains a comprehensive catalog of all books in the library, including their titles, authors, genres, ISBNs, publication dates, and unique identifiers. This cataloging functionality allows for easy retrieval of book information and facilitates library operations like searching, borrowing, and returning books.

The scope of the library management system database includes various entities and relationships that are central to a typical library's operation.These are few of the Scopes that are within my database -
PEOPLE-
1. Members
2. Employees
3. Authors

PLACES -
1. Library

THINGS -
1. Books
2. Records
3. Late Fines
4. Availability

Relationships-
1. Book-to-Record Relationships
2. Member-to-Record Relationships
3. Book-to-Availability Relationships

Activity and Processes -
1. Book Issuance and Return
2. Late Return Management
3. Inventory Management


While my library management system database is comprehensive, there are some people, places, things, and activities that are outside its scope. These could represent future expansion areas or aspects not directly addressed by the current schema. Here's an outline of what's outside the current scope:

PEOPLE -
1. Library Visitors
2. External Stakeholders

Places -
1. External Locations
2. Event Spaces

Things -
1. Non- Book Materials
2. Library Equipment
3. Facilities and Maintainance

Activities and Processes
1. Library Events and Programs
2. Staff Scheduling and Roles
3. Fines and Fees Management
4. Library Operations

## Functional Requirements

The users should be able to do following things with the database and they are as Follows :-
1. Manage Books
2. Manage Library Members
3. Manage Library Employees
4. Issue and Return Books
5. Monitor Availability
6. Generate Reports
7. Browse the Catalog
8. Borrow and Return Books
9. Check Borrowing History
10. Update Personal Information
11. Manage Library Operations
12. Perform Advanced Analytics

Certain activities, operations, and data manipulations should be beyond the scope of what a user can do with your library management system database. This is especially true for ensuring data security, integrity, and proper access control.
These are some of the things that are beyond the scope of the users :-
1. Altering Database structure
2. Bypassing Scurity Measures
3. Unauthorised data manipulation
4. Sensitive Operations
5. Performing System-Level Tasks
6. Unaudited Activities
7. Manipulating Financial Data

## Representation

Entities are captured in SQLite tables with the following schema

### Entities

The database contains the following entities :-

### books
The `books` table includes :
* `book_id` is the unique id for the books that are in the library and can be used to identify any book with the number. It is specified as an `INTEGER` and the `NOT NULL` as well as `PRIMARY KEY` constraint has been applied.
* `title` is the title column for any book that has been submitted in the library or is available in the library. It is specified as a `TEXT` and the `NOT NULL` contraint has been applied.
* `author` is the column that stores the author of the book. It is specified as `TEXT`.
* `genre` is the column that stores the genre of the book. It is specified as `TEXT`.
* `ISBN` contains the unique ISBN number in the books to identify them it has been specified as `TEXT` and `NOT NULL` and `PRIMARY KEY` connstraint has been applied.
* `publication_date` is to identify the publication date of the books in the library and. It has been specified as `DATE`.

### members
* `member_id` is an unique identifier for library members. Specified as `INTEGER`, with `NOT NULL` and `PRIMARY KEY` constraints to ensure uniqueness.
* `first_name` is the  first name of the library member. Specified as `TEXT` with a `NOT NULL` constraint to ensure every member has a first name.
* `last_name` is the  last name of the library member. Specified as `TEXT` with a `NOT NULL` constraint, ensuring every member has a last name.
* age is the  age of the member. Specified as `INTEGER` with a `NOT NULL` constraint. This can be used to validate age-based membership criteria.
* address is the  address of the member. Specified as `TEXT` with a `NOT NULL` constraint, ensuring every member has an address on file.
* joining_date is the  date when the member joined the library. Specified as `DATE` with a `NOT NULL` constraint.

### empoyees
* `employee_id` is an  unique identifier for library employees. Specified as `INTEGER`, with `NOT NULL` and `PRIMARY KEY` constraints to ensure uniqueness.
* `first_name` is the  first name of the employee. Specified as `TEXT` with a `NOT NULL` constraint.
* `last_name` is the last name of the employee. Specified as `TEXT` with a `NOT NULL` constraint.
* `age` is the  age of the employee. Specified as `INTEGER` with a `NOT NULL` constraint and a `CHECK` condition to ensure the age is 18 or older.
* `address` is the  address of the employee. Specified as `TEXT` with a `NOT NULL` constraint.
* `contact` is the contact information for the employee. Specified as `TEXT` with a `NOT NULL` constraint.
* `joining_date` is the date when the employee joined the library. Specified as `DATE` with a `NOT NULL` constraint.

### records
* `book_id` is an  unique identifier for books, referencing `book_id` in the "books" table. Specified as `INTEGER` with a `FOREIGN KEY` constraint.
* `member_id` is an  unique identifier for library members, referencing `member_id` in the "members" table. Specified as `INTEGER` with a `FOREIGN KEY` constraint.
* `title` is the  title of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `author` is the  author of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `genre` is the  genre of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `ISBN` is an unique ISBN number of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `issued_date` is the date when the book was issued to a library member. Specified as `DATE` with a `NOT NULL` constraint.
* `return_date` is the date when the book was returned by a library member. Specified as `DATE` with a `NOT NULL` constraint.

### late fine
* `book_id` is the  unique identifier for books, referencing book_id in the "books" table. Specified as `INTEGER` with a `FOREIGN KEY` constraint.
* `member_id` is the unique identifier for library members, referencing `member_id` in the "members" table. Specified as `INTEGER` with a `FOREIGN KEY` constraint.
* `title` is the title of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `author` is the author of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `genre` is the  genre of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `ISBN` is the ISBN number of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `issued_date` is the date when the book was issued to a library member. Specified as `DATE` with a `NOT NULL` constraint.
* `return_date` is the date when the book was returned. Specified as `DATE` with a `NOT NULL` constraint.
* `delay` is the number of days the book was returned late. Specified as `INTEGER` with a `NOT NULL` constraint.
* `late_fine` is the fine imposed for returning the book late. Specified as `INTEGER` with a `NOT NULL` constraint.

### availability
* `book_id` is the unique identifier for books, referencing `book_id` in the "books" table. Specified as `INTEGER` with a `FOREIGN KEY` constraint.
* `title` is the title of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `author` is the author of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `genre` is the genre of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `ISBN` is the ISBN number of the book. Specified as `TEXT` with a `NOT NULL` constraint.
* `available` is the availability status of the book. Specified as `TEXT` with a `CHECK` constraint to ensure it is either "yes" or "no".

### Relationships
The below entity relationship diagram describes the relationships among the entities in the database.

![ER Diagram](diagram.png)

The database includes the following relationships:

## books and records
* Relationship - `BOOKS` has a one-to-many relationship with `RECORDS`.
* Foreign Key -  `RECORDS`.`book_id` references `BOOKS`.`book_id`.

## books and availability
* Relationship -  `BOOKS` has a one-to-one relationship with `AVAILABILITY`.
* Foreign Key -  `AVAILABILITY`.`book_id` references `BOOKS`.`book_id`.

## books and late fine
* Relationship -  `BOOKS` has a one-to-many relationship with `LATE_FINE`.
* Foreign Key - `LATE_FINE`.`book_id` references `BOOKS`.`book_id`.

## members and records
* Relationship -  `MEMBERS` has a one-to-many relationship with `RECORDS`.
* Foreign Key -  `RECORDS`.`member_id` references `MEMBERS`.`member_id`.

## members and late fine
* Relationship -  `MEMBERS` has a one-to-many relationship with `LATE_FINE`.
* Foreign Key -  `LATE_FINE`.`member_id` references `MEMBERS`.`member_id`.


## Optimizations

I have created 4 Indexes and 2 views. The name of the Indexes are as follows - book_id, title, member_id and ISBN.
Then there are 2 views that i have created, their names are as follows book_info, members_info.
I have created four indexes because an index is a data structure that improves the speed of the data retrieval operations. When we use
Indexes the data is retrieved without scanning the entire table. This helps us to achieve following things such as -
1. Good Performance
2. Faster Searching
3. Efficient Searching
The indexes that i have created that is book_id, title, member_id, ISBN were created because it will be more efficient to use them because
these are  some of the things that would be searched most commonly in the entire database because, books would be searched through their book ids, same goes for the members and for the books that are seached with their titles or ISBN number.
Then at the end of the schema I have created 2 views and their names are book_info, members_info.
I have created these views because view is a virtual table created from the data underlying tables or other views and they reduce the seze of the queries making them more simplified.
By creating these two views I have tried to achieve follow?ing things such as -
1. Simplified queries
2. Reusability
3. Logical Partitioning
4. Data Abstraction
5. Access control
The views that I have created that is book_info, members_info were created by me because the operations on the data of the books and members are going to be the highest. So to reduce complexity of the queries i have created these queries.

## Limitations

The "availability" table tracks book availability using a simple "yes" or "no" status, but there's no mechanism to ensure that this is updated accurately when books are issued or returned. This could lead to discrepancies in availability information. Ideally, the logic to update book availability should be integrated with operations that manage book issuance and return. This a big flaw in the design. To update the table we would have to manually update them.

If the system needs to track changes over time (such as a book's historical availability or a member's borrowing history), the current schema doesn't provide an audit trail or historical record. This limitation might require additional structures to support historical data tracking.
