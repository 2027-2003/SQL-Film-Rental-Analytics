-- Query 1: Count total films per category
SELECT 
    c.name AS category_name,
    COUNT(f.film_id) AS total_films
FROM 
    category c
JOIN 
    film_category fc ON c.category_id = fc.category_id
JOIN 
    film f ON fc.film_id = f.film_id
GROUP BY 
    c.name
ORDER BY 
    total_films DESC;

-- Query 2: Average rental rate per category
SELECT 
    category_name,
    AVG(rental_rate) AS avg_rental_rate
FROM (
    SELECT 
        c.name AS category_name,
        f.rental_rate
    FROM 
        film f
    JOIN 
        film_category fc ON f.film_id = fc.film_id
    JOIN 
        category c ON fc.category_id = c.category_id
) AS sub
GROUP BY 
    category_name;

-- Query 3: Total customers by country using CTE
WITH CustomerCounts AS (
    SELECT 
        c.customer_id,
        co.country AS country_name
    FROM 
        customer c
    JOIN 
        address a ON c.address_id = a.address_id
    JOIN 
        city ci ON a.city_id = ci.city_id
    JOIN 
        country co ON ci.country_id = co.country_id
)
SELECT 
    country_name,
    COUNT(customer_id) AS total_customers
FROM 
    CustomerCounts
GROUP BY 
    country_name
ORDER BY 
    total_customers DESC;

-- Query 4: Top 10 most rented films using Window Function
SELECT 
    film_title,
    total_rentals
FROM (
    SELECT 
        f.title AS film_title,
        COUNT(r.rental_id) AS total_rentals,
        RANK() OVER (ORDER BY COUNT(r.rental_id) DESC) AS rental_rank
    FROM 
        film f
    JOIN 
        inventory i ON f.film_id = i.film_id
    JOIN 
        rental r ON i.inventory_id = r.inventory_id
    GROUP BY 
        f.title
) ranked_films
WHERE rental_rank <= 10
ORDER BY 
    ;total_rentals DESC