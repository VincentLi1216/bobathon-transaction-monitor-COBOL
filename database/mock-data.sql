-- Mock Data for Transaction Monitor System
-- 100+ transactions with realistic data
-- Column/table names aligned with database/schema.sql and the COBOL copybooks

-- Clear existing data (children before parents, respects FK constraints)
DELETE FROM transaction_alerts;
DELETE FROM transactions;
DELETE FROM merchants;
DELETE FROM cards;

-- Insert 10 Cards
INSERT INTO cards (id, card_number, cardholder_name, status, credit_limit, issue_date, expiry_date) VALUES
(1, '4532123456789012', '王小明', 'ACTIVE', 100000.00, '2023-01-15', '2028-01-15'),
(2, '5412345678901234', '李美華', 'ACTIVE', 150000.00, '2023-03-20', '2028-03-20'),
(3, '4916789012345678', '陳大偉', 'ACTIVE', 200000.00, '2023-05-10', '2028-05-10'),
(4, '5512345678901234', '林淑芬', 'ACTIVE', 80000.00, '2023-07-25', '2028-07-25'),
(5, '4024007156789012', '張志明', 'ACTIVE', 120000.00, '2023-09-05', '2028-09-05'),
(6, '4532987654321098', '黃雅婷', 'BLOCKED', 100000.00, '2023-02-14', '2028-02-14'),
(7, '5412987654321098', '劉建國', 'ACTIVE', 180000.00, '2023-04-18', '2028-04-18'),
(8, '4916123456789012', '吳佳玲', 'ACTIVE', 90000.00, '2023-06-22', '2028-06-22'),
(9, '5512987654321098', '鄭文傑', 'ACTIVE', 250000.00, '2023-08-30', '2028-08-30'),
(10, '4024007198765432', '謝雅琪', 'ACTIVE', 110000.00, '2023-10-12', '2028-10-12');

-- Insert 5 additional Cards
INSERT INTO cards (id, card_number, cardholder_name, status, credit_limit, issue_date, expiry_date) VALUES
(11, '4532111122223333', '吳建志', 'ACTIVE', 130000.00, '2024-01-10', '2029-01-10'),
(12, '5412444455556666', '陳美玲', 'ACTIVE', 160000.00, '2024-02-14', '2029-02-14'),
(13, '4916777788889999', '林俊宏', 'ACTIVE', 95000.00, '2024-03-22', '2029-03-22'),
(14, '5512000011112222', '黃淑惠', 'BLOCKED', 70000.00, '2024-04-05', '2029-04-05'),
(15, '4024111199990000', '蔡宗翰', 'ACTIVE', 140000.00, '2024-05-18', '2029-05-18');

-- Insert 20 Merchants
INSERT INTO merchants (id, name, category, location, risk_level) VALUES
(1, '全聯福利中心', 'SUPERMARKET', 'TW', 'LOW'),
(2, '家樂福', 'SUPERMARKET', 'TW', 'LOW'),
(3, '誠品書店', 'BOOKSTORE', 'TW', 'LOW'),
(4, '星巴克咖啡', 'RESTAURANT', 'TW', 'LOW'),
(5, '麥當勞', 'RESTAURANT', 'TW', 'LOW'),
(6, 'UNIQLO', 'CLOTHING', 'TW', 'LOW'),
(7, 'ZARA', 'CLOTHING', 'TW', 'LOW'),
(8, '屈臣氏', 'PHARMACY', 'TW', 'LOW'),
(9, '康是美', 'PHARMACY', 'TW', 'LOW'),
(10, '中油加油站', 'GAS_STATION', 'TW', 'LOW'),
(11, 'Amazon.com', 'ONLINE_SHOPPING', 'US', 'MEDIUM'),
(12, 'eBay', 'ONLINE_SHOPPING', 'US', 'MEDIUM'),
(13, 'Booking.com', 'TRAVEL', 'NL', 'MEDIUM'),
(14, 'Expedia', 'TRAVEL', 'US', 'MEDIUM'),
(15, 'Apple Store', 'ELECTRONICS', 'US', 'LOW'),
(16, 'Steam', 'GAMING', 'US', 'MEDIUM'),
(17, 'Netflix', 'ENTERTAINMENT', 'US', 'LOW'),
(18, 'Spotify', 'ENTERTAINMENT', 'SE', 'LOW'),
(19, '未知商家-A', 'UNKNOWN', 'CN', 'HIGH'),
(20, '未知商家-B', 'UNKNOWN', 'RU', 'HIGH');

