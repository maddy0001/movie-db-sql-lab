-- Movie Database - SQL Lab File
-- started this for the DBMS lab, keeping everything in one file and just
-- adding new tutorials below as we go through the syllabus

CREATE DATABASE IF NOT EXISTS movie_db;
USE movie_db;

-- not actually running this one, just documenting the syntax.
-- if i run it i lose literally everything below so... no.
-- DROP DATABASE movie_db;

/*markdown
## T1: SQL - Basic SELECT Commands, Create Table
*/

CREATE TABLE movies (
	movie_id INT PRIMARY KEY,
	movie_title VARCHAR(100),
	genre VARCHAR(30),
	language VARCHAR(20),
	director VARCHAR(50),
	lead_actor VARCHAR(50),
	release_date DATE,
	duration_minutes INT,
	budget_cr DECIMAL(10,2),
	box_office_cr DECIMAL(10,2),
	imdb_rating DECIMAL(3,1),
	status VARCHAR(15)
);

-- dumping all the movie data in one insert, mix of indian language films + some hollywood ones
INSERT INTO movies
(movie_id, movie_title, genre, language, director, lead_actor, release_date, duration_minutes, budget_cr, box_office_cr, imdb_rating, status)
VALUES
(501, 'Silent Storm', 'Thriller', 'Tamil', 'Aravind Kumar', 'Vishnu Prasad', '2021-03-19', 148, 25.50, 68.75, 8.1, 'Blockbuster'),
(502, 'Love in Madras', 'Romance', 'Tamil', 'Meera Krishnan', 'Divya Menon', '2019-02-14', 132, 15.00, 22.30, 6.5, 'Average'),
(503, 'Inception', 'Sci-Fi', 'English', 'Christopher Nolan', 'Leonardo DiCaprio', '2010-07-16', 148, 1300.00, 6700.00, 8.8, 'Blockbuster'),
(504, 'Comedy Nights Out', 'Comedy', 'Hindi', 'Rajesh Oberoi', 'Kapil Malhotra', '2020-11-27', 118, 12.00, 18.90, 5.8, 'Flop'),
(505, 'Whispers of the Ghats', 'Drama', 'Malayalam', 'Sethu Nair', 'Fahad Menon', '2018-09-14', 140, 8.50, 27.60, 8.9, 'Hit'),
(506, 'Bullet Raja Returns', 'Action', 'Telugu', 'Krishna Reddy', 'Surya Charan', '2023-01-12', 162, 55.00, 145.20, 7.4, 'Hit'),
(507, 'Midnight Confession', 'Thriller', 'Hindi', 'Neha Kapoor', 'Arjun Bajwa', '2021-10-01', 128, 20.00, 19.50, 5.2, 'Flop'),
(508, 'The Dark Knight', 'Action', 'English', 'Christopher Nolan', 'Christian Bale', '2008-07-18', 152, 1200.00, 8300.00, 9.0, 'Blockbuster'),
(509, 'Kadhal Kanmani Saga', 'Romance', 'Tamil', 'Meera Krishnan', 'Vishnu Prasad', '2017-04-21', 135, 10.00, 32.10, 7.6, 'Hit'),
(510, 'The Haunted Bungalow', 'Horror', 'Hindi', 'Vikram Suri', 'Radhika Sinha', '2022-10-31', 110, 9.50, 14.20, 4.9, 'Flop'),
(511, 'Race to Redemption', 'Action', 'Telugu', 'Krishna Reddy', 'Surya Charan', '2019-08-15', 158, 48.00, 132.80, 7.1, 'Hit'),
(512, 'Coffee with Kadhal', 'Romance', 'Tamil', 'Aravind Kumar', 'Divya Menon', '2023-02-14', 125, 14.00, 21.00, 6.2, 'Average'),
(513, 'Forrest Gump', 'Drama', 'English', 'Robert Zemeckis', 'Tom Hanks', '1994-07-06', 142, 500.00, 5300.00, 8.8, 'Blockbuster'),
(514, 'Andhra Ka Sher', 'Action', 'Telugu', 'Prabhakar Rao', 'Surya Charan', '2018-01-26', 165, 60.00, 175.90, 7.9, 'Blockbuster'),
(515, 'Mumbai Monsoon', 'Drama', 'Hindi', 'Rajesh Oberoi', 'Kapil Malhotra', '2024-08-09', 130, 18.00, 26.40, 6.9, 'Average'),
(516, 'Titanic', 'Romance', 'English', 'James Cameron', 'Leonardo DiCaprio', '1997-12-19', 195, 1600.00, 17600.00, 7.9, 'Blockbuster'),
(517, 'Avatar', 'Sci-Fi', 'English', 'James Cameron', 'Sam Worthington', '2009-12-18', 162, 1900.00, 22500.00, 7.9, 'Blockbuster'),
(518, 'Jurassic Park', 'Sci-Fi', 'English', 'Steven Spielberg', 'Sam Neill', '1993-06-11', 127, 500.00, 8600.00, 8.2, 'Blockbuster'),
(519, 'Avengers: Endgame', 'Action', 'English', 'Anthony Russo', 'Robert Downey Jr.', '2019-04-26', 181, 3000.00, 24000.00, 8.4, 'Blockbuster');

