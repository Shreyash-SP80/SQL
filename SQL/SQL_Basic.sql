
-- # Create the table to store student data
CREATE TABLE student
(
   id      INT PRIMARY KEY,
   name    VARCHAR(30) NOT NULL,
   gender  VARCHAR(20),
   age     INT,
   marks   INT 
);

SELECT * FROM student;    -- It shows empty table

-- # Insert the data into table
-- The SQL INSERT INTO Statement
-- The INSERT INTO statement is used to insert new records in a table.

-- 1. Specify both the column names and the values to be inserted:

-- INSERT INTO table_name (column1, column2, column3, ...)
-- VALUES (value1, value2, value3, ...);

-- 2. If you are adding values for all the columns of the table, 
   -- you do not need to specify the column names in the SQL query. However, make sure the order of the values is in the same order as the columns in the table. 
   -- Here, the INSERT INTO syntax would be as follows:

-- INSERT INTO table_name
-- VALUES (value1, value2, value3, ...);

INSERT INTO student (id, name, gender, age, marks)
VALUES
(1, 'AAA', 'Male', 18, 60),
(2, 'BBB', 'Female', 19, 70),
(3, 'CCC', 'Female', 18, 80),
(4, 'DDD', 'Male', 19, 85),
(5, 'EEE', 'Female', 19, 50),
(6, 'BAC', 'Male', 19, 35),
(7, 'GGG', 'Female', 19, 30);



-- # The SQL SELECT Statement
-- The SELECT statement is used to select data from a database.

-- Syntax :
-- SELECT column1, column2, ...
-- FROM table_name;

-- Ex:
SELECT id,name FROM student;


-- # Select ALL columns
SELECT * FROM student;


-- # The SQL SELECT DISTINCT Statement
-- The SELECT DISTINCT statement is used to return only distinct (different) values.

-- Syntax
-- SELECT DISTINCT column1, column2, ...
-- FROM table_name;

-- Ex:
SELECT DISTINCT age FROM student;


-- # SELECT Example Without DISTINCT
SELECT age FROM student;


-- # Count Distinct
-- By using the DISTINCT keyword in a function called COUNT, we can return the number of different countries.

SELECT COUNT(DISTINCT age) AS "Number of Ages" FROM student; 


-- # The SQL WHERE Clause
-- The WHERE clause is used to filter records.
-- It is used to extract only those records that fulfill a specified condition.

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE condition;

-- Ex
SELECT name AS Passed_Students_name
FROM student
WHERE marks > 35;


SELECT *
FROM student
WHERE name = 'AAA';


-- # The SQL ORDER BY
-- The ORDER BY keyword is used to sort the result-set in ascending or descending order.

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- ORDER BY column1, column2, ... ASC|DESC;

-- Asscending order
SELECT * 
FROM student 
ORDER BY name ASC;

-- Decending order
SELECT *
FROM student
ORDER BY name DESC;

-- Asscending order with multiple column
SELECT * 
FROM student 
ORDER BY name,id ASC;

-- Decending order with multiple column
SELECT *
FROM student
ORDER BY id DESC,name DESC;


-- # The SQL AND Operator
-- The WHERE clause can contain one or many AND operators.

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE condition1 AND condition2 AND condition3 ...;

-- Ex
SELECT * 
FROM student
WHERE name IN('AAA', 'CCC')
AND marks > 70;

-- Combining AND and OR
SELECT *
FROM student
WHERE name IN ('AAA', 'CCC')
AND (
   marks > 70
   OR
   marks > 55
);
-- Alt + up / down

SELECT *
FROM student
WHERE name IN ('AAA', 'CCC')
AND marks > 70
OR marks > 55;


-- # The SQL OR Operator
-- The WHERE clause can contain one or more OR operators.

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE condition1 OR condition2 OR condition3 ...;

-- Ex
SELECT *
FROM student
WHERE marks < 60
OR marks > 70;