-- Insert 10 additional Merchants
INSERT INTO merchants (id, name, category, location, risk_level) VALUES
(21, '7-ELEVEN', 'CONVENIENCE_STORE', 'TW', 'LOW'),
(22, '全家便利商店', 'CONVENIENCE_STORE', 'TW', 'LOW'),
(23, 'momo購物網', 'ONLINE_SHOPPING', 'TW', 'MEDIUM'),
(24, 'PChome 24h', 'ONLINE_SHOPPING', 'TW', 'MEDIUM'),
(25, '肯德基', 'RESTAURANT', 'TW', 'LOW'),
(26, 'H&M', 'CLOTHING', 'TW', 'LOW'),
(27, 'PlayStation Store', 'GAMING', 'US', 'MEDIUM'),
(28, 'Google Play', 'ONLINE_SHOPPING', 'US', 'MEDIUM'),
(29, '未知商家-C', 'UNKNOWN', 'KP', 'HIGH'),
(30, 'AliExpress', 'ONLINE_SHOPPING', 'CN', 'HIGH');

-- Insert 120 Transactions (spanning last 30 days)
-- Recent transactions (last 7 days)
INSERT INTO transactions (id, card_id, merchant_id, amount, status, transaction_time, description) VALUES
(1, 1, 1, 1250.00, 'APPROVED', datetime('now', '-2 hours'), '台北市'),
(2, 1, 4, 185.00, 'APPROVED', datetime('now', '-3 hours'), '台北市'),
(3, 2, 2, 3420.00, 'APPROVED', datetime('now', '-4 hours'), '新北市'),
(4, 3, 15, 35900.00, 'APPROVED', datetime('now', '-5 hours'), '台北市'),
(5, 4, 5, 299.00, 'APPROVED', datetime('now', '-6 hours'), '桃園市'),
(6, 5, 10, 1500.00, 'APPROVED', datetime('now', '-7 hours'), '台中市'),
(7, 7, 3, 890.00, 'APPROVED', datetime('now', '-8 hours'), '台北市'),
(8, 8, 8, 567.00, 'APPROVED', datetime('now', '-9 hours'), '高雄市'),
(9, 9, 11, 12500.00, 'APPROVED', datetime('now', '-10 hours'), 'US'),
(10, 10, 17, 390.00, 'APPROVED', datetime('now', '-11 hours'), 'US'),

(11, 1, 4, 165.00, 'APPROVED', datetime('now', '-2 day'), '台北市'),
(12, 2, 6, 2890.00, 'APPROVED', datetime('now', '-2 day'), '台北市'),
(13, 3, 7, 4560.00, 'APPROVED', datetime('now', '-2 day'), '台北市'),
(14, 4, 1, 890.00, 'APPROVED', datetime('now', '-2 day'), '桃園市'),
(15, 5, 5, 450.00, 'APPROVED', datetime('now', '-2 day'), '台中市'),
(16, 7, 13, 25000.00, 'APPROVED', datetime('now', '-2 day'), 'NL'),
(17, 8, 9, 678.00, 'APPROVED', datetime('now', '-2 day'), '高雄市'),
(18, 9, 16, 1890.00, 'APPROVED', datetime('now', '-2 day'), 'US'),
(19, 10, 18, 149.00, 'APPROVED', datetime('now', '-2 day'), 'SE'),
(20, 1, 10, 1200.00, 'APPROVED', datetime('now', '-2 day'), '台北市'),

