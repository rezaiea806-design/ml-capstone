USE ml_capstone;
-- Q1: Sentiment distribution (count and percentage)
SELECT
    sentiment,
    COUNT(*) AS total_reviews,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM reviews), 2) AS percent
FROM reviews
GROUP BY sentiment;

-- Q2: Average, minimum, and maximum review length (in characters) by sentiment
SELECT
    sentiment,
    ROUND(AVG(CHAR_LENGTH(`text`)), 1) AS avg_chars,
    MIN(CHAR_LENGTH(`text`)) AS min_chars,
    MAX(CHAR_LENGTH(`text`)) AS max_chars
FROM reviews
GROUP BY sentiment;

-- Q3: Number of reviews containing the word 'great' by sentiment
SELECT
    sentiment,
    COUNT(*) AS cnt
FROM reviews
WHERE LOWER(`text`) LIKE '%great%'
GROUP BY sentiment;

-- Q4: Number of reviews containing the word 'bad' by sentiment
SELECT
    sentiment,
    COUNT(*) AS cnt
FROM reviews
WHERE LOWER(`text`) LIKE '%bad%'
GROUP BY sentiment;

-- Q5: Total rows and ID range check (data integrity)
SELECT
    COUNT(*) AS total_rows,
    MIN(id) AS min_id,
    MAX(id) AS max_id
FROM reviews;