CREATE DATABASE baitonghop_session5;
USE baitonghop_session5;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    total_amount INT,
    status VARCHAR(50),
    note VARCHAR(255)
);

INSERT INTO Orders (order_id, user_id, total_amount, status, note) VALUES
(1, 101, 2500000, 'COMPLETED', 'giao gấp giúp'),
(2, NULL, 3000000, 'PROCESSING', NULL),
(3, 102, 4500000, 'COMPLETED', 'đơn gấp'),
(4, NULL, 4800000, 'PROCESSING', 'test'),
(5, 103, 1500000, 'COMPLETED', 'gấp'),
(6, 104, 10000000, 'COMPLETED', 'gấp'),
(7, 105, 3000000, 'CANCELLED', 'gấp'),
(8, 106, 3000000, 'COMPLETED', 'bình thường'),
(9, NULL, 10000000, 'COMPLETED', NULL);

SELECT order_id, user_id, total_amount, status, note,
    CASE WHEN total_amount > 4000000 THEN 'Nguy hiểm'ELSE 'Bình thường'END AS Alert_Level
FROM Orders
WHERE total_amount BETWEEN 2000000 AND 5000000 AND status <> 'CANCELLED'AND (note LIKE '%gấp%'OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;