(21, 2, 4, 220.00, 'APPROVED', datetime('now', '-3 day'), '新北市'),
(22, 3, 2, 5670.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),
(23, 4, 8, 1234.00, 'APPROVED', datetime('now', '-3 day'), '桃園市'),
(24, 5, 1, 2100.00, 'APPROVED', datetime('now', '-3 day'), '台中市'),
(25, 7, 15, 42900.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),
(26, 8, 5, 380.00, 'APPROVED', datetime('now', '-3 day'), '高雄市'),
(27, 9, 11, 8900.00, 'APPROVED', datetime('now', '-3 day'), 'US'),
(28, 10, 3, 1560.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),
(29, 1, 19, 45000.00, 'DECLINED', datetime('now', '-3 day'), 'CN'),
(30, 2, 17, 390.00, 'APPROVED', datetime('now', '-3 day'), 'US'),

(31, 3, 4, 195.00, 'APPROVED', datetime('now', '-4 day'), '台北市'),
(32, 4, 6, 3200.00, 'APPROVED', datetime('now', '-4 day'), '桃園市'),
(33, 5, 7, 5890.00, 'APPROVED', datetime('now', '-4 day'), '台中市'),
(34, 7, 10, 1800.00, 'APPROVED', datetime('now', '-4 day'), '台北市'),
(35, 8, 1, 1450.00, 'APPROVED', datetime('now', '-4 day'), '高雄市'),
(36, 9, 14, 18900.00, 'APPROVED', datetime('now', '-4 day'), 'US'),
(37, 10, 9, 890.00, 'APPROVED', datetime('now', '-4 day'), '台北市'),
(38, 1, 5, 320.00, 'APPROVED', datetime('now', '-4 day'), '台北市'),
(39, 2, 8, 1120.00, 'APPROVED', datetime('now', '-4 day'), '新北市'),
(40, 3, 11, 15600.00, 'APPROVED', datetime('now', '-4 day'), 'US'),

(41, 4, 4, 175.00, 'APPROVED', datetime('now', '-5 day'), '桃園市'),
(42, 5, 2, 4320.00, 'APPROVED', datetime('now', '-5 day'), '台中市'),
(43, 7, 3, 2340.00, 'APPROVED', datetime('now', '-5 day'), '台北市'),
(44, 8, 6, 2890.00, 'APPROVED', datetime('now', '-5 day'), '高雄市'),
(45, 9, 15, 38900.00, 'APPROVED', datetime('now', '-5 day'), '台北市'),
(46, 10, 10, 1350.00, 'APPROVED', datetime('now', '-5 day'), '台北市'),
(47, 1, 1, 980.00, 'APPROVED', datetime('now', '-5 day'), '台北市'),
(48, 2, 5, 420.00, 'APPROVED', datetime('now', '-5 day'), '新北市'),
(49, 3, 17, 390.00, 'APPROVED', datetime('now', '-5 day'), 'US'),
(50, 4, 9, 756.00, 'APPROVED', datetime('now', '-5 day'), '桃園市'),

(51, 5, 4, 210.00, 'APPROVED', datetime('now', '-6 day'), '台中市'),
(52, 7, 1, 1890.00, 'APPROVED', datetime('now', '-6 day'), '台北市'),
(53, 8, 8, 1234.00, 'APPROVED', datetime('now', '-6 day'), '高雄市'),
(54, 9, 11, 9800.00, 'APPROVED', datetime('now', '-6 day'), 'US'),
(55, 10, 7, 4560.00, 'APPROVED', datetime('now', '-6 day'), '台北市'),
(56, 1, 20, 78000.00, 'DECLINED', datetime('now', '-6 day'), 'RU'),
(57, 2, 6, 3450.00, 'APPROVED', datetime('now', '-6 day'), '新北市'),
(58, 3, 13, 32000.00, 'APPROVED', datetime('now', '-6 day'), 'NL'),
(59, 4, 5, 380.00, 'APPROVED', datetime('now', '-6 day'), '桃園市'),
(60, 5, 10, 1600.00, 'APPROVED', datetime('now', '-6 day'), '台中市'),