-- # The NOT Operator
-- The NOT operator is used in combination with other operators to give the opposite result, also called the negative result

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE NOT condition;

-- Ex
SELECT *
FROM student
WHERE NOT name = 'AAA';


-- NOT LIKE
SELECT *
FROM student
WHERE name NOT LIKE 'A%';


-- NOT BETWEEN
SELECT *
FROM student
WHERE id NOT BETWEEN 1 AND 4;


-- NOT IN
SELECT *
FROM student
WHERE id NOT IN (1, 2, 3);


-- NOT Greater Than
SELECT *
FROM student
WHERE NOT marks > 60;


-- NOT Less Than
SELECT *
FROM student
WHERE NOT marks < 60;


-- # SQL NULL Values

-- What is a NULL Value?
-- A field with a NULL value is a field with no value.

-- It is not possible to test for NULL values with comparison operators, such as =, <, or <>.
-- We will have to use the IS NULL and IS NOT NULL operators instead.

-- IS NULL Syntax

-- SELECT column_names
-- FROM table_name
-- WHERE column_name IS NULL;


-- IS NOT NULL Syntax

-- SELECT column_names
-- FROM table_name
-- WHERE column_name IS NOT NULL;


SELECT *
FROM student
WHERE marks IS NULL;

SELECT *
FROM student
WHERE marks IS NOT NULL;


-- # The SQL UPDATE Statement
-- The UPDATE statement is used to modify the existing records in a table.

-- UPDATE Syntax :

-- UPDATE table_name
-- SET column1 = value1, column2 = value2, ...
-- WHERE condition;

-- Update some data
UPDATE student
SET name = 'Vijay'
WHERE id = 1;

SELECT * FROM student;


-- UPDATE Multiple Records
UPDATE student
SET age = 19, marks = 95
WHERE id IN (4, 5);

SELECT * FROM student;


-- Update Warning!
UPDATE student
SET marks = 90;   -- Don't execute this because this can update all data 


-- # The SQL DELETE Statement
-- The DELETE statement is used to delete existing records in a table.

-- DELETE Syntax
-- DELETE FROM table_name WHERE condition;

-- DELETE single record
DELETE FROM student 
WHERE id = 7;

SELECT * FROM student;

-- DELETE all records 

DELETE FROM student;

SELECT * FROM student;

-- LIMIT
-- To select the limited number of rows from top

SELECT * 
FROM student
LIMIT 3;

-- FETCH FIRST
-- To fetch first n rows

SELECT * FROM student
FETCH FIRST 3 ROWS ONLY;


-- # SQL Aggregate Functions

-- MIN() - returns the smallest value within the selected column
-- MAX() - returns the largest value within the selected column
-- COUNT() - returns the number of rows in a set
-- SUM() - returns the total sum of a numerical column
-- AVG() - returns the average value of a numerical column


-- 1) MIN()
SELECT MIN(marks)
FROM student;

-- WHERE clause

SELECT MIN(marks)
FROM student
WHERE marks > 70;


-- 2) MAX()

SELECT MAX(marks)
FROM student;

-- WHERE clause

SELECT MAX(marks)
FROM student
WHERE marks < 60;


-- 3) COUNT()

SELECT COUNT(id) AS Number_OF_Records
FROM student

-- WHERE clause

SELECT COUNT(*) AS Number_OF_Records
FROM student
WHERE marks > 70;


-- 4) SUM()

SELECT SUM(marks) AS Sum_OF_all_marks
FROM student;

-- WHERE clause

SELECT SUM(marks) 
FROM student
WHERE name IN ('BBB', 'CCC');

-- 5) AVG()

SELECT AVG(marks) AS Avg_OF_marks
FROM student;

-- WHERE clause

SELECT AVG(marks) 
FROM student
WHERE name IN ('BBB', 'CCC');



-- # The SQL LIKE Operator
-- The LIKE operator is used in a WHERE clause to search for a specified pattern in a column.

