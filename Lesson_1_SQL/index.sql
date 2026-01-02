-- Getting Started with PostgreSQL 
-- -----------------------------------------------------------------------------------------
-- CLI commands
-- -----------------------------------------------------------------------------------------

-- \c database_name; | connect to database 
-- \! cls ; | to clear CLI
-- \dt ; | to see tables
-- \r ; | reset buffer

--  -----------------------------------------------------------------------------------------
-- DATATYPES
-- ------------------------------------------------------------------------------------------

-- Numeric
   -- serial
   -- bigserial
   -- integer
   -- smallinteger
   -- biginteger
   -- decimal
   -- float
-- Text 
   -- char
   -- varchat
   -- text
-- Boolean
   -- boolean true/false

-- -------------------------------------------------------------------------------------------
-- QUERYES
-- -------------------------------------------------------------------------------------------
-- CREATE DATABASE | this query is to create new database 
-- CREATE TABLE  this query is to create new table 
-- NOT NULL | it means required 
-- PRIMARY KEY
-- SELET | to get data
-- FROM | from where which column or table
-- DROP TABLE | to delete table
-- ALTER TABLE | this query to change Tables key 
-- DROP | same with delete
-- ADD | its add 
-- RENAME COLUMN | rename column name  
-- TO | to
-- INSERT INTO | to add value to columns 
-- VALUES | set values 
-- UPDATE | to update
-- SET | to set a new value to column
-- WHERE | It same with if id === 2 like contition;
-- DELETE | delete data from column
-- TRUNCATE TABLE | TO CLEAR ALL DATA;

CREATE DATABASE learning; 

CREATE TABLE books(
   id SERIAL  NOT NULL PRIMARY KEY,
   book_name VARCHAR(64) NOT NULL,
   book_pages  SMALLINT NOT NULL,
   aurthor VARCHAR(64)
);

SELECT * FROM books;

DROP TABLE books;

ALTER TABLE books DROP COLUMN aurthor;

ALTER TABLE books ADD COLUMN aurthor VARCHAR(64) NOT NULL;

ALTER TABLE books RENAME COLUMN aurthor  TO writer;

-- THATS WAS TABLE MANAGEMENT !

INSERT INTO books(book_name, book_pages, writer ) VALUES('atomic habit', 300, 'eshmat');

INSERT INTO books(book_name, book_pages, writer ) 
VALUES('atomic habit', 300, 'eshmat'),
('atomic habit 2', 300, 'eshmat'),                                  
('atomic habit 3', 300, 'eshmat'),
('atomic habit 4', 300, 'eshmat');
-- this is way to create more data;


UPDATE books SET writer = 'toshmat' WHERE id = 2;
DELETE FROM books WHERE id = 2;
TRUNCATE TABLE books RESTART IDENTITY;
-- -------------------------------------------------------------------------------------------