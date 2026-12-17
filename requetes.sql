
USE delivery_service;

-- 1. Display all deliveries
SELECT * FROM deliveries;

-- 2. Display pending deliveries
SELECT * FROM deliveries
WHERE status = 'pending';

-- 3. Display delivered deliveries
SELECT * FROM deliveries
WHERE status = 'delivered';

-- 4. Deliveries with amount greater than 500
SELECT * FROM deliveries
WHERE amount > 500;

-- 5. Delivered deliveries between two dates
SELECT * FROM deliveries
WHERE status = 'delivered'
AND delivery_date BETWEEN '2026-12-01' AND '2026-12-31';

-- 6. Deliveries by courier
SELECT * FROM deliveries
WHERE courier_id = 7;

-- 7. Search by description
SELECT * FROM deliveries
WHERE description LIKE '%package%';

-- 8. Sort deliveries by date
SELECT * FROM deliveries
ORDER BY delivery_date DESC;

-- 9. Top 5 deliveries by amount
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 5;

-- 10. Last 10 recorded deliveries
SELECT * FROM deliveries
ORDER BY id DESC
LIMIT 10;



-- STATISTICS

-- 11. Total amount of all deliveries
SELECT SUM(amount) AS total_amount
FROM deliveries;

-- 12. Total amount of delivered deliveries
SELECT SUM(amount) AS delivered_amount
FROM deliveries
WHERE status = 'delivered';

-- 13. Total amount of pending deliveries
SELECT SUM(amount) AS pending_amount
FROM deliveries
WHERE status = 'pending';

-- 14. Total number of deliveries
SELECT COUNT(*) AS total_deliveries
FROM deliveries;

-- 15. Average delivery amount
SELECT AVG(amount) AS average_amount
FROM deliveries;

-- 16. Maximum delivery amount
SELECT MAX(amount) AS max_amount
FROM deliveries;

-- 17. Minimum delivery amount
SELECT MIN(amount) AS min_amount
FROM deliveries;

-- 18. Delivered amount in December 2026
SELECT SUM(amount) AS december_delivered_amount
FROM deliveries
WHERE status = 'delivered'
AND YEAR(delivery_date) = 2026
AND MONTH(delivery_date) = 12;

-- 19. Number of delivered deliveries in December 2026
SELECT COUNT(*) AS december_delivered_count
FROM deliveries
WHERE status = 'delivered'
AND YEAR(delivery_date) = 2026
AND MONTH(delivery_date) = 12;