-- Transactions from 7-14 days ago
(61, 7, 4, 185.00, 'APPROVED', datetime('now', '-8 day'), '台北市'),
(62, 8, 2, 3210.00, 'APPROVED', datetime('now', '-8 day'), '高雄市'),
(63, 9, 15, 45900.00, 'APPROVED', datetime('now', '-8 day'), '台北市'),
(64, 10, 1, 1670.00, 'APPROVED', datetime('now', '-8 day'), '台北市'),
(65, 1, 3, 1890.00, 'APPROVED', datetime('now', '-9 day'), '台北市'),
(66, 2, 7, 5670.00, 'APPROVED', datetime('now', '-9 day'), '新北市'),
(67, 3, 11, 18900.00, 'APPROVED', datetime('now', '-9 day'), 'US'),
(68, 4, 8, 890.00, 'APPROVED', datetime('now', '-10 day'), '桃園市'),
(69, 5, 5, 450.00, 'APPROVED', datetime('now', '-10 day'), '台中市'),
(70, 7, 10, 1450.00, 'APPROVED', datetime('now', '-11 day'), '台北市'),

(71, 8, 6, 2890.00, 'APPROVED', datetime('now', '-11 day'), '高雄市'),
(72, 9, 14, 22000.00, 'APPROVED', datetime('now', '-12 day'), 'US'),
(73, 10, 9, 1120.00, 'APPROVED', datetime('now', '-12 day'), '台北市'),
(74, 1, 4, 195.00, 'APPROVED', datetime('now', '-13 day'), '台北市'),
(75, 2, 1, 2340.00, 'APPROVED', datetime('now', '-13 day'), '新北市'),
(76, 3, 17, 390.00, 'APPROVED', datetime('now', '-14 day'), 'US'),
(77, 4, 5, 380.00, 'APPROVED', datetime('now', '-14 day'), '桃園市'),
(78, 5, 2, 4560.00, 'APPROVED', datetime('now', '-14 day'), '台中市'),
(79, 7, 8, 1234.00, 'APPROVED', datetime('now', '-14 day'), '台北市'),
(80, 8, 3, 2100.00, 'APPROVED', datetime('now', '-14 day'), '高雄市'),

-- Transactions from 15-21 days ago
(81, 9, 11, 11200.00, 'APPROVED', datetime('now', '-15 day'), 'US'),
(82, 10, 7, 3890.00, 'APPROVED', datetime('now', '-15 day'), '台北市'),
(83, 1, 10, 1300.00, 'APPROVED', datetime('now', '-16 day'), '台北市'),
(84, 2, 4, 220.00, 'APPROVED', datetime('now', '-16 day'), '新北市'),
(85, 3, 15, 39900.00, 'APPROVED', datetime('now', '-17 day'), '台北市'),
(86, 4, 6, 2670.00, 'APPROVED', datetime('now', '-17 day'), '桃園市'),
(87, 5, 1, 1890.00, 'APPROVED', datetime('now', '-18 day'), '台中市'),
(88, 7, 5, 490.00, 'APPROVED', datetime('now', '-18 day'), '台北市'),
(89, 8, 9, 890.00, 'APPROVED', datetime('now', '-19 day'), '高雄市'),
(90, 9, 13, 28000.00, 'APPROVED', datetime('now', '-19 day'), 'NL'),

(91, 10, 8, 1120.00, 'APPROVED', datetime('now', '-20 day'), '台北市'),
(92, 1, 2, 3450.00, 'APPROVED', datetime('now', '-20 day'), '台北市'),
(93, 2, 17, 390.00, 'APPROVED', datetime('now', '-21 day'), 'US'),
(94, 3, 4, 175.00, 'APPROVED', datetime('now', '-21 day'), '台北市'),
(95, 4, 10, 1550.00, 'APPROVED', datetime('now', '-21 day'), '桃園市'),

