CREATE DATABASE IF NOT EXISTS Hackathon;
USE Hackathon;

CREATE TABLE Users (
    user_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    account_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Auction_Items (
    item_id VARCHAR(5) PRIMARY KEY,
    item_name VARCHAR(100) UNIQUE NOT NULL,
    category VARCHAR(50) NOT NULL,
    start_price DECIMAL(15,2) NOT NULL,
    end_time DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE Bids (
    bid_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id VARCHAR(5),
    user_id VARCHAR(5),
    bid_amount DECIMAL(15,2) NOT NULL,
    bid_time DATETIME NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Winners (
    winner_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id VARCHAR(5) UNIQUE,
    user_id VARCHAR(5),
    final_price DECIMAL(15,2) NOT NULL,
    win_date DATE NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
-- 2
ALTER TABLE Bids ADD CONSTRAINT unique_user_item UNIQUE (item_id, user_id);
-- 3
INSERT INTO Users VALUES 
('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');

INSERT INTO Auction_Items VALUES 
('101', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
('102', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
('103', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
('104', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');

INSERT INTO Bids (bid_id, item_id, user_id, bid_amount, bid_time) VALUES 
(1, '101', 'U01', 55000000, '2025-11-10 09:00:00'),
(2, '102', 'U02', 16000000, '2025-11-10 10:30:00'),
(3, '101', 'U03', 60000000, '2025-11-11 14:00:00'),
(4, '103', 'U04', 36000000, '2025-11-12 08:00:00'),
(5, '102', 'U01', 17500000, '2025-11-12 15:20:00');
-- 4
UPDATE Auction_Items SET start_price = start_price * 1.15 WHERE item_id = '101';
-- 5
UPDATE Users SET account_type = 'VIP' WHERE user_id = 'U02';
-- 6
DELETE FROM Bids WHERE bid_amount < 15000000;
-- 7
ALTER TABLE Bids ADD CONSTRAINT chk_bid_amount CHECK (bid_amount > 0);
-- 8
ALTER TABLE Auction_Items ALTER COLUMN status SET DEFAULT 'Active';
-- 9
ALTER TABLE Users ADD COLUMN location VARCHAR(100);
-- 10
SELECT * FROM Auction_Items WHERE category IN ('Tech', 'Jewelry');
-- 11
SELECT full_name, email FROM Users WHERE full_name LIKE '%a%';
-- 12
SELECT item_id, item_name, end_time FROM Auction_Items ORDER BY end_time ASC;
-- 13
SELECT * FROM Auction_Items ORDER BY start_price DESC LIMIT 3;
-- 14
SELECT item_name, category FROM Auction_Items LIMIT 2 OFFSET 1;
-- 15
UPDATE Auction_Items 
SET start_price = start_price * 0.9 
WHERE HOUR(end_time) < 12;
-- 16
UPDATE Users SET full_name = LOWER(full_name);
-- 17
DELETE FROM Bids WHERE item_id IN (SELECT item_id FROM Auction_Items WHERE status = 'Canceled');
DELETE FROM Auction_Items WHERE status = 'Canceled';
-- 18. Hiển thị thông tin lượt trả giá cho sản phẩm 'Active'
SELECT B.bid_id, U.full_name, A.item_name, B.bid_amount 
FROM Bids B
JOIN Users U ON B.user_id = U.user_id
JOIN Auction_Items A ON B.item_id = A.item_id
WHERE A.status = 'Active';
-- 19
SELECT A.item_name, U.full_name 
FROM Auction_Items A
LEFT JOIN Bids B ON A.item_id = B.item_id
LEFT JOIN Users U ON B.user_id = U.user_id;
-- 20
SELECT A.item_name, SUM(B.bid_amount) AS total_bid
FROM Auction_Items A
LEFT JOIN Bids B ON A.item_id = B.item_id
GROUP BY A.item_id, A.item_name;
-- 21
SELECT U.full_name, COUNT(DISTINCT B.item_id) AS items_participated
FROM Users U
JOIN Bids B ON U.user_id = B.user_id
GROUP BY U.user_id, U.full_name
HAVING COUNT(DISTINCT B.item_id) >= 2;
-- 22
SELECT * FROM Bids 
WHERE bid_amount < (SELECT AVG(bid_amount) FROM Bids);
-- 23
SELECT DISTINCT U.full_name, U.account_type
FROM Users U
JOIN Bids B ON U.user_id = B.user_id
JOIN Auction_Items A ON B.item_id = A.item_id
WHERE A.item_name = 'Rolex Datejust 1970';
-- 24
SELECT * FROM Auction_Items 
WHERE MONTH(end_time) = 11 AND YEAR(end_time) = 2025;
-- 25
SELECT B.item_id, B.user_id, B.bid_amount
FROM Bids B
WHERE B.bid_amount = (SELECT MAX(bid_amount) FROM Bids WHERE item_id = B.item_id);
