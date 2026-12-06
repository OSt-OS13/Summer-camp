USE summer_camp;

SELECT
    *
FROM
    child
ORDER BY
    last_name ASC;

SELECT DISTINCT
    theme
FROM
    session
ORDER BY
    theme ASC;

SELECT
    session_name,
    theme,
    start_date,
    end_date,
    price
FROM
    session
WHERE
    theme = 'Спорт'
ORDER BY
    session_name ASC;

SELECT
    first_name,
    last_name,
    gender,
    birth_date,
    parent_id
FROM
    child
WHERE
    gender = 'F'
AND
    birth_date BETWEEN '2012-01-01' AND '2015-12-31'
ORDER BY
    last_name ASC;

SELECT
    *
FROM
    session
WHERE
    theme = 'Спорт'
AND
    places_total > 0
AND
    session_description LIKE '%футбол%'
ORDER BY
    session_name;

SELECT
    *
FROM
    session
WHERE
    theme IN ('Спорт', 'Наука')
AND
    places_total > 0
AND
(
    session_description LIKE '%14 днів%'
OR
    session_description LIKE '%21 день%'
)
ORDER BY
    theme, session_name;

SELECT
    *
FROM
    registration
WHERE
    payment_id IS NULL;
