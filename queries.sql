--THESE ARE THE QUERIES FOR THE BOOKS TABLE
SELECT * FROM "books";

SELECT * FROM "books"
WHERE "book_id" = 5 ;

INSERT INTO "books"("book_id", "title", "author", "genre", "ISBN", "publication_date")
VALUES
(1,'Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 'Fantasy', '9780590353427', '1997-06-26'),
(2,'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Fantasy', '9780439064866', '1998-07-02'),
(3,'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Fantasy', '9780439136365', '1999-09-08'),
(4,'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 'Fantasy', '9780439139601', '2000-07-08'),
(5,'Harry Potter and the Order of the Phoenix', 'J.K. Rowling', 'Fantasy', '9780439358071', '2003-06-21'),
(6,'Harry Potter and the Half-Blood Prince', 'J.K. Rowling', 'Fantasy', '9780439785969', '2005-07-16'),
(7,'Harry Potter and the Deathly Hallows', 'J.K. Rowling', 'Fantasy', '9780545010221', '2007-07-21');

--THESE ARE THE QUERIES OF MEMBERS TABLE
INSERT INTO "members" ("member_id", "first_name", "last_name", "age", "address", "joining_date")
VALUES
(1,'John', 'Doe', 25, '123 Main St, City, Country', '2021-01-15'),
(2,'Alice', 'Smith', 30, '456 Elm St, Town, Country', '2022-02-20'),
(3,'Bob', 'Johnson', 28, '789 Oak St, Village, Country', '2023-03-10'),
(4,'Emily', 'Davis', 35, '321 Pine St, Hamlet, Country', '2022-04-05'),
(5,'Michael', 'Brown', 22, '987 Maple St, Borough, Country', '2020-05-12');

SELECT * FROM "members"
WHERE "member_id" = 4;

SELECT * FROM "members";

--THESE ARE THE QUERIES FOR THE EMPLOYEES TABLE
INSERT INTO "employees" ("employee_id", "first_name", "last_name", "age", "address", "contact", "joining_date")
VALUES
(1,'Emma', 'Johnson', 28, '456 Oak St, City, Country', '111-222-3333', '2023-06-10'),
(2,'William', 'Garcia', 33, '789 Pine St, Town, Country', '444-333-2222', '2023-07-15'),
(3,'Olivia', 'Martinez', 26, '123 Elm St, Village, Country', '999-888-7777', '2023-08-20'),
(4,'James', 'Lee', 29, '321 Maple St, Hamlet, Country', '666-555-4444', '2023-09-25'),
(5,'Sophia', 'Lopez', 31, '987 Birch St, Borough, Country', '222-999-8888', '2023-10-30');

SELECT * FROM "employees"
WHERE "first_name" LIKE 'E%';

SELECT * FROM "employees";

SELECT "first_name", "last_name", "contact" FROM "employees"
WHERE "employee_id" = 2;

--THESE ARE THE QUERIES FOR RECORDS TABLE
INSERT INTO "records" ("book_id", "member_id", "title", "author", "genre", "ISBN", "issued_date", "return_date")
VALUES
(1, 1, 'Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 'Fantasy', '9780590353427', '2023-01-01', '2023-01-15'),
(2, 2, 'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Fantasy', '9780439064866', '2023-02-01', '2023-02-15'),
(3, 3, 'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Fantasy', '9780439136365', '2023-03-01', '2023-03-15'),
(4, 4, 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 'Fantasy', '9780439139601', '2023-04-01', '2023-04-15'),
(5, 5, 'Harry Potter and the Order of the Phoenix', 'J.K. Rowling', 'Fantasy', '9780439358071', '2023-05-01', '2023-05-15');

SELECT * FROM "records";

SELECT * FROM "records"
WHERE "book_id" = 2 ;

--THESE ARE THE QUERIES FOR LATE FINE TABLE
INSERT INTO "late_fine" ("book_id", "member_id", "title", "author", "genre", "ISBN", "issued_date", "return_date", "delay", "late_fine")
VALUES
(1, 1, 'Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 'Fantasy', '9780590353427', '2023-01-01', '2023-01-17', 2, 20),
(2, 2, 'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Fantasy', '9780439064866', '2023-02-01', '2023-02-18', 3, 30),
(3, 3, 'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Fantasy', '9780439136365', '2023-03-01', '2023-03-20', 5, 50),
(4, 4, 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 'Fantasy', '9780439139601', '2023-04-01', '2023-04-19', 4, 40),
(5, 5, 'Harry Potter and the Order of the Phoenix', 'J.K. Rowling', 'Fantasy', '9780439358071', '2023-05-01', '2023-05-25', 10, 100);

SELECT * FROM "late_fine";

SELECT * FROM "late_fine"
WHERE "delay" > 1;

--THESE ARE THE QUERIES FOR AVAILABILITY TABLE
INSERT INTO availability (book_id, title, author, genre, ISBN, available)
VALUES
(1, 'Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 'Fantasy', '9780590353427', 'yes'),
(2, 'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Fantasy', '9780439064866', 'no'),
(3, 'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Fantasy', '9780439136365', 'yes'),
(4, 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 'Fantasy', '9780439139601', 'yes'),
(5, 'Harry Potter and the Order of the Phoenix', 'J.K. Rowling', 'Fantasy', '9780439358071', 'no');

SELECT * FROM "availability"
WHERE "available" = 'yes';

--THESE ARE THE UPDATE STATEMENTS
UPDATE "members"
SET "age" = 20
WHERE "member_id" = 5;

UPDATE "employees"
SET "age" = 30
WHERE "employee_id" = 1;

--THESE ARE DELETE STATEMENTS
DELETE FROM "members"
WHERE "member_id" = 1;
--THESE ARE JOIN STATEMENTS
SELECT "first_name", "last_name", "issued_date", "return_date" FROM "late_fine"
JOIN "late_fine" ON "late_fine"."member_id" = "members"."member_id"
JOIN "members" ON "members_fine"."member_id" = "late_fine"."member_id";