SELECT * FROM movies;

/*markdown
### basic select variations
*/

SELECT movie_title FROM movies;
SELECT movie_title, genre, box_office_cr FROM movies;
SELECT DISTINCT genre FROM movies;
SELECT movie_title AS Title, box_office_cr AS Collection_In_Cr FROM movies;
SELECT movie_title, budget_cr, box_office_cr, (box_office_cr - budget_cr) AS profit_cr FROM movies;
SELECT movie_title, genre, language FROM movies;

/*markdown
### where clause + comparison operators
*/

SELECT * FROM movies WHERE genre = 'Action';
SELECT * FROM movies WHERE box_office_cr > 100;
SELECT * FROM movies WHERE box_office_cr < 20;
SELECT * FROM movies WHERE imdb_rating >= 8;
SELECT * FROM movies WHERE budget_cr <= 15;
SELECT * FROM movies WHERE language <> 'Tamil';
SELECT * FROM movies WHERE genre != 'Drama';

SELECT * FROM movies WHERE genre = 'Action' AND box_office_cr > 100;
SELECT * FROM movies WHERE genre = 'Romance' OR genre = 'Horror';
SELECT * FROM movies WHERE NOT genre = 'Action';

/*markdown
### dml practice on movies - update + delete (positive and worst case both)
*/

UPDATE movies SET box_office_cr = 75.00 WHERE movie_id = 501;
SELECT * FROM movies WHERE movie_id = 501;

UPDATE movies SET status = 'Hit' WHERE box_office_cr > 100 AND status <> 'Blockbuster';
SELECT movie_id, movie_title, status FROM movies WHERE status = 'Hit';

-- worst case - this tries to make movie_id 502 become 501, which already exists - WILL error
UPDATE movies SET movie_id = 501 WHERE movie_id = 502;

DELETE FROM movies WHERE movie_id = 515;
SELECT * FROM movies WHERE movie_id = 515;

INSERT INTO movies (movie_id, movie_title, genre, language, director, lead_actor, release_date, duration_minutes, budget_cr, box_office_cr, imdb_rating, status)
VALUES (515, 'Mumbai Monsoon', 'Drama', 'Hindi', 'Rajesh Oberoi', 'Kapil Malhotra', '2024-08-09', 130, 18.00, 26.40, 6.9, 'Average');

/*markdown
### ddl variations - alter / rename / truncate / drop
using a throwaway scratch table here so the main movies table doesn't get messed up
*/

CREATE TABLE movies_scratch (
	scratch_id INT PRIMARY KEY,
	title VARCHAR(100),
	year_released INT
);

INSERT INTO movies_scratch VALUES (1, 'Demo Movie One', 2020), (2, 'Demo Movie Two', 2021);
SELECT * FROM movies_scratch;

CREATE TABLE movies_scratch (scratch_id INT PRIMARY KEY); -- worst case, table already exists - WILL error

ALTER TABLE movies_scratch ADD COLUMN rating DECIMAL(3,1);
SELECT * FROM movies_scratch;

ALTER TABLE movies_scratch MODIFY COLUMN year_released VARCHAR(4);
ALTER TABLE movies_scratch RENAME COLUMN title TO movie_title;
SELECT * FROM movies_scratch;