-- Transactions from 22-30 days ago
(96, 5, 3, 2340.00, 'APPROVED', datetime('now', '-22 day'), '台中市'),
(97, 7, 7, 4890.00, 'APPROVED', datetime('now', '-23 day'), '台北市'),
(98, 8, 1, 1670.00, 'APPROVED', datetime('now', '-24 day'), '高雄市'),
(99, 9, 11, 13400.00, 'APPROVED', datetime('now', '-25 day'), 'US'),
(100, 10, 6, 3200.00, 'APPROVED', datetime('now', '-26 day'), '台北市'),

(101, 1, 5, 420.00, 'APPROVED', datetime('now', '-27 day'), '台北市'),
(102, 2, 8, 1340.00, 'APPROVED', datetime('now', '-27 day'), '新北市'),
(103, 3, 14, 24000.00, 'APPROVED', datetime('now', '-28 day'), 'US'),
(104, 4, 9, 890.00, 'APPROVED', datetime('now', '-28 day'), '桃園市'),
(105, 5, 4, 195.00, 'APPROVED', datetime('now', '-29 day'), '台中市'),

(106, 7, 10, 1400.00, 'APPROVED', datetime('now', '-29 day'), '台北市'),
(107, 8, 2, 3890.00, 'APPROVED', datetime('now', '-30 day'), '高雄市'),
(108, 9, 15, 41900.00, 'APPROVED', datetime('now', '-30 day'), '台北市'),
(109, 10, 1, 1890.00, 'APPROVED', datetime('now', '-30 day'), '台北市'),
(110, 1, 3, 2100.00, 'APPROVED', datetime('now', '-30 day'), '台北市'),

-- Additional suspicious transactions
(111, 3, 19, 55000.00, 'DECLINED', datetime('now', '-2 day'), 'CN'),
(112, 9, 20, 89000.00, 'DECLINED', datetime('now', '-5 day'), 'RU'),
(113, 1, 11, 23000.00, 'APPROVED', datetime('now', '-1 hours'), 'US'),
(114, 2, 11, 19000.00, 'APPROVED', datetime('now', '-1 hours'), 'US'),
(115, 3, 11, 21000.00, 'APPROVED', datetime('now', '-1 hours'), 'US'),
(116, 7, 16, 2890.00, 'APPROVED', datetime('now', '-3 day'), 'US'),
(117, 8, 18, 149.00, 'APPROVED', datetime('now', '-4 day'), 'SE'),
(118, 9, 12, 16700.00, 'APPROVED', datetime('now', '-7 day'), 'US'),
(119, 10, 13, 35000.00, 'APPROVED', datetime('now', '-10 day'), 'NL'),
(120, 5, 14, 27000.00, 'APPROVED', datetime('now', '-12 day'), 'US');

-- Insert 75 additional Transactions (using the 5 extra cards and 10 extra merchants)
INSERT INTO transactions (id, card_id, merchant_id, amount, status, transaction_time, description) VALUES
(121, 11, 21, 120.00, 'APPROVED', datetime('now', '-12 hours'), '台北市'),
(122, 11, 22, 85.00, 'APPROVED', datetime('now', '-13 hours'), '台北市'),
(123, 12, 23, 3200.00, 'APPROVED', datetime('now', '-14 hours'), 'TW'),
(124, 12, 4, 450.00, 'APPROVED', datetime('now', '-15 hours'), '台北市'),
(125, 13, 25, 320.00, 'APPROVED', datetime('now', '-16 hours'), '新北市'),

(126, 13, 26, 2100.00, 'APPROVED', datetime('now', '-2 day'), '台北市'),
(127, 14, 1, 890.00, 'APPROVED', datetime('now', '-2 day'), '台中市'),
(128, 14, 9, 670.00, 'APPROVED', datetime('now', '-2 day'), '台中市'),
(129, 15, 27, 1590.00, 'APPROVED', datetime('now', '-2 day'), 'US'),
(130, 15, 28, 299.00, 'APPROVED', datetime('now', '-2 day'), 'US'),

