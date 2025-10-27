-- M08_Project_Mohlman_Annya
-- December 12, 2024

-- Views 
CREATE VIEW TITLE_UNAVAIL (title, media_id) 
AS 
SELECT
    mv.title,
    md.media_id
FROM 
    movies mv
JOIN 
    MEDIA md ON mv.title_id = md.title_id
JOIN 
    rental_history rh ON md.media_id = rh.media_id
WHERE 
    rh.return_date IS NULL 
WITH READ ONLY; 

-- Sequences 

CREATE SEQUENCE CUSTOMER_ID_SEQ
START WITH 101
INCREMENT BY 1

CREATE SEQUENCE TITLE_ID_SEQ
START WITH 1
INCREMENT BY 1

CREATE SEQUENCE MEDIA_ID_SEQ
START WITH 92
INCREMENT BY 1

CREATE SEQUENCE ACTOR_ID_SEQ
START WITH 1001
INCREMENT BY 1

-- Indexes 

CREATE INDEX idx_last_name
ON RENTAL_CUSTOMERS (last_name)

-- Writing Queries
-- A 
SELECT 
    movies.title,
    COUNT(RENTAL_HISTORY.MEDIA_ID) AS rental_count
FROM 
    RENTAL_HISTORY
JOIN 
    media
ON 
    RENTAL_HISTORY.MEDIA_ID = MEDIA.MEDIA_ID
JOIN 
    movies
ON 
    media.title_id = movies.title_id
GROUP BY 
    movies.title
ORDER BY 
    rental_count DESC;
-- B
SELECT
   CONCAT(customers.first_name, ' ', customers.last_name) AS full_name,
   CONCAT(customers.address, ', ', customers.city, ', ', customers.state) AS full_address,
   LENGTH(CONCAT(customers.first_name, customers.last_name)) AS name_length,
   LENGTH(customers.address) AS address_length
FROM
   customers
JOIN
   rental_history
ON
   customers.customer_id = rental_history.customer_id
GROUP BY
   customers.customer_id, customers.first_name, customers.last_name, customers.address, customers.city, customers.state
HAVING
   COUNT(rental_history.media_id) > 1
ORDER BY
   customers.last_name;
-- C
   SELECT
    MEDIA.format AS media_type,
    COUNT (RENTAL_HISTORY.rental_date) AS rental_count
FROM 
    RENTAL_HISTORY
JOIN 
    MEDIA ON RENTAL_HISTORY.media_id = MEDIA.media_id
GROUP BY 
    MEDIA.format
ORDER BY 
    rental_count DESC;
-- D 
SELECT 
    ACTORS.first_name AS actor_first_name,
    ACTORS.last_name AS actor_last_name,
    MOVIES.title AS movie_title
FROM 
    ACTORS
JOIN   
    STAR_BILLINGS ON ACTORS.actor_id = STAR_BILLINGS.actor_id
JOIN
    MOVIES ON STAR_BILLINGS.title_id = MOVIES.title_id
ORDER BY 
    ACTORS.last_name ASC,
    ACTORS.first_name ASC;
-- E 
SELECT 
    TITLE, RELEASE_DATE
FROM
    MOVIES
WHERE
    release_Date <=DATE'1996-12-31'
ORDER BY 
    release_date