-- There are two wildcards often used in conjunction with the LIKE operator:
    -- The percent sign % represents zero, one, or multiple characters
    -- The underscore sign _ represents one, single character

-- Syntax
-- SELECT column1, column2, ...
-- FROM table_name
-- WHERE columnN LIKE pattern;

-- Ex
SELECT *
FROM student
WHERE name LIKE 'V%';


-- # The _ Wildcard
-- The _ wildcard represents a single character.

-- It can be any character or number, but each _ represents one, and only one, character.

SELECT *
FROM student
WHERE name LIKE 'V_ja_';


SELECT *
FROM student
WHERE name LIKE 'V____';


-- # The % Wildcard
-- The % wildcard represents any number of characters, even zero characters.

SELECT *
FROM student
WHERE name LIKE '%y'


-- # Starts With
-- To return records that starts with a specific letter or phrase, add the % at the end of the letter or phrase.

SELECT *
FROM student
WHERE name LIKE 'Vi%';


-- # Ends With
-- To return records that ends with a specific letter or phrase, add the % at the beginning of the letter or phrase.

SELECT *
FROM student
WHERE name LIKE '%ay';


-- # Contains
-- To return records that contains a specific letter or phrase, add the % both before and after the letter or phrase.

SELECT *
FROM student
WHERE name LIKE '%B%';   -- i.e Starts with B and end with also B


-- Combine Wildcards
-- Any wildcard, like % and _ , can be used in combination with other wildcards.

SELECT *
FROM student
WHERE name LIKE 'V_%';


-- Without Wildcard
-- If no wildcard is specified, the phrase has to have an exact match to return a result.

SELECT *
FROM student
WHERE name LIKE 'Vijay';


-- # The SQL IN Operator
-- The IN operator allows you to specify multiple values in a WHERE clause.

-- The IN operator is a shorthand for multiple OR conditions.

-- Syntax:
-- SELECT column_name(s)
-- FROM table_name
-- WHERE column_name IN (value1, value2, ...);

SELECT *
FROM student
WHERE name IN ('BBB', 'CCC');


-- NOT IN
SELECT *
FROM student
WHERE name NOT IN ('BBB', 'CCC');



-- # The SQL BETWEEN Operator
-- The BETWEEN operator selects values within a given range. The values can be numbers, text, or dates.

-- The BETWEEN operator is inclusive: begin and end values are included. 

-- Syntax
-- SELECT column_name(s)
-- FROM table_name
-- WHERE column_name BETWEEN value1 AND value2;

SELECT *
FROM student
WHERE id BETWEEN 1 AND 3;


-- NOT BETWEEN

SELECT *
FROM student
WHERE id NOT BETWEEN 1 AND 3;


-- BETWEEN with IN

SELECT *
FROM student
WHERE id BETWEEN 1 AND 3
AND name IN ('BBB', 'DDD');

-----------------------------------------------------------------------------------------

-- BETWEEN Dates
-- The following SQL statement selects all orders with an OrderDate between '01-July-1996' and '31-July-1996':

-- Example
-- SELECT * FROM Orders
-- WHERE OrderDate BETWEEN #07/01/1996# AND #07/31/1996#;

-- OR:

-- Example
-- SELECT * FROM Orders
-- WHERE OrderDate BETWEEN '1996-07-01' AND '1996-07-31';

-----------------------------------------------------------------------------------------



-- SQL Aliases

-- SQL aliases are used to give a table, or a column in a table, a temporary name.
-- Aliases are often used to make column names more readable.
-- An alias only exists for the duration of that query.
-- An alias is created with the AS keyword.

SELECT name AS Student_name
FROM student;

SELECT name AS "Student Name"
FROM student;


-- AS is Optional


SELECT name Student_name
FROM student;

SELECT name "Student Name"
FROM student;


-- Alias From multiple columns

SELECT id AS Roll_no, name Student_name
FROM student;

SELECT id AS "Roll no", name "Student Name"
FROM student;
