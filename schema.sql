
--THIS--THIS IS THE FINAL PROJECT OF CS50 SQL
--THIS IS A BOOK LIBRARY MANAGEMENT SYSTEM TO STORE THE DATA OF THE BOOK LIBRARY
--THIS DATABASE CONTAINS THE THINGS THAT ARE REQUIRED IN A LIBRARY TO WORK EFFICIENTLY SUCH AS DATA OF BOOKS,MEMBERS,EMPLOYEES ETC.

--THIS TABLE IS TO STORE DATA ON BOOKS IN LIBRARY
CREATE TABLE "books"
(
    "book_id" INTEGER NOT NULL,
    "title" TEXT NOT NULL,
    "author" TEXT,
    "genre" TEXT,
    "ISBN" TEXT NOT NULL,
    "publication_date" DATE,
    PRIMARY KEY ("book_id"),
    PRIMARY KEY ("ISBN")
);

--THIS TABLE STORES THE DATA OF LIBRARY MEMBERS
CREATE TABLE "members"
(
    "member_id" INTEGER NOT NULL,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "age" INTEGER NOT NULL,
    "address" TEXT NOT NULL,
    "joining_date" DATE NOT NULL,
    PRIMARY KEY ("member_id")
);

--THIS TABLE STORES DATA OF THE EMPLOYEES OF THE LIBRARY
CREATE TABLE "employees"
(
    "employee_id" INTEGER NOT NULL,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "age" INTEGER NOT NULL CHECK("age">=18),
    "address" TEXT NOT NULL,
    "contact" TEXT NOT NULL,
    "joining_date" DATE NOT NULL,
    PRIMARY KEY ("employee_id")
);

--THIS TABLE STORES DATA ON THE BOOKS THAT WERE ISSUED AND RETURNED IN THE PAST WEEKS AND ARE YET TO BE RETURNED IN THE FUTURE
CREATE TABLE "records"
(
    "book_id" INTEGER,
    "member_id" INTEGER,
    "title" TEXT NOT NULL,
    "author" TEXT NOT NULL,
    "genre" TEXT NOT NULL,
    "ISBN" TEXT NOT NULL,
    "issued_date" DATE NOT NULL,
    "return_date" DATE NOT NULL,
    FOREIGN KEY "book_id" REFERENCES "books"("book_id"),
    FOREIGN KEY "member_id" REFERENCES "members"("member_id"),
    FOREIGN KEY "ISBN" REFERENCES "books"("ISBN")
);

--THIS TABLE STORES THE DATA ON THE BOOKS THAT WERE RETURNED LATE
CREATE TABLE "late_fine"
(
    "book_id" INTEGER,
    "member_id" INTEGER,
    "title" TEXT NOT NULL,
    "author" TEXT NOT NULL,
    "genre" TEXT NOT NULL,
    "ISBN" TEXT NOT NULL,
    "issued_date" DATE NOT NULL,
    "return_date" DATE NOT NULL,
    "delay" INTEGER NOT NULL,
    "late_fine" INTEGER NOT NULL,
    FOREIGN KEY "book_id" REFERENCES "books"("book_id"),
    FOREIGN KEY "member_id" REFERENCES "members"("member_id"),
    FOREIGN KEY "ISBN" REFERENCES "books"("ISBN")
);

--THIS TABLE STORES DATA OF THE BOOKS THAT ARE CURRENTLY AVAILABLE IN THE LIBRARY
CREATE TABLE "availability"
(
    "book_id" INTEGER,
    "title" TEXT NOT NULL,
    "author" TEXT NOT NULL,
    "genre" TEXT NOT NULL,
    "ISBN" TEXT NOT NULL,
    "available" TEXT NOT NULL CHECK("available" IN ("yes", "no"))
    FOREIGN KEY "book_id" REFERENCES "books"("book_id"),
    FOREIGN KEY "ISBN" REFERENCES "books"("ISBN")
);

--THESE ARE THE INDEXES FOR THE DATABASE
CREATE INDEX "book_id" ON "books"("book_id");
CREATE INDEX "title" ON "books"("title");
CREATE INDEX "member_id" ON "members"("member_id");
CREATE INDEX "ISBN" ON "books"("ISBN");

--THESE ARE THE DIFFERENT VIEWS OF THE DATABASE

CREATE VIEW "book_info" AS (
    SELECT * FROM "books"
);

CREATE VIEW "members_info" AS (
    SELECT * FROM "members"
);