-- Frequent-transaction pattern: card 12 makes 6 purchases in one day
(131, 12, 21, 150.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),
(132, 12, 22, 95.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),
(133, 12, 4, 210.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),
(134, 12, 5, 180.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),
(135, 12, 1, 340.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),
(136, 12, 9, 275.00, 'APPROVED', datetime('now', '-3 day'), '台北市'),

-- Duplicate-transaction pattern: same card/merchant/amount twice, same day
(137, 11, 3, 890.00, 'APPROVED', datetime('now', '-4 day'), '台北市'),
(138, 11, 3, 890.00, 'APPROVED', datetime('now', '-4 day'), '台北市'),
(139, 13, 6, 1200.00, 'APPROVED', datetime('now', '-4 day'), '桃園市'),
(140, 14, 7, 3400.00, 'APPROVED', datetime('now', '-4 day'), '台中市'),

(141, 15, 29, 67000.00, 'DECLINED', datetime('now', '-5 day'), 'KP'),
(142, 11, 30, 4200.00, 'APPROVED', datetime('now', '-5 day'), 'CN'),
(143, 12, 8, 560.00, 'APPROVED', datetime('now', '-5 day'), '高雄市'),
(144, 13, 10, 780.00, 'APPROVED', datetime('now', '-5 day'), '台北市'),
(145, 14, 11, 15600.00, 'APPROVED', datetime('now', '-5 day'), 'US'),

(146, 15, 12, 8900.00, 'APPROVED', datetime('now', '-6 day'), 'US'),
(147, 11, 13, 29000.00, 'APPROVED', datetime('now', '-6 day'), 'NL'),
(148, 12, 14, 19800.00, 'APPROVED', datetime('now', '-6 day'), 'US'),
(149, 13, 15, 42000.00, 'APPROVED', datetime('now', '-6 day'), 'US'),
(150, 14, 16, 2100.00, 'APPROVED', datetime('now', '-6 day'), 'US'),

(151, 15, 17, 390.00, 'APPROVED', datetime('now', '-7 day'), 'US'),
(152, 11, 18, 149.00, 'APPROVED', datetime('now', '-7 day'), 'SE'),
(153, 12, 19, 58000.00, 'DECLINED', datetime('now', '-7 day'), 'CN'),
(154, 13, 20, 91000.00, 'DECLINED', datetime('now', '-7 day'), 'RU'),
(155, 14, 2, 2340.00, 'APPROVED', datetime('now', '-7 day'), '台北市'),

(156, 15, 6, 3100.00, 'APPROVED', datetime('now', '-9 day'), '桃園市'),
(157, 11, 7, 4500.00, 'APPROVED', datetime('now', '-9 day'), '台北市'),
(158, 12, 8, 670.00, 'APPROVED', datetime('now', '-9 day'), '高雄市'),
(159, 13, 9, 890.00, 'APPROVED', datetime('now', '-9 day'), '台北市'),
(160, 14, 10, 1120.00, 'APPROVED', datetime('now', '-9 day'), '台北市'),

(161, 15, 21, 210.00, 'APPROVED', datetime('now', '-11 day'), '台北市'),
(162, 11, 22, 180.00, 'APPROVED', datetime('now', '-11 day'), '台北市'),
(163, 12, 23, 2900.00, 'APPROVED', datetime('now', '-11 day'), 'TW'),
(164, 13, 24, 650.00, 'APPROVED', datetime('now', '-11 day'), 'TW'),
(165, 14, 25, 320.00, 'APPROVED', datetime('now', '-11 day'), '台中市'),

(166, 15, 26, 1450.00, 'APPROVED', datetime('now', '-13 day'), '台北市'),
(167, 11, 27, 3200.00, 'APPROVED', datetime('now', '-13 day'), 'US'),
(168, 12, 28, 199.00, 'APPROVED', datetime('now', '-13 day'), 'US'),
(169, 13, 29, 72000.00, 'DECLINED', datetime('now', '-13 day'), 'KP'),
(170, 14, 30, 5600.00, 'APPROVED', datetime('now', '-13 day'), 'CN'),