ALTER TABLE movies_scratch DROP COLUMN rating;
ALTER TABLE movies_scratch DROP COLUMN not_a_real_column; -- worst case - WILL error

RENAME TABLE movies_scratch TO movies_temp;
SELECT * FROM movies_temp;

TRUNCATE TABLE movies_temp;
SELECT * FROM movies_temp;

DROP TABLE movies_temp;
DROP TABLE movies_temp; -- worst case, already gone - WILL error
DROP TABLE IF EXISTS movies_temp;


/*markdown
## T2: Implementation of SELECT, WHERE, Date Functions
*/

SELECT movie_title, release_date FROM movies;

/*markdown
### pulling pieces out of a date
*/

SELECT movie_title, YEAR(release_date) AS release_year FROM movies;
SELECT movie_title, MONTH(release_date) AS release_month FROM movies;
SELECT movie_title, DAY(release_date) AS release_day FROM movies;
SELECT movie_title, MONTHNAME(release_date) AS month_name FROM movies;
SELECT movie_title, DAYNAME(release_date) AS day_name FROM movies;

SELECT CURDATE() AS today;
SELECT NOW() AS current_datetime;

SELECT movie_title, release_date, DATE_ADD(release_date, INTERVAL 1 YEAR) AS re_release_date FROM movies LIMIT 5;
SELECT movie_title, release_date, DATE_SUB(release_date, INTERVAL 6 MONTH) AS promo_start_date FROM movies LIMIT 5;
SELECT movie_title, release_date, TIMESTAMPDIFF(YEAR, release_date, CURDATE()) AS years_since_release FROM movies;

/*markdown
### filtering by date
*/

SELECT * FROM movies WHERE release_date > '2021-01-01';
SELECT * FROM movies WHERE release_date < '2019-01-01';
SELECT * FROM movies WHERE release_date BETWEEN '2019-01-01' AND '2022-12-31';
SELECT * FROM movies WHERE YEAR(release_date) = 2022;
SELECT * FROM movies WHERE MONTH(release_date) = 1;


/*markdown
## T3: Explore usage of Constraints, Usage of LIKE, BETWEEN, LIMIT, Comparison Operator
*/

/*markdown
### setting up a table that actually has constraints on it this time
*/

CREATE TABLE movie_catalog (
	catalog_id INT PRIMARY KEY,
	movie_name VARCHAR(100) NOT NULL,
	certificate_no VARCHAR(20) UNIQUE,
	genre VARCHAR(30) DEFAULT 'Drama',
	box_office_cr DECIMAL(10,2) CHECK (box_office_cr > 0)
);

INSERT INTO movie_catalog (catalog_id, movie_name, certificate_no, genre, box_office_cr) VALUES
(1, 'Silent Storm', 'CBFC21A045', 'Thriller', 68.75),
(2, 'Love in Madras', 'CBFC19B012', 'Romance', 22.30),
(3, 'Inception', 'CBFC10H088', 'Sci-Fi', 6700.00),
(4, 'Comedy Nights Out', 'CBFC20D033', 'Comedy', 18.90),
(5, 'Whispers of the Ghats', 'CBFC18E091', 'Drama', 27.60),
(6, 'Bullet Raja Returns', 'CBFC23F056', 'Action', 145.20),
(7, 'The Haunted Bungalow', 'CBFC22G067', 'Horror', 14.20);

SELECT * FROM movie_catalog;

INSERT INTO movie_catalog (catalog_id, movie_name, certificate_no, box_office_cr) VALUES (8, 'Test Screening Print', 'CBFC99Z999', 10.00);
SELECT * FROM movie_catalog WHERE catalog_id = 8;

INSERT INTO movie_catalog (catalog_id, movie_name, certificate_no, genre, box_office_cr) VALUES
(9, 'Unreleased Festival Cut', NULL, 'Drama', 5.00),
(10, 'Work Print Preview', NULL, 'Drama', 3.50);

SELECT * FROM movie_catalog WHERE certificate_no IS NULL;

/*markdown
### breaking the constraints on purpose
*/

INSERT INTO movie_catalog (catalog_id, movie_name, certificate_no, box_office_cr) VALUES (1, 'Duplicate Catalog Entry', 'CBFC00X111', 30.00); -- WILL error
INSERT INTO movie_catalog (catalog_id, movie_name, certificate_no, box_office_cr) VALUES (11, 'Fake Certificate Movie', 'CBFC21A045', 15.00); -- WILL error
INSERT INTO movie_catalog (catalog_id, movie_name, certificate_no, box_office_cr) VALUES (12, NULL, 'CBFC00Y222', 12.00); -- WILL error
INSERT INTO movie_catalog (catalog_id, movie_name, certificate_no, box_office_cr) VALUES (13, 'Negative Collection Movie', 'CBFC00W333', -25.00); -- WILL error

/*markdown
### LIKE, IN, BETWEEN, LIMIT
*/

SELECT * FROM movies WHERE movie_title LIKE 'A%';
SELECT * FROM movies WHERE movie_title LIKE '%s';
SELECT * FROM movies WHERE movie_title LIKE '%an%';
SELECT * FROM movies WHERE genre LIKE '______';
SELECT * FROM movies WHERE movie_title LIKE '_a%';

SELECT * FROM movies WHERE genre IN ('Action', 'Thriller', 'Horror');
SELECT * FROM movies WHERE genre NOT IN ('Action', 'Thriller');

SELECT * FROM movies WHERE box_office_cr BETWEEN 20 AND 50;
SELECT * FROM movies WHERE movie_id BETWEEN 505 AND 510;
SELECT * FROM movies WHERE box_office_cr NOT BETWEEN 20 AND 50;

SELECT * FROM movies ORDER BY movie_id LIMIT 5;
SELECT * FROM movies ORDER BY movie_id LIMIT 3;
SELECT * FROM movies ORDER BY movie_id LIMIT 5 OFFSET 2;

SELECT * FROM movies WHERE genre = 'Action';
SELECT * FROM movies WHERE genre <> 'Action';
SELECT * FROM movies WHERE genre != 'Action';
SELECT * FROM movies WHERE box_office_cr > 100;
SELECT * FROM movies WHERE box_office_cr < 20;
SELECT * FROM movies WHERE box_office_cr >= 100;
SELECT * FROM movies WHERE box_office_cr <= 20;

SELECT * FROM movies WHERE genre = 'Romance' AND language = 'Tamil';
SELECT * FROM movies WHERE genre = 'Horror' OR genre = 'Comedy';
SELECT * FROM movies WHERE NOT status = 'Blockbuster';
SELECT * FROM movies WHERE movie_title LIKE 'The%';
SELECT * FROM movies WHERE imdb_rating BETWEEN 7 AND 9;
SELECT * FROM movies WHERE movie_title LIKE '%a' AND box_office_cr BETWEEN 20 AND 40;
SELECT * FROM movies ORDER BY box_office_cr DESC LIMIT 5;

/*markdown
### foreign key setup + breaking it on purpose (insert, update, delete, truncate)
*/