(171, 15, 1, 980.00, 'APPROVED', datetime('now', '-16 day'), '台北市'),
(172, 11, 4, 220.00, 'APPROVED', datetime('now', '-16 day'), '台北市'),
(173, 12, 5, 450.00, 'APPROVED', datetime('now', '-16 day'), '台北市'),
(174, 13, 6, 3200.00, 'APPROVED', datetime('now', '-16 day'), '桃園市'),
(175, 14, 7, 4560.00, 'APPROVED', datetime('now', '-16 day'), '台中市'),

(176, 15, 8, 670.00, 'APPROVED', datetime('now', '-18 day'), '高雄市'),
(177, 11, 9, 890.00, 'APPROVED', datetime('now', '-18 day'), '台北市'),
(178, 12, 10, 1120.00, 'APPROVED', datetime('now', '-18 day'), '台北市'),
(179, 13, 11, 16700.00, 'APPROVED', datetime('now', '-18 day'), 'US'),
(180, 14, 12, 9800.00, 'APPROVED', datetime('now', '-18 day'), 'US'),

(181, 15, 13, 31000.00, 'APPROVED', datetime('now', '-21 day'), 'NL'),
(182, 11, 14, 21000.00, 'APPROVED', datetime('now', '-21 day'), 'US'),
(183, 12, 15, 45900.00, 'APPROVED', datetime('now', '-21 day'), 'US'),
(184, 13, 16, 2100.00, 'APPROVED', datetime('now', '-21 day'), 'US'),
(185, 14, 17, 390.00, 'APPROVED', datetime('now', '-21 day'), 'US'),

(186, 15, 18, 149.00, 'APPROVED', datetime('now', '-25 day'), 'SE'),
(187, 11, 19, 63000.00, 'DECLINED', datetime('now', '-25 day'), 'CN'),
(188, 12, 20, 85000.00, 'DECLINED', datetime('now', '-25 day'), 'RU'),
(189, 13, 2, 3450.00, 'APPROVED', datetime('now', '-25 day'), '台北市'),
(190, 14, 3, 890.00, 'APPROVED', datetime('now', '-25 day'), '台北市'),

(191, 15, 5, 320.00, 'APPROVED', datetime('now', '-30 day'), '台中市'),
(192, 11, 6, 2890.00, 'APPROVED', datetime('now', '-30 day'), '桃園市'),
(193, 12, 7, 4560.00, 'APPROVED', datetime('now', '-30 day'), '台北市'),
(194, 13, 8, 670.00, 'APPROVED', datetime('now', '-30 day'), '高雄市'),
(195, 14, 9, 890.00, 'APPROVED', datetime('now', '-30 day'), '台北市');

-- Real-time test scenarios for TXNVAL02/TXNVAL03, which query the last
-- 1 hour / 5 minutes relative to sqlite's own "now" - the other
-- "pattern" rows above are days old and will not trigger those two
-- modules once they query the live database instead of using mock data.
INSERT INTO transactions (id, card_id, merchant_id, amount, status, transaction_time, description) VALUES
(196, 3, 21, 250.00, 'APPROVED', datetime('now', '-3 minutes'), '台北市'),
(197, 3, 22, 180.00, 'APPROVED', datetime('now', '-8 minutes'), '台北市'),
(198, 3, 4, 95.00, 'APPROVED', datetime('now', '-15 minutes'), '台北市'),
(199, 3, 5, 320.00, 'APPROVED', datetime('now', '-25 minutes'), '台北市'),
(200, 3, 1, 410.00, 'APPROVED', datetime('now', '-35 minutes'), '台北市'),
(201, 3, 9, 275.00, 'APPROVED', datetime('now', '-45 minutes'), '台北市'),
(202, 13, 6, 1200.00, 'APPROVED', datetime('now', '-2 minutes'), '桃園市'),
(203, 13, 6, 1200.00, 'APPROVED', datetime('now', '-4 minutes'), '桃園市');