CREATE TABLE studios (
	studio_id INT PRIMARY KEY,
	studio_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO studios (studio_id, studio_name) VALUES
(1, 'Ray Studios'),
(2, 'Horizon Pictures'),
(3, 'Silver Frame Productions'),
(4, 'Dream Reel Studios'),
(5, 'Indie Vision Films');

SELECT * FROM studios;

ALTER TABLE movie_catalog ADD COLUMN studio_id INT;

ALTER TABLE movie_catalog
ADD CONSTRAINT fk_studio
FOREIGN KEY (studio_id) REFERENCES studios(studio_id);

UPDATE movie_catalog
SET studio_id = CASE genre
	WHEN 'Thriller' THEN 1
	WHEN 'Action' THEN 1
	WHEN 'Sci-Fi' THEN 2
	WHEN 'Romance' THEN 3
	WHEN 'Drama' THEN 3
	WHEN 'Comedy' THEN 4
	ELSE NULL
END;

SELECT catalog_id, movie_name, genre, studio_id FROM movie_catalog;

SELECT * FROM movie_catalog WHERE studio_id IS NULL;
SELECT * FROM movie_catalog WHERE studio_id IS NOT NULL;
SELECT catalog_id, movie_name, COALESCE(studio_id, 0) AS studio_id_or_zero FROM movie_catalog;
SELECT catalog_id, movie_name, IFNULL(certificate_no, 'Not Certified Yet') AS certificate_status FROM movie_catalog;

INSERT INTO movie_catalog (catalog_id, movie_name, certificate_no, studio_id, box_office_cr)
VALUES (14, 'Orphan Studio Movie', 'CBFC00V444', 99, 20.00); -- WILL error

UPDATE movie_catalog SET studio_id = 99 WHERE catalog_id = 1; -- WILL error
DELETE FROM studios WHERE studio_id = 1; -- WILL error
TRUNCATE TABLE studios; -- WILL error

DELETE FROM studios WHERE studio_id = 5;
SELECT * FROM studios;

SELECT mc.catalog_id, mc.movie_name, s.studio_name, mc.box_office_cr
FROM movie_catalog mc
INNER JOIN studios s ON mc.studio_id = s.studio_id;

SELECT mc.catalog_id, mc.movie_name, s.studio_name
FROM movie_catalog mc
LEFT JOIN studios s ON mc.studio_id = s.studio_id;


/*markdown
## T4: Usage of Single Row Functions
*/

/*markdown
### operator precedence
*/

SELECT 10 + 5 * 2 AS precedence_test;
SELECT (10 + 5) * 2 AS precedence_test2;
SELECT movie_title, budget_cr + 10 * 2 AS random_calc FROM movies LIMIT 5;

/*markdown
### number functions
*/

SELECT movie_title, imdb_rating, ROUND(imdb_rating) AS rounded_rating FROM movies;
SELECT movie_title, box_office_cr, ROUND(box_office_cr, 1) AS rounded_collection FROM movies LIMIT 5;
SELECT movie_title, box_office_cr, TRUNCATE(box_office_cr, 0) AS truncated_collection FROM movies LIMIT 5;
SELECT movie_title, imdb_rating, FLOOR(imdb_rating) AS floor_rating FROM movies;
SELECT movie_title, imdb_rating, CEIL(imdb_rating) AS ceil_rating FROM movies;

/*markdown
### string functions
*/

SELECT UPPER(movie_title) AS title_upper FROM movies LIMIT 5;
SELECT LOWER(movie_title) AS title_lower FROM movies LIMIT 5;
SELECT movie_title, INSTR(movie_title, 'a') AS first_a_position FROM movies LIMIT 5;
SELECT movie_title, SUBSTRING(movie_title, 1, 4) AS short_title FROM movies LIMIT 5;

SELECT LTRIM('   Inception') AS left_trimmed;
SELECT RTRIM('Inception   ') AS right_trimmed;
SELECT TRIM('   Inception   ') AS fully_trimmed;

SELECT CONCAT(movie_title, ' (', YEAR(release_date), ')') AS display_name FROM movies LIMIT 5;
SELECT CONCAT_WS(' - ', movie_title, genre, language) AS combo FROM movies LIMIT 5;

/*markdown
### type conversion / misc
*/

SELECT movie_id, BIN(movie_id) AS id_in_binary FROM movies LIMIT 5;
SELECT movie_title, box_office_cr, CAST(box_office_cr AS SIGNED) AS collection_as_int FROM movies LIMIT 5;
SELECT movie_title, CAST(release_date AS CHAR) AS release_date_text FROM movies LIMIT 5;
SELECT movie_title, COALESCE(NULL, NULL, box_office_cr, 0) AS first_non_null FROM movies LIMIT 3;

/*markdown
### sorting
*/

SELECT movie_title, imdb_rating FROM movies ORDER BY imdb_rating ASC;
SELECT movie_title, imdb_rating FROM movies ORDER BY imdb_rating DESC;
SELECT movie_title, genre, box_office_cr FROM movies ORDER BY genre ASC, box_office_cr DESC;


/*markdown
## T5: Implementation of Date Functions and Conditional Statements
*/

/*markdown
### a few more date functions on top of what T2 covered
*/

SELECT movie_title, release_date, DATEDIFF(CURDATE(), release_date) AS days_since_release FROM movies LIMIT 5;
SELECT movie_title, release_date, LAST_DAY(release_date) AS month_end FROM movies LIMIT 5;
SELECT movie_title, DATE_FORMAT(release_date, '%d-%m-%Y') AS formatted_date FROM movies LIMIT 5;
SELECT movie_title, DATE_FORMAT(release_date, '%W, %M %Y') AS readable_date FROM movies LIMIT 5;
SELECT movie_title, EXTRACT(QUARTER FROM release_date) AS release_quarter FROM movies LIMIT 5;
SELECT STR_TO_DATE('25-12-2023', '%d-%m-%Y') AS converted_date;
SELECT movie_title, TO_DAYS(release_date) AS days_value FROM movies LIMIT 5;
SELECT movie_title, release_date, WEEKDAY(release_date) AS weekday_num FROM movies LIMIT 5;

/*markdown
### conditional logic
*/

SELECT movie_title, imdb_rating,
CASE
	WHEN imdb_rating >= 8.5 THEN 'Excellent'
	WHEN imdb_rating >= 7 THEN 'Good'
	WHEN imdb_rating >= 5 THEN 'Average'
	ELSE 'Poor'
END AS rating_label
FROM movies;

SELECT movie_title, box_office_cr, budget_cr,
IF(box_office_cr > budget_cr, 'Profit', 'Loss') AS result
FROM movies;

SELECT movie_title, IFNULL(release_date, '0000-00-00') AS safe_release_date FROM movies LIMIT 5;
SELECT movie_title, NULLIF(genre, 'Drama') AS genre_unless_drama FROM movies;


/*markdown
## T6: Interpreting & Implementation of Group By with / without Having Clause
*/

/*markdown
### aggregate functions
*/

SELECT COUNT(*) AS total_movies FROM movies;
SELECT COUNT(movie_title) AS title_count FROM movies;
SELECT AVG(imdb_rating) AS average_rating FROM movies;
SELECT MAX(box_office_cr) AS highest_collection FROM movies;
SELECT MIN(box_office_cr) AS lowest_collection FROM movies;
SELECT SUM(box_office_cr) AS total_collection FROM movies;

/*markdown
### group by
*/

SELECT genre, COUNT(*) AS movie_count FROM movies GROUP BY genre;
SELECT genre, AVG(imdb_rating) AS avg_rating FROM movies GROUP BY genre;
SELECT language, SUM(box_office_cr) AS total_collection FROM movies GROUP BY language;
SELECT genre, language, COUNT(*) AS movie_count FROM movies GROUP BY genre, language;

SELECT studio_id, COUNT(*) AS catalog_count FROM movie_catalog GROUP BY studio_id;

/*markdown
### having
*/

SELECT genre, COUNT(*) AS movie_count FROM movies GROUP BY genre HAVING COUNT(*) > 2;
SELECT genre, AVG(box_office_cr) AS avg_collection FROM movies GROUP BY genre HAVING AVG(box_office_cr) > 50;
SELECT genre, COUNT(*) AS movie_count FROM movies GROUP BY genre HAVING COUNT(*) >= 2 ORDER BY movie_count DESC;
SELECT COUNT(*) AS total_movies FROM movies HAVING COUNT(*) > 10;

SELECT genre, movie_title, COUNT(*) FROM movies GROUP BY genre; -- depends on sql_mode, may error or pick a random row

SELECT genre, COUNT(*) AS movie_count, GROUP_CONCAT(movie_title SEPARATOR ', ') AS titles FROM movies GROUP BY genre;
SELECT genre, COUNT(*) AS hit_count FROM movies WHERE status = 'Hit' GROUP BY genre;


/*markdown
## T7: Implementation of Different Joins in MySQL
covers inner, left, right, full outer (simulated), cross, self, natural,
using-clause, equi vs non-equi, and a 3-table join
*/

INSERT INTO studios (studio_id, studio_name) VALUES (6, 'Newcomer Films');

/*markdown
### inner join (also called an equi join since it matches on =)
*/

SELECT mc.movie_name, s.studio_name, mc.box_office_cr
FROM movie_catalog mc
INNER JOIN studios s ON mc.studio_id = s.studio_id;

/*markdown
### left join
*/

SELECT mc.movie_name, s.studio_name
FROM movie_catalog mc
LEFT JOIN studios s ON mc.studio_id = s.studio_id;

SELECT mc.movie_name, mc.genre
FROM movie_catalog mc
LEFT JOIN studios s ON mc.studio_id = s.studio_id
WHERE s.studio_id IS NULL;

/*markdown
### right join
*/

SELECT s.studio_name, mc.movie_name
FROM movie_catalog mc
RIGHT JOIN studios s ON mc.studio_id = s.studio_id;

/*markdown
### full outer join
MySQL doesn't support FULL JOIN directly, simulated with LEFT JOIN UNION RIGHT JOIN
*/

SELECT mc.movie_name, s.studio_name
FROM movie_catalog mc
LEFT JOIN studios s ON mc.studio_id = s.studio_id
UNION
SELECT mc.movie_name, s.studio_name
FROM movie_catalog mc
RIGHT JOIN studios s ON mc.studio_id = s.studio_id;

/*markdown
### cross join
*/

SELECT s.studio_name, m.genre
FROM studios s
CROSS JOIN (SELECT DISTINCT genre FROM movies) m;

/*markdown
### self join - movies paired up by the same director
*/

SELECT m1.movie_title AS movie_1, m2.movie_title AS movie_2, m1.director
FROM movies m1
INNER JOIN movies m2 ON m1.director = m2.director AND m1.movie_id < m2.movie_id;

/*markdown
### natural join - auto matches on studio_id since both tables have it
*/

SELECT movie_name, studio_name FROM movie_catalog NATURAL JOIN studios;

/*markdown
### using clause
*/

SELECT movie_name, studio_name FROM movie_catalog JOIN studios USING(studio_id);

/*markdown
### equi join vs non-equi join
*/

CREATE TABLE rating_bands (
	band_id INT PRIMARY KEY,
	band_name VARCHAR(20),
	min_rating DECIMAL(3,1),
	max_rating DECIMAL(3,1)
);

INSERT INTO rating_bands (band_id, band_name, min_rating, max_rating) VALUES
(1, 'Poor', 0.0, 4.9),
(2, 'Average', 5.0, 6.9),
(3, 'Good', 7.0, 8.4),
(4, 'Excellent', 8.5, 10.0);

SELECT m.movie_title, m.imdb_rating, rb.band_name
FROM movies m
JOIN rating_bands rb ON m.imdb_rating BETWEEN rb.min_rating AND rb.max_rating;

/*markdown
### multi table join (3 tables)
*/

SELECT m.movie_title, m.imdb_rating, s.studio_name
FROM movies m
JOIN movie_catalog mc ON m.movie_title = mc.movie_name
JOIN studios s ON mc.studio_id = s.studio_id;

/*markdown
### joins combined with group by
*/

SELECT s.studio_name, COUNT(*) AS movie_count
FROM movie_catalog mc
JOIN studios s ON mc.studio_id = s.studio_id
GROUP BY s.studio_name;

SELECT s.studio_name, COUNT(*) AS action_movie_count
FROM movie_catalog mc
JOIN studios s ON mc.studio_id = s.studio_id
WHERE mc.genre = 'Action'
GROUP BY s.studio_name;


/*markdown
## T8: Implementation of Different Types of Subqueries, Window Functions
subquery = a query inside another query, the inner one always runs first
*/

/*markdown
### single row subquery (inner query gives ONE value) - use =, >, <
*/

SELECT * FROM movies WHERE box_office_cr = (SELECT MAX(box_office_cr) FROM movies);
SELECT movie_title, imdb_rating FROM movies WHERE imdb_rating > (SELECT AVG(imdb_rating) FROM movies);

-- worst case - inner query returns multiple rows (5 Action movies) but = expects one - WILL error
SELECT * FROM movies WHERE box_office_cr = (SELECT box_office_cr FROM movies WHERE genre = 'Action');

/*markdown
### multi row subquery (inner query gives MANY values) - use IN, NOT IN, ANY, ALL
*/

SELECT * FROM movies WHERE genre IN (SELECT genre FROM movie_catalog);
SELECT * FROM movies WHERE genre NOT IN (SELECT genre FROM movie_catalog);

SELECT movie_title, box_office_cr FROM movies WHERE box_office_cr > ANY (SELECT box_office_cr FROM movies WHERE genre = 'Romance');
SELECT movie_title, box_office_cr FROM movies WHERE box_office_cr > ALL (SELECT box_office_cr FROM movies WHERE genre = 'Romance');

/*markdown
### subquery in FROM and in SELECT
*/

SELECT * FROM (SELECT genre, AVG(box_office_cr) AS avg_collection FROM movies GROUP BY genre) AS t
WHERE avg_collection > 100;

SELECT movie_title, box_office_cr, (SELECT AVG(box_office_cr) FROM movies) AS overall_avg FROM movies;

/*markdown
### subquery with INSERT, UPDATE, DELETE
*/

CREATE TABLE blockbusters (
	movie_id INT,
	movie_title VARCHAR(100),
	box_office_cr DECIMAL(10,2)
);

INSERT INTO blockbusters SELECT movie_id, movie_title, box_office_cr FROM movies WHERE status = 'Blockbuster';
SELECT * FROM blockbusters;

UPDATE blockbusters SET box_office_cr = box_office_cr + 10 WHERE movie_id IN (SELECT movie_id FROM movies WHERE genre = 'Action');
SELECT * FROM blockbusters;

DELETE FROM blockbusters WHERE movie_id IN (SELECT movie_id FROM movies WHERE language = 'Hindi');
SELECT * FROM blockbusters;

/*markdown
### window functions - calculate across a group but still keep every row
*/

SELECT movie_title, box_office_cr, ROW_NUMBER() OVER (ORDER BY box_office_cr DESC) AS rank_no FROM movies;

SELECT movie_title, imdb_rating,
RANK() OVER (ORDER BY imdb_rating DESC) AS rank_no,
DENSE_RANK() OVER (ORDER BY imdb_rating DESC) AS dense_rank_no
FROM movies;

SELECT movie_title, genre, box_office_cr, RANK() OVER (PARTITION BY genre ORDER BY box_office_cr DESC) AS genre_rank FROM movies;

SELECT movie_title, genre, box_office_cr,
AVG(box_office_cr) OVER (PARTITION BY genre) AS genre_avg,
SUM(box_office_cr) OVER (PARTITION BY genre) AS genre_total
FROM movies;

SELECT movie_id, movie_title, box_office_cr, SUM(box_office_cr) OVER (ORDER BY movie_id) AS running_total FROM movies;

SELECT movie_id, movie_title, imdb_rating,
LAG(imdb_rating) OVER (ORDER BY movie_id) AS previous_rating,
LEAD(imdb_rating) OVER (ORDER BY movie_id) AS next_rating
FROM movies;

SELECT * FROM (
	SELECT movie_title, genre, box_office_cr, ROW_NUMBER() OVER (PARTITION BY genre ORDER BY box_office_cr DESC) AS rn
	FROM movies
) AS t
WHERE rn = 1;

-- worst case - window functions aren't allowed directly inside WHERE - WILL error
SELECT movie_title FROM movies WHERE ROW_NUMBER() OVER (ORDER BY box_office_cr DESC) = 1;


/*markdown
## T9: Implementation of Correlated Subqueries
correlated = the inner query uses a column from the outer query, so it
ends up running once for EVERY row the outer query looks at
*/

SELECT m1.movie_title, m1.genre, m1.box_office_cr
FROM movies m1
WHERE m1.box_office_cr > (SELECT AVG(m2.box_office_cr) FROM movies m2 WHERE m2.genre = m1.genre);

SELECT m1.movie_title, m1.genre, m1.box_office_cr
FROM movies m1
WHERE m1.box_office_cr = (SELECT MAX(m2.box_office_cr) FROM movies m2 WHERE m2.genre = m1.genre);

SELECT m1.movie_title, m1.genre,
(SELECT COUNT(*) FROM movies m2 WHERE m2.genre = m1.genre) AS genre_count
FROM movies m1;

SELECT * FROM studios s
WHERE EXISTS (SELECT 1 FROM movie_catalog mc WHERE mc.studio_id = s.studio_id);

SELECT * FROM studios s
WHERE NOT EXISTS (SELECT 1 FROM movie_catalog mc WHERE mc.studio_id = s.studio_id);

UPDATE blockbusters SET box_office_cr = (SELECT m.box_office_cr FROM movies m WHERE m.movie_id = blockbusters.movie_id);
SELECT * FROM blockbusters;

DELETE FROM blockbusters WHERE NOT EXISTS (SELECT 1 FROM movies m WHERE m.movie_id = blockbusters.movie_id AND m.genre = 'Action');
SELECT * FROM blockbusters;