-- Insert Alerts for suspicious transactions
INSERT INTO transaction_alerts (id, transaction_id, alert_type, severity, message, status, created_at) VALUES
(1, 29, 'HIGH_AMOUNT', 'HIGH', '異常高額交易：NT$45,000 於未知商家', 'NEW', datetime('now', '-3 day')),
(2, 56, 'HIGH_AMOUNT', 'CRITICAL', '異常高額交易：NT$78,000 於高風險地區', 'NEW', datetime('now', '-6 day')),
(3, 111, 'HIGH_AMOUNT', 'CRITICAL', '異常高額交易：NT$55,000 於高風險商家', 'REVIEWED', datetime('now', '-2 day')),
(4, 112, 'HIGH_AMOUNT', 'CRITICAL', '異常高額交易：NT$89,000 於高風險地區', 'REVIEWED', datetime('now', '-5 day')),
(5, 9, 'HIGH_AMOUNT', 'MEDIUM', '單筆交易金額較高：NT$12,500', 'RESOLVED', datetime('now', '-1 day')),
(6, 25, 'HIGH_AMOUNT', 'MEDIUM', '單筆交易金額較高：NT$42,900', 'RESOLVED', datetime('now', '-3 day')),
(7, 113, 'FREQUENT_TXN', 'MEDIUM', '短時間內多筆海外交易', 'NEW', datetime('now', '-1 day')),
(8, 114, 'FREQUENT_TXN', 'MEDIUM', '短時間內多筆海外交易', 'NEW', datetime('now', '-1 day')),
(9, 115, 'FREQUENT_TXN', 'MEDIUM', '短時間內多筆海外交易', 'NEW', datetime('now', '-1 day')),
(10, 63, 'HIGH_AMOUNT', 'MEDIUM', '單筆交易金額較高：NT$45,900', 'RESOLVED', datetime('now', '-8 day')),

-- Alerts for the 75 additional transactions
(11, 141, 'HIGH_AMOUNT', 'CRITICAL', '異常高額交易：NT$67,000 於未知高風險地區', 'NEW', datetime('now', '-5 day')),
(12, 153, 'HIGH_AMOUNT', 'CRITICAL', '異常高額交易：NT$58,000 於高風險商家', 'NEW', datetime('now', '-7 day')),
(13, 154, 'HIGH_AMOUNT', 'CRITICAL', '異常高額交易：NT$91,000 於高風險地區', 'REVIEWED', datetime('now', '-7 day')),
(14, 169, 'HIGH_AMOUNT', 'CRITICAL', '異常高額交易：NT$72,000 於未知高風險地區', 'NEW', datetime('now', '-13 day')),
(15, 187, 'HIGH_AMOUNT', 'HIGH', '異常高額交易：NT$63,000 於高風險商家', 'REVIEWED', datetime('now', '-25 day')),
(16, 188, 'HIGH_AMOUNT', 'HIGH', '異常高額交易：NT$85,000 於高風險地區', 'RESOLVED', datetime('now', '-25 day')),
(17, 136, 'FREQUENT_TXN', 'MEDIUM', '短時間內同一卡片多筆交易（6筆）', 'NEW', datetime('now', '-3 day')),
(18, 138, 'DUPLICATE_TXN', 'HIGH', '短時間內偵測到相同金額與商店的重複交易', 'NEW', datetime('now', '-4 day')),
(19, 149, 'HIGH_AMOUNT', 'MEDIUM', '單筆交易金額較高：NT$42,000', 'RESOLVED', datetime('now', '-6 day')),
(20, 183, 'HIGH_AMOUNT', 'MEDIUM', '單筆交易金額較高：NT$45,900', 'RESOLVED', datetime('now', '-21 day'));

-- Verify data
SELECT 'Cards' AS TABLE_NAME, COUNT(*) AS COUNT FROM cards
UNION ALL
SELECT 'Merchants', COUNT(*) FROM merchants
UNION ALL
SELECT 'Transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'Alerts', COUNT(*) FROM transaction_alerts;
