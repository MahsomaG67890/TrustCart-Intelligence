CREATE DATABASE IF NOT EXISTS trustcart_stage3 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE trustcart_stage3;
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 25, 2026 at 06:15 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `trustcart_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_action_log`
--

CREATE TABLE `admin_action_log` (
  `action_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `target_type` varchar(20) NOT NULL,
  `target_id` int(11) NOT NULL,
  `action_type` varchar(30) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_action_log`
--


-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--


-- --------------------------------------------------------

--
-- Table structure for table `complaint`
--

CREATE TABLE `complaint` (
  `complaint_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `complaint_type` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `submitted_date` datetime DEFAULT current_timestamp(),
  `status` varchar(30) DEFAULT 'Open',
  `handled_by` int(11) DEFAULT NULL,
  `resolved_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `complaint`
--


-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `user_id` int(11) NOT NULL,
  `shipping_street` varchar(150) DEFAULT NULL,
  `shipping_city` varchar(100) DEFAULT NULL,
  `shipping_district` varchar(100) DEFAULT NULL,
  `shipping_postal_code` varchar(20) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer`
--


-- --------------------------------------------------------

--
-- Table structure for table `customer_order`
--

CREATE TABLE `customer_order` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `order_status` varchar(30) DEFAULT 'Pending',
  `payment_method` varchar(30) DEFAULT NULL,
  `shipping_address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer_order`
--


-- --------------------------------------------------------

--
-- Table structure for table `order_item`
--

CREATE TABLE `order_item` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `status` enum('placed','shipped','canceled') NOT NULL DEFAULT 'placed',
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_item`
--


-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `market_price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `tags` text DEFAULT NULL,
  `listing_date` datetime DEFAULT current_timestamp(),
  `listing_status` varchar(30) DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product`
--


-- --------------------------------------------------------

--
-- Table structure for table `product_image`
--

CREATE TABLE `product_image` (
  `image_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `is_primary` tinyint(1) DEFAULT 0,
  `uploaded_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_image`
--


-- --------------------------------------------------------

--
-- Table structure for table `product_risk_assessment`
--

CREATE TABLE `product_risk_assessment` (
  `assessment_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `risk_score` decimal(5,2) NOT NULL,
  `risk_level` varchar(20) NOT NULL,
  `explanation` text DEFAULT NULL,
  `assessment_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `review_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `review_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `review`
--


-- --------------------------------------------------------

--
-- Table structure for table `seller`
--

CREATE TABLE `seller` (
  `user_id` int(11) NOT NULL,
  `store_name` varchar(150) NOT NULL,
  `store_description` text DEFAULT NULL,
  `business_street` varchar(150) DEFAULT NULL,
  `business_city` varchar(100) DEFAULT NULL,
  `business_postal_code` varchar(20) DEFAULT NULL,
  `verification_status` varchar(30) DEFAULT 'Pending',
  `joined_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seller`
--


-- --------------------------------------------------------

--
-- Table structure for table `seller_order_statistics`
--

CREATE TABLE `seller_order_statistics` (
  `seller_id` int(11) NOT NULL,
  `orders_total` int(11) NOT NULL DEFAULT 0,
  `orders_fulfilled` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seller_order_statistics`
--


-- --------------------------------------------------------

--
-- Table structure for table `seller_reliability`
--

CREATE TABLE `seller_reliability` (
  `reliability_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `reliability_score` decimal(5,2) NOT NULL,
  `reliability_level` varchar(20) DEFAULT NULL,
  `explanation` text DEFAULT NULL,
  `assessment_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone_no` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `role` varchar(20) NOT NULL,
  `registered_date` datetime DEFAULT current_timestamp(),
  `account_status` varchar(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--


--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_action_log`
--
ALTER TABLE `admin_action_log`
  ADD PRIMARY KEY (`action_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `complaint`
--
ALTER TABLE `complaint`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `handled_by` (`handled_by`),
  ADD KEY `fk_complaint_seller` (`seller_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `customer_order`
--
ALTER TABLE `customer_order`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_item`
--
ALTER TABLE `order_item`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `seller_id` (`seller_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `product_image`
--
ALTER TABLE `product_image`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `product_risk_assessment`
--
ALTER TABLE `product_risk_assessment`
  ADD PRIMARY KEY (`assessment_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `seller`
--
ALTER TABLE `seller`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `seller_order_statistics`
--
ALTER TABLE `seller_order_statistics`
  ADD PRIMARY KEY (`seller_id`);

--
-- Indexes for table `seller_reliability`
--
ALTER TABLE `seller_reliability`
  ADD PRIMARY KEY (`reliability_id`),
  ADD KEY `seller_id` (`seller_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_action_log`
--
ALTER TABLE `admin_action_log`
  MODIFY `action_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `complaint`
--
ALTER TABLE `complaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `customer_order`
--
ALTER TABLE `customer_order`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1011;

--
-- AUTO_INCREMENT for table `order_item`
--
ALTER TABLE `order_item`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `product_image`
--
ALTER TABLE `product_image`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `product_risk_assessment`
--
ALTER TABLE `product_risk_assessment`
  MODIFY `assessment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seller_reliability`
--
ALTER TABLE `seller_reliability`
  MODIFY `reliability_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_action_log`
--
ALTER TABLE `admin_action_log`
  ADD CONSTRAINT `admin_action_log_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `complaint`
--
ALTER TABLE `complaint`
  ADD CONSTRAINT `complaint_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `customer` (`user_id`),
  ADD CONSTRAINT `complaint_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  ADD CONSTRAINT `complaint_ibfk_3` FOREIGN KEY (`handled_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_complaint_seller` FOREIGN KEY (`seller_id`) REFERENCES `seller` (`user_id`);

--
-- Constraints for table `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `customer_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `customer_order`
--
ALTER TABLE `customer_order`
  ADD CONSTRAINT `customer_order_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `customer` (`user_id`);

--
-- Constraints for table `order_item`
--
ALTER TABLE `order_item`
  ADD CONSTRAINT `order_item_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `customer_order` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_item_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `seller` (`user_id`),
  ADD CONSTRAINT `product_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`);

--
-- Constraints for table `product_image`
--
ALTER TABLE `product_image`
  ADD CONSTRAINT `product_image_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE CASCADE;

--
-- Constraints for table `product_risk_assessment`
--
ALTER TABLE `product_risk_assessment`
  ADD CONSTRAINT `product_risk_assessment_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE CASCADE;

--
-- Constraints for table `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `review_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `review_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `customer` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `seller`
--
ALTER TABLE `seller`
  ADD CONSTRAINT `seller_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_order_statistics`
--
ALTER TABLE `seller_order_statistics`
  ADD CONSTRAINT `seller_order_statistics_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `seller` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_reliability`
--
ALTER TABLE `seller_reliability`
  ADD CONSTRAINT `seller_reliability_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `seller` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

ALTER TABLE review ADD COLUMN order_item_id INT NULL, ADD FOREIGN KEY (order_item_id) REFERENCES order_item(order_item_id);
ALTER TABLE complaint ADD COLUMN order_id INT NULL, ADD FOREIGN KEY (order_id) REFERENCES customer_order(order_id);
CREATE TABLE saved_item (user_id INT NOT NULL, product_id INT NOT NULL, saved_date DATETIME DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(user_id,product_id), FOREIGN KEY(user_id) REFERENCES customer(user_id), FOREIGN KEY(product_id) REFERENCES product(product_id)) ENGINE=InnoDB;
CREATE TABLE dataset_provenance (entity_type VARCHAR(30), entity_id INT, source_id VARCHAR(100), notes TEXT, PRIMARY KEY(entity_type,entity_id)) ENGINE=InnoDB;
INSERT INTO `category` (`category_id`,`category_name`,`description`) VALUES (1,'Computers & Accessories','Olist category informatica_acessorios');
INSERT INTO `category` (`category_id`,`category_name`,`description`) VALUES (2,'Electronics','Olist category eletronicos');
INSERT INTO `category` (`category_id`,`category_name`,`description`) VALUES (3,'Phones & Accessories','Olist category telefonia');
INSERT INTO `category` (`category_id`,`category_name`,`description`) VALUES (4,'Audio','Olist category audio');
INSERT INTO `category` (`category_id`,`category_name`,`description`) VALUES (5,'Tablets & Printing','Olist category tablets_impressao_imagem');
INSERT INTO `category` (`category_id`,`category_name`,`description`) VALUES (6,'Gaming','Olist category consoles_games');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (1,'Demo','Admin','admin@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','admin','2026-11-25','Active');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (2,'Demo','Seller 2','seller2@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-12-23 20:49:02','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (2,'Tech Store 2','porto alegre','91350','Pending','2017-12-23');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',2,'06e5eefc71ec47ae763c5c6f8db7064f','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (3,'Demo','Seller 3','seller3@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-11-24 23:51:56','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (3,'Tech Store 3','belo horizonte','31140','Pending','2017-11-24');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',3,'080102cd0a76b09e0dcf55fcacc60e05','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (4,'Demo','Seller 4','seller4@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-02-02 17:22:31','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (4,'Tech Store 4','santos','11010','Pending','2017-02-02');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',4,'0db783cfcd3b73998abc6e10e59a102f','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (5,'Demo','Seller 5','seller5@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-08-10 11:56:30','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (5,'Tech Store 5','angra dos reis','23954','Pending','2018-08-10');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',5,'120476eb7a04c149d14772edaf5d9bf2','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (6,'Demo','Seller 6','seller6@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-05-21 18:53:29','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (6,'Tech Store 6','maringa','87050','Pending','2017-05-21');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',6,'128639473a139ac0f3e5f5ade55873a5','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (7,'Demo','Seller 7','seller7@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-06-18 14:47:44','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (7,'Tech Store 7','maringa','87015','Pending','2018-06-18');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',7,'165fc07beebdcb6190fba8a06db2a449','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (8,'Demo','Seller 8','seller8@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-01-02 18:30:12','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (8,'Tech Store 8','sao ludgero','88730','Pending','2018-01-02');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',8,'1b4c3a6f53068f0b6944d2d005c9fc89','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (9,'Demo','Seller 9','seller9@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-03-02 09:35:13','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (9,'Tech Store 9','fazenda rio grande','83830','Pending','2018-03-02');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',9,'1cbd50a8c52e6cf8e315c5709fab386f','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (10,'Demo','Seller 10','seller10@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-08-28 11:26:59','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (10,'Tech Store 10','sao paulo','08250','Pending','2018-08-28');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',10,'2138ccb85b11a4ec1e37afbd1c8eda1f','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (11,'Demo','Seller 11','seller11@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-07-07 18:46:47','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (11,'Tech Store 11','sao paulo','02285','Pending','2018-07-07');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',11,'2e90cb1677d35cfe24eef47d441b7c87','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (12,'Demo','Seller 12','seller12@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-03-22 15:00:34','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (12,'Tech Store 12','campinas','13101','Pending','2018-03-22');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',12,'2eb70248d66e0e3ef83659f71b244378','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (13,'Demo','Seller 13','seller13@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-04-07 11:23:42','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (13,'Tech Store 13','santos','11010','Pending','2017-04-07');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',13,'36a968b544695394e4e9d7572688598f','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (14,'Demo','Seller 14','seller14@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-05-11 14:52:11','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (14,'Tech Store 14','belo horizonte','30220','Pending','2017-05-11');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',14,'403aa86912527d730337ffcb0fb096ab','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (15,'Demo','Seller 15','seller15@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-08-18 12:27:22','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (15,'Tech Store 15','carapicuiba','06341','Pending','2017-08-18');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',15,'43f8c9950d11ecd03a0304a49e010da6','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (16,'Demo','Seller 16','seller16@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-08-07 19:13:51','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (16,'Tech Store 16','sorocaba','18052','Pending','2018-08-07');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',16,'455f46ef09a9e45667e2981df84b5cc2','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (17,'Demo','Seller 17','seller17@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-01-16 14:33:54','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (17,'Tech Store 17','atibaia','12940','Pending','2018-01-16');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',17,'4c60877808f4318ef1107fbeb8f89afa','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (18,'Demo','Seller 18','seller18@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-05-17 08:59:49','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (18,'Tech Store 18','jacarei','12327','Pending','2017-05-17');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',18,'4e922959ae960d389249c378d1c939f5','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (19,'Demo','Seller 19','seller19@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-02-02 11:15:31','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (19,'Tech Store 19','cascavel','85801','Pending','2017-02-02');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',19,'522620dcb18a6b31cd7bdf73665113a9','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (20,'Demo','Seller 20','seller20@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-10-12 18:58:54','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (20,'Tech Store 20','brasilia','72015','Pending','2017-10-12');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',20,'5656537e588803a555b8eb41f07a944b','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (21,'Demo','Seller 21','seller21@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-03-20 20:19:09','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (21,'Tech Store 21','paranavai','87702','Pending','2017-03-20');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',21,'5b33b527da3c5b969cc99dc435cad09a','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (22,'Demo','Seller 22','seller22@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-11-17 21:13:18','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (22,'Tech Store 22','sao jose dos campos','12246','Pending','2017-11-17');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',22,'5b8154610ebb21fb90eb587365e673df','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (23,'Demo','Seller 23','seller23@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2016-10-07 21:19:32','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (23,'Tech Store 23','sao paulo','01309','Pending','2016-10-07');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',23,'5f0057b677eb963672bf05dfa3f16c34','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (24,'Demo','Seller 24','seller24@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-06-22 10:18:32','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (24,'Tech Store 24','novo hamburgo','93542','Pending','2018-06-22');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',24,'612170e34b97004b3ba37eae81836b4c','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (25,'Demo','Seller 25','seller25@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-03-12 12:10:44','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (25,'Tech Store 25','sao paulo','05849','Pending','2017-03-12');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',25,'6560211a19b47992c3666cc44a7e94c0','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (26,'Demo','Seller 26','seller26@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-07-23 17:37:35','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (26,'Tech Store 26','sao paulo','04771','Pending','2017-07-23');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',26,'66e0557ecc2b4dbea057e93f215f68d8','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (27,'Demo','Seller 27','seller27@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-10-09 20:23:03','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (27,'Tech Store 27','sao paulo','01026','Pending','2017-10-09');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',27,'7040e82f899a04d1b434b795a43b4617','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (28,'Demo','Seller 28','seller28@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-02-15 09:14:49','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (28,'Tech Store 28','jacarei','12327','Pending','2017-02-15');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',28,'70a12e78e608ac31179aea7f8422044b','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (29,'Demo','Seller 29','seller29@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-06-05 16:37:47','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (29,'Tech Store 29','sao paulo','01208','Pending','2017-06-05');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',29,'70c4eedec9cb4a85cda2f3f9673557b4','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (30,'Demo','Seller 30','seller30@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-09-16 23:44:56','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (30,'Tech Store 30','videira','89560','Pending','2017-09-16');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',30,'7178f9f4dd81dcef02f62acdf8151e01','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (31,'Demo','Seller 31','seller31@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-09-12 14:27:03','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (31,'Tech Store 31','araguari','38440','Pending','2017-09-12');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',31,'7299e27ed73d2ad986de7f7c77d919fa','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (32,'Demo','Seller 32','seller32@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-02-06 13:09:46','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (32,'Tech Store 32','salvador','41820','Pending','2017-02-06');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',32,'75d34ebb1bd0bd7dde40dd507b8169c3','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (33,'Demo','Seller 33','seller33@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-11-25 15:30:59','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (33,'Tech Store 33','sao paulo','01511','Pending','2017-11-25');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',33,'7d76b645482be4a332374e8223836592','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (34,'Demo','Seller 34','seller34@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2016-10-08 11:47:15','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (34,'Tech Store 34','ribeirao preto','14092','Pending','2016-10-08');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',34,'897060da8b9a21f655304d50fd935913','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (35,'Demo','Seller 35','seller35@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-08-21 13:47:44','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (35,'Tech Store 35','sao jose dos campos','12243','Pending','2017-08-21');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',35,'8b28d096634035667e8263d57ba3368c','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (36,'Demo','Seller 36','seller36@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-01-12 14:05:41','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (36,'Tech Store 36','sao paulo','01212','Pending','2018-01-12');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',36,'8b321bb669392f5163d04c59e235e066','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (37,'Demo','Seller 37','seller37@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-06-24 17:36:05','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (37,'Tech Store 37','sao bernardo do campo','09780','Pending','2018-06-24');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',37,'8d956fec2e4337affcb520f56fd8cbfd','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (38,'Demo','Seller 38','seller38@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-02-22 07:51:44','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (38,'Tech Store 38','sao jose dos campos','12233','Pending','2018-02-22');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',38,'8e6d7754bc7e0f22c96d255ebda59eba','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (39,'Demo','Seller 39','seller39@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-01-18 14:13:04','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (39,'Tech Store 39','sao paulo','03504','Pending','2018-01-18');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',39,'92eb0f42c21942b6552362b9b114707d','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (40,'Demo','Seller 40','seller40@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-08-02 16:56:47','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (40,'Tech Store 40','sao jose dos campos','12230','Pending','2017-08-02');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',40,'9c0e69c7bf2619675bbadf47b43f655a','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (41,'Demo','Seller 41','seller41@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-03-06 14:14:46','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (41,'Tech Store 41','sao paulo','03470','Pending','2017-03-06');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',41,'b2ba3715d723d245138f291a6fe42594','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (42,'Demo','Seller 42','seller42@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-11-26 19:43:27','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (42,'Tech Store 42','pradopolis','14850','Pending','2017-11-26');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',42,'b33e7c55446eabf8fe1a42d037ac7d6d','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (43,'Demo','Seller 43','seller43@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-02-10 17:58:16','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (43,'Tech Store 43','limeira','13481','Pending','2018-02-10');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',43,'b499c00f28f4b7069ff6550af8c1348a','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (44,'Demo','Seller 44','seller44@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-07-07 21:30:58','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (44,'Tech Store 44','sao paulo','01224','Pending','2018-07-07');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',44,'bf00385a5f7fc1ef39a13c2e9ee50a5f','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (45,'Demo','Seller 45','seller45@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-09-01 15:02:34','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (45,'Tech Store 45','ribeirao preto','14050','Pending','2017-09-01');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',45,'cd68562d3f44870c08922d380acae552','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (46,'Demo','Seller 46','seller46@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-04-02 15:25:31','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (46,'Tech Store 46','sao paulo','03006','Pending','2017-04-02');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',46,'ce27a3cc3c8cc1ea79d11e561e9bebb6','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (47,'Demo','Seller 47','seller47@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-03-21 18:26:33','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (47,'Tech Store 47','sao paulo','03437','Pending','2018-03-21');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',47,'d5ba419e26d246a0719437cf37d9b46d','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (48,'Demo','Seller 48','seller48@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-08-06 17:44:32','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (48,'Tech Store 48','rio de janeiro','20770','Pending','2018-08-06');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',48,'d66c11a9572221d92fbb8c4897db5f9b','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (49,'Demo','Seller 49','seller49@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-03-16 13:30:46','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (49,'Tech Store 49','sao paulo','03126','Pending','2017-03-16');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',49,'db4350fd57ae30082dec7acbaacc17f9','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (50,'Demo','Seller 50','seller50@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-04-12 09:47:47','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (50,'Tech Store 50','recife','51250','Pending','2018-04-12');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',50,'de722cd6dad950a92b7d4f82673f8833','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (51,'Demo','Seller 51','seller51@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-05-19 13:00:09','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (51,'Tech Store 51','brejao','55325','Pending','2017-05-19');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',51,'e49c26c3edfa46d227d5121a6b6e4d37','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (52,'Demo','Seller 52','seller52@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-02-21 10:11:39','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (52,'Tech Store 52','jussara','87230','Pending','2018-02-21');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',52,'e8b3a3a38279a82f0e5d006d5e5b7d2c','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (53,'Demo','Seller 53','seller53@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-08-21 22:49:20','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (53,'Tech Store 53','sao paulo','03542','Pending','2017-08-21');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',53,'e9d99831abad74458942f21e16f33f92','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (54,'Demo','Seller 54','seller54@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-11-08 14:05:31','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (54,'Tech Store 54','sao paulo','04160','Pending','2017-11-08');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',54,'ea8482cd71df3c1969d7b9473ff13abc','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (55,'Demo','Seller 55','seller55@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-02-28 12:44:18','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (55,'Tech Store 55','ribeirao preto','14092','Pending','2018-02-28');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',55,'ede0c03645598cdfc63ca8237acbe73d','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (56,'Demo','Seller 56','seller56@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-05-09 17:21:09','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (56,'Tech Store 56','sao paulo','03569','Pending','2017-05-09');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',56,'ef506c96320abeedfb894c34db06f478','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (57,'Demo','Seller 57','seller57@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-02-06 16:10:45','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (57,'Tech Store 57','sao paulo','03564','Pending','2018-02-06');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',57,'f262cbc1c910c83959f849465454ddd3','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (58,'Demo','Seller 58','seller58@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2017-07-04 07:51:47','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (58,'Tech Store 58','belo horizonte','31030','Pending','2017-07-04');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',58,'fc906263ca5083d09dce42fe02247800','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (59,'Demo','Seller 59','seller59@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','seller','2018-02-04 14:43:48','Active');
INSERT INTO `seller` (`user_id`,`store_name`,`business_city`,`business_postal_code`,`verification_status`,`joined_date`) VALUES (59,'Tech Store 59','guarulhos','07032','Pending','2018-02-04');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('seller',59,'fcb5ace8bcc92f75707dc0f01a27d269','City and postal prefix Olist; name, account, verification synthetic; joined date proxy first sampled purchase');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (60,'Demo','Customer 60','customer60@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-06-02 21:39:00','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (60,'salvador','BA','40255');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',60,'007e99fec9d53dfa4e5d8be9c2b36ca7','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (61,'Demo','Customer 61','customer61@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-03 09:05:17','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (61,'paulinia','SP','13141');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',61,'00c7c6f2aaf86b1a5a386b103b67b218','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (62,'Demo','Customer 62','customer62@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-05-01 11:57:05','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (62,'salvador','BA','41338');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',62,'03c3fccf8214a32cb024281191b454c0','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (63,'Demo','Customer 63','customer63@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-21 22:49:20','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (63,'fortaleza','CE','60530');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',63,'051eca5824715d378df187a46e1005e5','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (64,'Demo','Customer 64','customer64@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-07-01 20:21:03','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (64,'hortolandia','SP','13184');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',64,'05428560b11124d146bc86a2c4d5bf35','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (65,'Demo','Customer 65','customer65@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-22 18:01:39','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (65,'teresina','PI','64067');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',65,'07c6c779d8f31383069ab5ce41392b19','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (66,'Demo','Customer 66','customer66@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-04 17:46:25','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (66,'sao paulo','SP','04205');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',66,'0a000341124b520e8aee66df1f6dadc1','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (67,'Demo','Customer 67','customer67@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-06-23 18:59:11','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (67,'sao gabriel do oeste','MS','79490');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',67,'0ac3d2e75de7f6c5c7db97c7ff7bda95','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (68,'Demo','Customer 68','customer68@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-02 09:35:13','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (68,'lambari','MG','37480');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',68,'0ad854ccd5f47d7c60dc5f0312901d6d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (69,'Demo','Customer 69','customer69@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-02 18:47:09','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (69,'rio de janeiro','RJ','22231');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',69,'0c7ae540b88a62ff59ef9d1602317254','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (70,'Demo','Customer 70','customer70@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-08 14:05:31','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (70,'belo horizonte','MG','30170');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',70,'0c7c2c788608c5da62c9d1d0cfd7580e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (71,'Demo','Customer 71','customer71@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-06 17:44:32','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (71,'sao paulo','SP','04514');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',71,'0e27a2aeccb3a049d9d3acf1b9561fc3','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (72,'Demo','Customer 72','customer72@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-25 00:15:22','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (72,'manaus','AM','69005');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',72,'0e4c745efdd0bf2b7dc380ef27da4844','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (73,'Demo','Customer 73','customer73@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-21 18:53:29','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (73,'sao mateus','ES','29930');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',73,'0e6a8b0d47f31247f623b6a5e2a95236','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (74,'Demo','Customer 74','customer74@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-10 11:56:30','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (74,'sao paulo','SP','01503');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',74,'0e97ad6542c12412f0324dd07cb0daed','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (75,'Demo','Customer 75','customer75@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-07 11:44:41','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (75,'rio de janeiro','RJ','20771');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',75,'0f9863eaf7169595f5a7699580ea5695','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (76,'Demo','Customer 76','customer76@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-07-15 11:28:15','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (76,'rio de janeiro','RJ','20520');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',76,'116a414505bdc6407434a0ed928a47ad','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (77,'Demo','Customer 77','customer77@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-04-17 11:39:59','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (77,'natal','RN','59064');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',77,'12774bb90c671b3fcd38673b4f518963','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (78,'Demo','Customer 78','customer78@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-12-19 20:35:32','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (78,'santo andre','SP','09134');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',78,'12d5fe2dff8194a6c4b9320fac65c9a3','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (79,'Demo','Customer 79','customer79@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-22 13:48:16','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (79,'limeira','SP','13486');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',79,'13f30abef33f943d65cd7107be8d17a2','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (80,'Demo','Customer 80','customer80@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-07 13:58:35','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (80,'santo antonio de padua','RJ','28470');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',80,'14221eca1803e8feece63e0b10c6bee5','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (81,'Demo','Customer 81','customer81@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-19 13:00:09','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (81,'bom despacho','MG','35600');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',81,'16ed9e72e4d0ee2e1d537843b015d44d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (82,'Demo','Customer 82','customer82@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-12-23 20:49:02','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (82,'vera cruz','BA','44470');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',82,'170c146979f65f866aaf118ad91d8d5d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (83,'Demo','Customer 83','customer83@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-27 11:33:36','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (83,'vitoria de santo antao','PE','55608');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',83,'1c6a3211e5215fb2cbc2f392b76fb37b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (84,'Demo','Customer 84','customer84@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-31 17:36:48','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (84,'rio de janeiro','RJ','22011');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',84,'1ef032b4ed8ab648ae7f436aa2c3216d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (85,'Demo','Customer 85','customer85@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-08 10:25:55','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (85,'brasilia','DF','71691');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',85,'1f543da240d9e98a776df1a9b93fb0cc','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (86,'Demo','Customer 86','customer86@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-23 13:39:37','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (86,'floriano','PI','64808');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',86,'2007223e672598a56eef0066fd02531c','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (87,'Demo','Customer 87','customer87@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-02 11:15:31','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (87,'manaus','AM','69033');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',87,'2009e285643a9f9aaa39ab0b1a680882','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (88,'Demo','Customer 88','customer88@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-27 17:11:10','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (88,'sao paulo','SP','03213');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',88,'2741ad6328c6501b09950d15a0590167','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (89,'Demo','Customer 89','customer89@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-10 11:48:43','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (89,'campos dos goytacazes','RJ','28035');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',89,'288456cc4ddbce6d17383ab66199b78a','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (90,'Demo','Customer 90','customer90@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-03 18:23:39','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (90,'rio fortuna','SC','88760');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',90,'28e8368c2fc3fe3745b999054ec07212','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (91,'Demo','Customer 91','customer91@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-24 15:43:48','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (91,'sao caetano do sul','SP','09580');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',91,'2ce148b3f9b7dc18d6dcf55b2cd603fa','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (92,'Demo','Customer 92','customer92@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-06-24 17:36:05','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (92,'mirinzal','MA','65265');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',92,'2d7f2548519dc39706061705dfefff51','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (93,'Demo','Customer 93','customer93@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-14 12:23:07','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (93,'cachoeirinha','RS','94950');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',93,'2e661a1348e46a3a18291240f6e1fa8e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (94,'Demo','Customer 94','customer94@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-07-01 13:19:06','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (94,'santo andre','SP','09030');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',94,'30fbea743f55c0f1d3090e9774a3d6ca','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (95,'Demo','Customer 95','customer95@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-21 16:32:51','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (95,'sao sebastiao do paraiso','MG','37950');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',95,'338a88863afef428379f400aaf88ebb0','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (96,'Demo','Customer 96','customer96@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-21 14:45:12','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (96,'cajati','SP','11950');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',96,'3396c96cac1da6e13602290f5a4b09e5','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (97,'Demo','Customer 97','customer97@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-01 22:46:34','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (97,'japeri','RJ','26470');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',97,'34c059ffa44982e5208d2ced3c986b51','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (98,'Demo','Customer 98','customer98@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-07 21:54:39','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (98,'recife','PE','51280');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',98,'3537e21321dd0d2017d3a536dd8fe74d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (99,'Demo','Customer 99','customer99@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-11 13:38:23','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (99,'maua','SP','09311');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',99,'357021c0b7dd2932d05c91cd16426909','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (100,'Demo','Customer 100','customer100@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-12-28 09:35:58','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (100,'rio de janeiro','RJ','22230');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',100,'363c2e47fb53ec36998ad4b232a12952','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (101,'Demo','Customer 101','customer101@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-06 16:10:45','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (101,'ituverava','SP','14500');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',101,'390f2e0fd81bd989f2796daaece90704','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (102,'Demo','Customer 102','customer102@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-06-18 14:47:44','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (102,'holambra','SP','13825');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',102,'391baa351044046801590fb340cdc2d2','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (103,'Demo','Customer 103','customer103@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-15 08:14:40','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (103,'petropolis','RJ','25675');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',103,'395c44bf285c05b0139dc04884c393e9','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (104,'Demo','Customer 104','customer104@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-07 21:26:48','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (104,'curitiba','PR','81530');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',104,'39df07b7dfdde505726e222f8c91d867','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (105,'Demo','Customer 105','customer105@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2016-10-08 11:47:15','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (105,'rinopolis','SP','17740');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',105,'39f51cf31b3d2266b99005da1b5d5b79','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (106,'Demo','Customer 106','customer106@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-15 09:14:49','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (106,'capinopolis','MG','38360');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',106,'3b97b8e5873284156a95b6b8d11a9999','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (107,'Demo','Customer 107','customer107@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-11 14:52:11','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (107,'cariacica','ES','29146');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',107,'3e6ed5c2c1fc1db541037c7d9577d675','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (108,'Demo','Customer 108','customer108@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-24 21:36:12','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (108,'maceio','AL','57010');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',108,'404563b19eb7787cb7a8e07e853f7250','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (109,'Demo','Customer 109','customer109@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-09-12 14:27:03','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (109,'sao paulo','SP','02730');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',109,'413f7e58270a32396af030a075b924be','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (110,'Demo','Customer 110','customer110@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-07-02 13:58:59','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (110,'novo hamburgo','RS','93310');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',110,'42bb82a17b70bebcc6090d38d894ea3f','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (111,'Demo','Customer 111','customer111@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-20 20:19:09','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (111,'espigao do oeste','RO','76974');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',111,'4308615296cf4ca17defd8b0d59287d8','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (112,'Demo','Customer 112','customer112@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-23 00:08:56','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (112,'rio de janeiro','RJ','21351');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',112,'43a917e7a3082490cfb087d219d8a330','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (113,'Demo','Customer 113','customer113@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-28 11:26:59','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (113,'sao paulo','SP','08210');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',113,'43a9b97803084721b53b240506f2e52d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (114,'Demo','Customer 114','customer114@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-06 14:14:46','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (114,'piracicaba','SP','13405');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',114,'43bc321fea1ef708749dd8349c5c081e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (115,'Demo','Customer 115','customer115@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-21 10:59:48','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (115,'campo limpo paulista','SP','13232');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',115,'442c2a88842315cb04a3d46658371689','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (116,'Demo','Customer 116','customer116@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-09-28 08:54:38','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (116,'sao paulo','SP','02612');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',116,'4634034cc175c08895674b66ee1e5a36','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (117,'Demo','Customer 117','customer117@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-30 17:31:30','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (117,'sao caetano do sul','SP','09560');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',117,'4d1a0b50db4696068aa1ce1e933c22a2','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (118,'Demo','Customer 118','customer118@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-02 15:25:31','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (118,'belem','PA','66085');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',118,'4d31a630dc3cd14ed82fe2930834841b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (119,'Demo','Customer 119','customer119@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-17 13:00:16','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (119,'sao bernardo do campo','SP','09661');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',119,'4e0124b873e33a0564660f4a619d9b52','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (120,'Demo','Customer 120','customer120@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-04-26 08:50:19','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (120,'maceio','AL','57046');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',120,'4e64b967799cd7d6db22d2895b3bbc4f','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (121,'Demo','Customer 121','customer121@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-09 09:45:41','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (121,'serra','ES','29160');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',121,'4f6d55f91cc55993f83d3f289af748ff','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (122,'Demo','Customer 122','customer122@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-28 02:46:13','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (122,'americo brasiliense','SP','14820');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',122,'4ffd321d13d0deb41947ce6d939c8e10','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (123,'Demo','Customer 123','customer123@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-04 14:43:48','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (123,'parnamirim','RN','59151');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',123,'508510144b3fa2c6615639d97f86db55','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (124,'Demo','Customer 124','customer124@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-15 17:13:22','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (124,'volta redonda','RJ','27260');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',124,'51659c9420d923bc476f86828be8d7b5','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (125,'Demo','Customer 125','customer125@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-18 14:13:04','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (125,'montividiu do norte','GO','76465');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',125,'53031c006554e1e156ceada9024bba5b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (126,'Demo','Customer 126','customer126@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-23 22:24:09','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (126,'cuiaba','MT','78076');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',126,'53202144475d0cf804633433eb184c46','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (127,'Demo','Customer 127','customer127@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-09-20 10:26:07','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (127,'jatai','GO','75806');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',127,'5435eb14eff6770bf45a7fcecc5c8566','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (128,'Demo','Customer 128','customer128@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-14 07:42:55','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (128,'serra','ES','29165');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',128,'54642ea10048a6edef2db04a848004d4','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (129,'Demo','Customer 129','customer129@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-28 12:44:18','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (129,'nova luzitania','SP','15340');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',129,'55439d42edb27419fd91de6c518aa06c','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (130,'Demo','Customer 130','customer130@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-15 22:15:13','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (130,'cocal','PI','64235');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',130,'5589c868b8dd0d470ed657410b55a8f9','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (131,'Demo','Customer 131','customer131@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-18 13:10:48','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (131,'lajeado','RS','95900');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',131,'568c55c132a5bd410113f0ce45225353','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (132,'Demo','Customer 132','customer132@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-06-25 08:27:21','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (132,'florai','PR','87185');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',132,'58cc4d3f5e77f3ea1a9f93f1f751fac0','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (133,'Demo','Customer 133','customer133@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-07 12:35:29','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (133,'vespasiano','MG','33200');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',133,'5dff5fe82f3bfdc45f07589a4f73bb3e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (134,'Demo','Customer 134','customer134@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-01 21:10:08','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (134,'formosa','GO','73808');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',134,'5fdc897ca5f1dfbeecfb4f55ceccd011','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (135,'Demo','Customer 135','customer135@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-07-04 07:51:47','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (135,'girau do ponciano','AL','57360');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',135,'61ad1278123a413c2c6ae2500d453a10','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (136,'Demo','Customer 136','customer136@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-22 07:51:44','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (136,'sao mateus','ES','29930');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',136,'62f7542360ee7d4be52633831421ca1a','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (137,'Demo','Customer 137','customer137@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-07-07 18:46:47','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (137,'ilheus','BA','45656');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',137,'65b61ecf5364db9f364ce0140d45fd94','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (138,'Demo','Customer 138','customer138@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-12-06 17:42:49','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (138,'niteroi','RJ','24210');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',138,'66dc7ddbac62bcf0886576a7d05f9606','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (139,'Demo','Customer 139','customer139@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-04-26 14:44:51','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (139,'uberaba','MG','38010');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',139,'69e05d6d27a24b903033ec4f28aa6be8','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (140,'Demo','Customer 140','customer140@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-12 18:58:54','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (140,'sao paulo','SP','05047');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',140,'6b5be9dabda2ee2527fceadab6d72fba','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (141,'Demo','Customer 141','customer141@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-04-27 16:14:55','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (141,'sao goncalo','RJ','24745');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',141,'6b721e99c84ff5d73347383eee0dbafe','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (142,'Demo','Customer 142','customer142@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-25 16:44:23','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (142,'salvador','BA','40060');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',142,'6c5a55062c58e82b90671a05b892ca4e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (143,'Demo','Customer 143','customer143@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-05-03 17:37:49','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (143,'carapicuiba','SP','06355');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',143,'6c6e0770deb19fabc54d902741d13d76','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (144,'Demo','Customer 144','customer144@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-07 11:31:06','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (144,'rio de janeiro','RJ','22451');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',144,'6f085f0dee869d8d50afb553a178dbdc','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (145,'Demo','Customer 145','customer145@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-21 19:35:45','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (145,'tabapua','SP','15880');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',145,'739a14488c57aa6fce0cf4d30a0c364d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (146,'Demo','Customer 146','customer146@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-05-28 11:35:37','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (146,'lavras','MG','37200');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',146,'7558e6beb7efdd069ac43b97f4f8e67d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (147,'Demo','Customer 147','customer147@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-11 16:46:17','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (147,'senador canedo','GO','75250');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',147,'790de1ff689b80e2cbd3b7dd5e8730f4','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (148,'Demo','Customer 148','customer148@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-12-29 16:26:05','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (148,'sao paulo','SP','04570');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',148,'7b19c17065aacdf8c4f42645bb32c8c5','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (149,'Demo','Customer 149','customer149@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-06 13:09:46','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (149,'videira','SC','89560');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',149,'7c90e33e5d5f35063ed43b54a5957cdb','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (150,'Demo','Customer 150','customer150@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-04 06:25:31','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (150,'joao pessoa','PB','58043');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',150,'7cf4a335251640a443891c9e2b332ff4','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (151,'Demo','Customer 151','customer151@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-09 17:21:09','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (151,'porto alegre','RS','90420');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',151,'7dd0db78c015461ce1f44b90b04fa969','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (152,'Demo','Customer 152','customer152@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-12 12:10:44','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (152,'linhares','ES','29900');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',152,'80828141e564cd43c7278737dbb337f4','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (153,'Demo','Customer 153','customer153@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-06 13:33:16','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (153,'nova era','MG','35920');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',153,'81396cde975bc2d2d859247510aa71e0','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (154,'Demo','Customer 154','customer154@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-02 11:58:17','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (154,'bom jesus do galho','MG','35340');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',154,'83353be61700ed54d5e9d1b3f0dbc4b8','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (155,'Demo','Customer 155','customer155@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-06-05 16:37:47','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (155,'assis','SP','19815');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',155,'83e1ca0c7de01b17939ac6af462892db','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (156,'Demo','Customer 156','customer156@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-21 18:26:33','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (156,'goiania','GO','74265');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',156,'8512e3ca55e22431ebc529ee0dda929b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (157,'Demo','Customer 157','customer157@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-06-14 11:35:38','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (157,'rio de janeiro','RJ','22050');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',157,'85ae2de087457515b13ff3c7c21940f5','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (158,'Demo','Customer 158','customer158@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-31 13:17:19','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (158,'fortaleza','CE','60822');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',158,'85ed9975a964046c663872ddddf775ee','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (159,'Demo','Customer 159','customer159@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-07 07:02:23','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (159,'sao paulo','SP','04278');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',159,'87cce80a2b8cb524f7ff411bdc22e2b4','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (160,'Demo','Customer 160','customer160@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-06 12:35:55','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (160,'suzano','SP','08673');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',160,'8865587ec1e1d38bf28416be175f300c','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (161,'Demo','Customer 161','customer161@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-05-18 18:35:01','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (161,'maua','SP','09370');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',161,'89c46cb52627885f021d66d9af2b46fb','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (162,'Demo','Customer 162','customer162@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-28 12:25:19','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (162,'nova odessa','SP','13380');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',162,'8a2e7ef9053dea531e4dc76bd6d853e6','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (163,'Demo','Customer 163','customer163@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-31 19:27:25','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (163,'brasilia','DF','71572');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',163,'8dc575d88d1a84663a281b0acd9dd168','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (164,'Demo','Customer 164','customer164@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-02 12:06:25','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (164,'uberlandia','MG','38400');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',164,'8df193dab10301e074e1c586c929a89e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (165,'Demo','Customer 165','customer165@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-27 15:33:47','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (165,'florianopolis','SC','88040');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',165,'8eb15ee1040f1c807ba88990089004ad','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (166,'Demo','Customer 166','customer166@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-06-22 11:58:33','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (166,'serra','ES','29166');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',166,'911420c471628353e4666a65eac5f0b7','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (167,'Demo','Customer 167','customer167@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-19 16:38:00','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (167,'rio de janeiro','RJ','22631');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',167,'91afedb8e47673f4190946478dcb74c2','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (168,'Demo','Customer 168','customer168@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-11 09:48:14','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (168,'nova andradina','MS','79750');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',168,'91d550a87b17a1b1e35fcc00afa8a940','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (169,'Demo','Customer 169','customer169@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-23 15:11:04','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (169,'rio de janeiro','RJ','21655');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',169,'92f5a8e2f0279dae4618a7a9dda38875','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (170,'Demo','Customer 170','customer170@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-25 21:57:31','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (170,'imperatriz','MA','65916');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',170,'9339fff4d569ea2da62a6a373f68c5a8','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (171,'Demo','Customer 171','customer171@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-20 17:58:10','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (171,'rio de janeiro','RJ','22041');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',171,'952f08bb404a353d1dadda259fd0b8c4','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (172,'Demo','Customer 172','customer172@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-20 21:54:03','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (172,'garibaldi','RS','95720');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',172,'95392238094a3a79b527b5f760130af9','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (173,'Demo','Customer 173','customer173@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-25 18:54:34','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (173,'pojuca','BA','48120');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',173,'96d454cad1c78eabe836db588844f533','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (174,'Demo','Customer 174','customer174@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-22 15:00:34','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (174,'itabuna','BA','45600');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',174,'986c90c93b95ce4d823f9396c9a25751','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (175,'Demo','Customer 175','customer175@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-16 13:30:46','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (175,'anapolis','GO','75145');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',175,'98879612677b8300006561d29870872c','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (176,'Demo','Customer 176','customer176@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-09-16 23:44:56','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (176,'fazenda rio grande','PR','83820');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',176,'9c358be1d13efdf63bdffaad35834115','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (177,'Demo','Customer 177','customer177@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-27 19:33:53','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (177,'santa cruz do prata','MG','37815');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',177,'9e6f48cff45a901d5e9c5ae4c9127456','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (178,'Demo','Customer 178','customer178@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-07-07 21:30:58','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (178,'guarulhos','SP','07032');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',178,'a1ebc1341c41be7604527a96353f2700','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (179,'Demo','Customer 179','customer179@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-14 11:03:38','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (179,'guaruja','SP','11420');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',179,'a2e7a6334a810ef473f4310d4309b74e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (180,'Demo','Customer 180','customer180@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-13 13:35:49','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (180,'ribeirao do sul','SP','19930');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',180,'a3df28f0215cc96363ccc1273d27f880','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (181,'Demo','Customer 181','customer181@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-20 20:29:08','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (181,'vitoria','ES','29090');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',181,'a4e394f0af5d9354ae5618c0507b7bb6','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (182,'Demo','Customer 182','customer182@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2016-10-07 21:19:32','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (182,'rio de janeiro','RJ','21610');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',182,'a6070315382f5f1e536be705f64ab209','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (183,'Demo','Customer 183','customer183@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-28 14:25:44','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (183,'sao roque','SP','18133');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',183,'a6a1db09b78026c1162e1b0086e55f33','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (184,'Demo','Customer 184','customer184@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-14 09:39:16','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (184,'jaboatao dos guararapes','PE','54400');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',184,'a6a7027e587c3971f7a7dafa9d91d505','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (185,'Demo','Customer 185','customer185@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-16 22:02:40','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (185,'curitiba','PR','81330');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',185,'a8d980404042b0e0e8c75c965f61d036','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (186,'Demo','Customer 186','customer186@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-17 21:13:18','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (186,'caraguatatuba','SP','11671');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',186,'aa2e9d6a786f96aaab74743384293503','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (187,'Demo','Customer 187','customer187@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-03 11:07:25','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (187,'anapolis','GO','75064');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',187,'aa4e13fb69ce0c9e456d9f6bb47d46db','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (188,'Demo','Customer 188','customer188@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-19 15:13:10','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (188,'serrinha','BA','48700');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',188,'ab990ef1c4e2bd1d627000a5bd51ab05','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (189,'Demo','Customer 189','customer189@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-25 14:50:14','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (189,'brasilia','DF','72015');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',189,'ae341c5b6723efe9e02c3b351028b644','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (190,'Demo','Customer 190','customer190@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-12-17 12:38:21','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (190,'itapipoca','CE','62500');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',190,'b33eef73393ea7936a041fa33f5d643c','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (191,'Demo','Customer 191','customer191@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-03 13:08:06','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (191,'sao goncalo','RJ','24440');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',191,'b4c4291f7c8e0d11b046622458f34b08','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (192,'Demo','Customer 192','customer192@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-29 21:39:33','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (192,'santana de parnaiba','SP','06533');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',192,'b566df205f7a47c71d281f90e365b938','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (193,'Demo','Customer 193','customer193@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-09 19:38:30','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (193,'rio de janeiro','RJ','23560');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',193,'b687d0423417fa7cae8400313551240d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (194,'Demo','Customer 194','customer194@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-20 10:39:34','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (194,'sao paulo','SP','08452');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',194,'b73c33bd51d10d28fb1292c899b9dc8e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (195,'Demo','Customer 195','customer195@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-12 14:05:41','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (195,'mariana','MG','35420');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',195,'b7914f4692aa83f8c4cce8ed7a957634','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (196,'Demo','Customer 196','customer196@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-28 16:14:15','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (196,'itapecerica da serra','SP','06855');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',196,'ba80b3552fb59d460924a18437a9061f','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (197,'Demo','Customer 197','customer197@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-13 22:28:21','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (197,'rio de janeiro','RJ','20550');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',197,'bb465058eeef2697a5f4a9534e3750e6','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (198,'Demo','Customer 198','customer198@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-07-19 12:44:59','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (198,'belo horizonte','MG','30380');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',198,'bca042dd52272f582872f0ab66cf2afc','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (199,'Demo','Customer 199','customer199@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-17 08:59:49','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (199,'feira de santana','BA','44002');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',199,'bcfe21a120bbae5d45cf229b1329b5ec','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (200,'Demo','Customer 200','customer200@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-12 21:45:28','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (200,'bastos','SP','17690');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',200,'bd21daf97509b971af130a009b9d034e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (201,'Demo','Customer 201','customer201@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-05-06 17:48:17','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (201,'sao paulo','SP','05787');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',201,'bd3bd5c7496111bd76518b9c9868e462','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (202,'Demo','Customer 202','customer202@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-21 01:34:55','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (202,'sao paulo','SP','05415');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',202,'bf53f71bb6e3fde0e61423521bcdf106','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (203,'Demo','Customer 203','customer203@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-04-12 09:47:47','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (203,'sao pedro da aldeia','RJ','28941');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',203,'c1254dd182176b5a248a2ef49537d3d3','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (204,'Demo','Customer 204','customer204@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-26 19:43:27','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (204,'sao paulo','SP','02540');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',204,'c13fb77725debf9be5e88e59125fbb0f','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (205,'Demo','Customer 205','customer205@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-09-01 15:02:34','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (205,'sao paulo','SP','04840');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',205,'c1b8b898f68a9a9c7df33212d5366469','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (206,'Demo','Customer 206','customer206@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-18 12:27:22','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (206,'urupes','SP','15850');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',206,'c49fea04c1fb3dbf6e5e35226b5efcf6','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (207,'Demo','Customer 207','customer207@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-26 15:14:16','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (207,'contagem','MG','32040');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',207,'c4bc7e3472ec59cc181b8441fef3e0c3','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (208,'Demo','Customer 208','customer208@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-31 21:57:06','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (208,'jaguaquara','BA','45345');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',208,'c5784cb43cc7e83346d23ab76f18a09a','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (209,'Demo','Customer 209','customer209@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-11 15:20:50','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (209,'sao paulo','SP','01332');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',209,'c98e02708e14452ffd0cdd16b5842bf4','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (210,'Demo','Customer 210','customer210@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-08 21:03:27','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (210,'sao goncalo','RJ','24461');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',210,'ca1b5f5a57a568920c0353b91f906e0d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (211,'Demo','Customer 211','customer211@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-10 17:58:16','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (211,'campinas','SP','13087');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',211,'cb3e59ee986f4594de1982df4ae214f7','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (212,'Demo','Customer 212','customer212@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-17 15:33:05','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (212,'estrela do indaia','MG','35613');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',212,'cc2e71564f598d61c6eb0596715a83ff','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (213,'Demo','Customer 213','customer213@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-04 22:24:47','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (213,'mesquita','RJ','26554');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',213,'d23a0559b17d49af3cfb63c141bfd08d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (214,'Demo','Customer 214','customer214@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-21 13:47:44','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (214,'juquitiba','SP','06950');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',214,'d240701e28474e8e538c7665b899f3c0','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (215,'Demo','Customer 215','customer215@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-29 21:49:11','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (215,'jundiai','SP','13214');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',215,'d240f92f8e5009140a7f27b72d918eeb','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (216,'Demo','Customer 216','customer216@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-09-06 07:36:35','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (216,'itabira','MG','35900');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',216,'d244114bc82b1db0b226afa94c736914','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (217,'Demo','Customer 217','customer217@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-20 18:03:43','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (217,'teresina','PI','64020');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',217,'d2dacbeeaec5aa8722102ff00b782580','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (218,'Demo','Customer 218','customer218@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-28 12:00:26','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (218,'portao','RS','93180');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',218,'d3253f96461fec2ff7e922549f777abf','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (219,'Demo','Customer 219','customer219@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-09-25 13:01:16','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (219,'sao paulo','SP','01443');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',219,'d47db9098abd035789999ed3185fb607','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (220,'Demo','Customer 220','customer220@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-08 17:41:50','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (220,'cuiaba','MT','78099');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',220,'d4a65aa3f22563ebd6dfa3d71eaf9f3d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (221,'Demo','Customer 221','customer221@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-02 20:04:43','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (221,'rio de janeiro','RJ','20530');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',221,'d52be8e3821283b0592f231cb6285b92','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (222,'Demo','Customer 222','customer222@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-04-26 16:56:49','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (222,'rio de janeiro','RJ','21940');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',222,'d604e7b903305920b8592302dc9a2fd2','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (223,'Demo','Customer 223','customer223@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-05-07 13:19:03','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (223,'sao jose do rio preto','SP','15041');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',223,'d712ad728a3beefc416b69243c3a1ed8','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (224,'Demo','Customer 224','customer224@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-03-26 16:14:38','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (224,'guarulhos','SP','07230');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',224,'d81c95d43b8a1de36c2f0e34508b16b6','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (225,'Demo','Customer 225','customer225@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-21 21:01:41','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (225,'sao paulo','SP','03813');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',225,'d8625017429f160bd561b8a77715ce22','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (226,'Demo','Customer 226','customer226@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-05-02 18:03:13','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (226,'ananindeua','PA','67145');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',226,'d890d1f2c4f7491d86b272dec333120b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (227,'Demo','Customer 227','customer227@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-04-25 07:48:30','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (227,'jaguariuna','SP','13820');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',227,'da2115c0723c07a68e9062f4d5aad9f3','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (228,'Demo','Customer 228','customer228@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-28 00:19:14','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (228,'sao jose dos campos','SP','12216');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',228,'da455231ebafab9b01c0c28d3d637a97','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (229,'Demo','Customer 229','customer229@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-26 14:53:38','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (229,'valenca','BA','45400');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',229,'de8eb4cf6668c16796ddc54b1ba9d7f1','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (230,'Demo','Customer 230','customer230@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-16 07:25:53','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (230,'sao luis','MA','65085');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',230,'deb460805396b2a842889d73a69d3c23','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (231,'Demo','Customer 231','customer231@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-21 10:11:39','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (231,'vitoria','ES','29055');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',231,'e060cc4070c78bb9c40c42771b995c68','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (232,'Demo','Customer 232','customer232@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-29 10:01:03','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (232,'erechim','RS','99713');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',232,'e0953ee955232ed39e102f6b0f138a4e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (233,'Demo','Customer 233','customer233@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-11 13:33:26','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (233,'sao paulo','SP','03947');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',233,'e357a44465bc787540234e05fd9e379d','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (234,'Demo','Customer 234','customer234@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-09 20:23:03','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (234,'salvador','BA','41830');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',234,'e465c6ea4029a5ac79cff9d1d8a73755','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (235,'Demo','Customer 235','customer235@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-23 17:30:06','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (235,'brasilia','DF','70737');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',235,'e4efcc8ddbd88af5d9cc88c4e96b5f48','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (236,'Demo','Customer 236','customer236@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-07 11:23:42','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (236,'rondonopolis','MT','78740');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',236,'e54a73f1dbf67381532d18a017272110','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (237,'Demo','Customer 237','customer237@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-02 18:30:12','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (237,'sao jose do belmonte','PE','56950');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',237,'e573ce303c3f851ea01bb5ee58610e01','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (238,'Demo','Customer 238','customer238@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-07-06 11:33:14','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (238,'sao paulo','SP','03123');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',238,'e6e331b08650558480720c95b2e77a53','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (239,'Demo','Customer 239','customer239@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-07-23 17:37:35','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (239,'guarulhos','SP','07143');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',239,'e7be4b005fa54d1d294039b73a6f2ba2','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (240,'Demo','Customer 240','customer240@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-28 11:44:58','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (240,'sao paulo','SP','03055');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',240,'e86e6dc927774d95e865bd25248372fb','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (241,'Demo','Customer 241','customer241@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-03-30 10:06:16','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (241,'maceio','AL','57030');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',241,'eaa7f09c09e38753fad7facfd20ecb5a','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (242,'Demo','Customer 242','customer242@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-11 12:35:07','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (242,'conceicao do almeida','BA','44540');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',242,'ecaeabaa3109d6a613f300679354d494','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (243,'Demo','Customer 243','customer243@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-08-07 19:13:51','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (243,'fernandopolis','SP','15600');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',243,'ed3f4ba1e8981bd3773207b41a9de82b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (244,'Demo','Customer 244','customer244@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-02-02 17:22:31','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (244,'salvador','BA','41830');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',244,'edde43d7203ce8ef765673aebee3b966','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (245,'Demo','Customer 245','customer245@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-24 23:51:56','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (245,'campos novos','SC','89620');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',245,'f104b5445c31fb5895fac27d95a3293b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (246,'Demo','Customer 246','customer246@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-11 18:11:14','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (246,'serra','ES','29160');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',246,'f1db37fa9a45df4db594466b460e647e','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (247,'Demo','Customer 247','customer247@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-06 18:44:45','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (247,'aparecida de goiania','GO','74954');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',247,'f20a4091c4067e44bbbb9885e0c34dd9','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (248,'Demo','Customer 248','customer248@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-05-16 19:20:50','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (248,'rio de janeiro','RJ','22783');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',248,'f21979943f93df161348fe55047ce42b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (249,'Demo','Customer 249','customer249@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-04 15:38:08','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (249,'teolandia','BA','45465');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',249,'f323f13bb7e95ad8c76e854936a12686','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (250,'Demo','Customer 250','customer250@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-05-22 22:35:09','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (250,'brasilia','DF','72260');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',250,'f37c2634dfc8ac0ce3475d3cfc665b43','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (251,'Demo','Customer 251','customer251@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-12-21 11:27:57','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (251,'sao paulo','SP','08121');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',251,'f5daceec98cca88eaaec8c148a16d726','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (252,'Demo','Customer 252','customer252@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-29 00:01:27','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (252,'santa luzia','MG','33170');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',252,'f67984ebe0a12dbe3346953a5d51883f','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (253,'Demo','Customer 253','customer253@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-01 10:50:27','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (253,'mage','RJ','25938');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',253,'f744e91c00c30f8d6fbf8b82a0903c40','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (254,'Demo','Customer 254','customer254@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-02-21 15:43:09','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (254,'teresina','PI','64018');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',254,'faf42134242dcdc7f0e550debe536547','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (255,'Demo','Customer 255','customer255@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-06-22 10:18:32','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (255,'campinas','SP','13015');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',255,'fb9905dff73be7499c32a25c99961503','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (256,'Demo','Customer 256','customer256@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-08-02 16:56:47','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (256,'campinas','SP','13087');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',256,'fbdfc05b52cec908b4931110f66c0184','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (257,'Demo','Customer 257','customer257@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-10-31 11:15:17','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (257,'sao paulo','SP','05844');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',257,'fcdd6eb28f7ee1db301d1175f0a7b392','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (258,'Demo','Customer 258','customer258@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-11-25 15:30:59','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (258,'guaruja','SP','11435');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',258,'fd9c3aec3b78b92e89a8887c2643e1ea','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (259,'Demo','Customer 259','customer259@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-04-25 09:23:37','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (259,'sao jose','SC','88117');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',259,'fe2218eead180310317b543edf415e2b','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (260,'Demo','Customer 260','customer260@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2017-04-09 13:40:20','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (260,'sao joao del rei','MG','36309');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',260,'fe649b61b14cb640b2a17c9df5cf8766','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `users` (`user_id`,`first_name`,`last_name`,`email`,`password_hash`,`role`,`registered_date`,`account_status`) VALUES (261,'Demo','Customer 261','customer261@trustcart.test','$2y$12$mngnuo1eysAvp9zmo1afVu5T5o49v/.WiycNUUqmHJm2LsVSn3uX2','customer','2018-01-16 14:33:54','Active');
INSERT INTO `customer` (`user_id`,`shipping_city`,`shipping_district`,`shipping_postal_code`) VALUES (261,'santana de parnaiba','SP','06502');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('customer',261,'ff45a8aaeebad334186dbfd659168d65','Olist order customer ID, city/state/postal prefix; name/account synthetic; registration proxy');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (1,19,6,'Gaming item 001','Demonstration listing; exact model and brand unavailable in Olist.',343.4,NULL,10,'2017-02-02 11:15:31','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (1,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',1,'04dc26a02c448f6f2b914f01c2902ebd','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (2,47,1,'Computers & Accessories item 002','Demonstration listing; exact model and brand unavailable in Olist.',105.0,NULL,10,'2018-03-21 18:26:33','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (2,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',2,'06f2166336faca73c644b11eaca22d06','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (3,20,2,'Electronics item 003','Demonstration listing; exact model and brand unavailable in Olist.',19.89,NULL,10,'2017-12-28 09:35:58','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (3,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',3,'08c816d9a716567bf436173ef6f5f12e','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (4,36,6,'Gaming item 004','Demonstration listing; exact model and brand unavailable in Olist.',24.9,NULL,10,'2018-01-12 14:05:41','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (4,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',4,'0a70bfd7366ebae1c146277751691546','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (5,29,1,'Computers & Accessories item 005','Demonstration listing; exact model and brand unavailable in Olist.',239.9,NULL,10,'2017-06-05 16:37:47','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (5,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',5,'0dbda89985ac97cc36d9239d67a1172b','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (6,2,1,'Computers & Accessories item 006','Demonstration listing; exact model and brand unavailable in Olist.',181.01,NULL,10,'2017-12-23 20:49:02','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (6,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',6,'173d5a1b6c4ea4f41aafca840646d240','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (7,55,4,'Audio item 007','Demonstration listing; exact model and brand unavailable in Olist.',22.9,NULL,10,'2018-02-28 12:44:18','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (7,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',7,'1847704440ad3e1d770ff738f5ced023','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (8,35,6,'Gaming item 008','Demonstration listing; exact model and brand unavailable in Olist.',99.9,NULL,10,'2017-08-21 13:47:44','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (8,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',8,'1a46dafd2935eadb540039ce3e8a3d29','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (9,3,1,'Computers & Accessories item 009','Demonstration listing; exact model and brand unavailable in Olist.',39.99,NULL,10,'2017-11-24 23:51:56','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (9,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',9,'1aaf80d4afeb6d8636711e75d02f1a7e','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (10,40,1,'Computers & Accessories item 010','Demonstration listing; exact model and brand unavailable in Olist.',199.5,NULL,10,'2017-08-02 16:56:47','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (10,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',10,'1df69fad86c3fedbddd8b65fe13dc8db','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (11,22,1,'Computers & Accessories item 011','Demonstration listing; exact model and brand unavailable in Olist.',299.99,NULL,10,'2017-11-17 21:13:18','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (11,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',11,'1f975d7b550d3ba8161a3c77a3d800a4','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (12,24,6,'Gaming item 012','Demonstration listing; exact model and brand unavailable in Olist.',298.5,NULL,10,'2018-06-22 10:18:32','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (12,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',12,'22a8168cf1f1c6347da8d29863b7f75e','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (13,24,1,'Computers & Accessories item 013','Demonstration listing; exact model and brand unavailable in Olist.',32.5,NULL,10,'2018-07-01 13:19:06','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (13,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',13,'268feec11ba1349f37164ab1b833aae8','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (14,39,3,'Phones & Accessories item 014','Demonstration listing; exact model and brand unavailable in Olist.',17.99,NULL,10,'2018-01-18 14:13:04','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (14,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',14,'2756f88aa420dd0c5aa25b2db78d4664','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (15,28,2,'Electronics item 015','Demonstration listing; exact model and brand unavailable in Olist.',82.0,NULL,10,'2018-02-14 12:23:07','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (15,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',15,'27b8857ca0d1477e1ad34ffaba0b642c','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (16,26,6,'Gaming item 016','Demonstration listing; exact model and brand unavailable in Olist.',439.0,NULL,10,'2017-07-23 17:37:35','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (16,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',16,'2d4a0901f4f1829bd4f4affbb142ce4b','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (17,4,5,'Tablets & Printing item 017','Demonstration listing; exact model and brand unavailable in Olist.',99.0,NULL,10,'2017-02-02 17:22:31','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (17,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',17,'2eb9b2ef7c1da3c7b99702452ea4729f','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (18,32,3,'Phones & Accessories item 018','Demonstration listing; exact model and brand unavailable in Olist.',399.99,NULL,10,'2017-05-22 22:35:09','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (18,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',18,'2f178dc91b792930e1ff40a77a123506','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (19,46,5,'Tablets & Printing item 019','Demonstration listing; exact model and brand unavailable in Olist.',152.99,NULL,10,'2017-04-02 15:25:31','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (19,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',19,'301b4cdcb73666033d7c96fcb1fc758d','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (20,43,2,'Electronics item 020','Demonstration listing; exact model and brand unavailable in Olist.',59.99,NULL,10,'2018-02-10 17:58:16','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (20,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',20,'336090aa9bdfdc02b01b154b2d0abda2','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (21,54,3,'Phones & Accessories item 021','Demonstration listing; exact model and brand unavailable in Olist.',27.99,NULL,10,'2017-11-08 14:05:31','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (21,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',21,'33f17ed3c6906f7a7ae17a0843536db4','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (22,4,5,'Tablets & Printing item 022','Demonstration listing; exact model and brand unavailable in Olist.',99.0,NULL,10,'2017-02-23 13:39:37','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (22,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',22,'34dabb8af33b3756cf72df05fb327011','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (23,15,6,'Gaming item 023','Demonstration listing; exact model and brand unavailable in Olist.',158.99,NULL,10,'2017-08-18 12:27:22','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (23,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',23,'353453049f39e1273c7e57d80bd4d55b','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (24,18,4,'Audio item 024','Demonstration listing; exact model and brand unavailable in Olist.',98.0,NULL,10,'2017-05-17 08:59:49','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (24,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',24,'3b7929cc079c14493fb6fb3373dbc1e1','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (25,4,5,'Tablets & Printing item 025','Demonstration listing; exact model and brand unavailable in Olist.',109.0,NULL,10,'2017-08-29 00:01:27','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (25,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',25,'3c46d3f68a377931cdadfd72c6158643','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (26,20,2,'Electronics item 026','Demonstration listing; exact model and brand unavailable in Olist.',24.89,NULL,10,'2018-04-17 11:39:59','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (26,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',26,'3e0bf199429e16f10824e5fc7dd33213','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (27,20,4,'Audio item 027','Demonstration listing; exact model and brand unavailable in Olist.',76.89,NULL,10,'2017-10-12 18:58:54','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (27,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',27,'401b5632c06c51319df083f1245a96ca','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (28,10,3,'Phones & Accessories item 028','Demonstration listing; exact model and brand unavailable in Olist.',18.99,NULL,10,'2018-08-28 11:26:59','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (28,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',28,'44c3393093cceb78aa4174c28ec0ee40','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (29,36,2,'Electronics item 029','Demonstration listing; exact model and brand unavailable in Olist.',15.0,NULL,10,'2018-02-07 13:58:35','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (29,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',29,'44fded21627553d1886d459384bbce06','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (30,51,6,'Gaming item 030','Demonstration listing; exact model and brand unavailable in Olist.',118.99,NULL,10,'2017-12-17 12:38:21','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (30,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',30,'4757a525c7f6a182f4c63e23686a092d','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (31,18,4,'Audio item 031','Demonstration listing; exact model and brand unavailable in Olist.',36.0,NULL,10,'2017-12-21 11:27:57','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (31,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',31,'487ff90293c6b5484d060de3fe409557','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (32,56,3,'Phones & Accessories item 032','Demonstration listing; exact model and brand unavailable in Olist.',29.99,NULL,10,'2018-06-23 18:59:11','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (32,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',32,'4e873a046c5134adb52de054a25db91d','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (33,27,4,'Audio item 033','Demonstration listing; exact model and brand unavailable in Olist.',22.9,NULL,10,'2017-10-09 20:23:03','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (33,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',33,'53090d94b00b6613c77382b7f4617d2b','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (34,18,6,'Gaming item 034','Demonstration listing; exact model and brand unavailable in Olist.',107.0,NULL,10,'2018-07-01 20:21:03','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (34,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',34,'59f17be62604541797d4df87ae80cf73','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (35,57,3,'Phones & Accessories item 035','Demonstration listing; exact model and brand unavailable in Olist.',14.99,NULL,10,'2018-02-06 16:10:45','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (35,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',35,'5a09313e3a42d69ab0b9fe5cb5e45341','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (36,8,3,'Phones & Accessories item 036','Demonstration listing; exact model and brand unavailable in Olist.',29.9,NULL,10,'2018-01-02 18:30:12','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (36,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',36,'5b6263339240fc2b980849790e450c70','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (37,45,2,'Electronics item 037','Demonstration listing; exact model and brand unavailable in Olist.',82.5,NULL,10,'2017-09-01 15:02:34','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (37,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',37,'61bb78313bc87f6637f26b39d8008ea7','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (38,23,4,'Audio item 038','Demonstration listing; exact model and brand unavailable in Olist.',132.0,NULL,10,'2016-10-07 21:19:32','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (38,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',38,'636f5be2cd52da4047bb73b7b15329e3','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (39,37,4,'Audio item 039','Demonstration listing; exact model and brand unavailable in Olist.',44.99,NULL,10,'2018-06-24 17:36:05','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (39,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',39,'681ce53bc951dd4db1480c44ae271d00','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (40,4,5,'Tablets & Printing item 040','Demonstration listing; exact model and brand unavailable in Olist.',99.0,NULL,10,'2017-02-02 20:04:43','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (40,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',40,'6bbe55cf8f85c87b6eebb775a53402f4','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (41,6,2,'Electronics item 041','Demonstration listing; exact model and brand unavailable in Olist.',16.9,NULL,10,'2017-11-25 18:54:34','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (41,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',41,'6db9852ed8cb3fe154129a47ca5b0887','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (42,27,4,'Audio item 042','Demonstration listing; exact model and brand unavailable in Olist.',49.9,NULL,10,'2017-12-19 20:35:32','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (42,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',42,'6fab1c39de4cee5cf3a849f7f72cba57','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (43,5,1,'Computers & Accessories item 043','Demonstration listing; exact model and brand unavailable in Olist.',139.9,NULL,10,'2018-08-10 11:56:30','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (43,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',43,'77a76108c16a41f20a2da26c6afdfd4e','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (44,53,1,'Computers & Accessories item 044','Demonstration listing; exact model and brand unavailable in Olist.',44.99,NULL,10,'2017-09-25 13:01:16','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (44,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',44,'780d24bfcf24b143f013354507158385','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (45,16,2,'Electronics item 045','Demonstration listing; exact model and brand unavailable in Olist.',29.9,NULL,10,'2018-08-07 19:13:51','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (45,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',45,'813abede22d2496612b447a3f55f629e','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (46,44,1,'Computers & Accessories item 046','Demonstration listing; exact model and brand unavailable in Olist.',19.9,NULL,10,'2018-07-07 21:30:58','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (46,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',46,'88bffa97ba651ca4ee0710fa7e0e9653','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (47,49,4,'Audio item 047','Demonstration listing; exact model and brand unavailable in Olist.',34.99,NULL,10,'2017-03-16 13:30:46','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (47,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',47,'8dff5399c7a5552ee041c8bb465e5288','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (48,44,3,'Phones & Accessories item 048','Demonstration listing; exact model and brand unavailable in Olist.',15.0,NULL,10,'2018-08-02 12:06:25','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (48,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',48,'91eca57bdc51c30bb4204537e9996058','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (49,53,5,'Tablets & Printing item 049','Demonstration listing; exact model and brand unavailable in Olist.',35.9,NULL,10,'2017-09-06 07:36:35','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (49,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',49,'96dbad46bf454d233b0d2adf108294a1','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (50,33,3,'Phones & Accessories item 050','Demonstration listing; exact model and brand unavailable in Olist.',14.99,NULL,10,'2018-05-07 13:19:03','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (50,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',50,'98e70aafc39bd58a8a9c4f27593831db','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (51,18,6,'Gaming item 051','Demonstration listing; exact model and brand unavailable in Olist.',98.0,NULL,10,'2018-03-13 22:28:21','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (51,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',51,'9b5ac73a8525e3eb6e33e1272d62bea2','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (52,27,4,'Audio item 052','Demonstration listing; exact model and brand unavailable in Olist.',19.9,NULL,10,'2017-10-31 11:15:17','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (52,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',52,'a59fb60fddcc72a9878b7ed5cb69d8e4','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (53,28,4,'Audio item 053','Demonstration listing; exact model and brand unavailable in Olist.',45.0,NULL,10,'2017-02-15 09:14:49','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (53,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',53,'a7aa202585393c58cb1351de084b4dbc','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (54,13,5,'Tablets & Printing item 054','Demonstration listing; exact model and brand unavailable in Olist.',14.9,NULL,10,'2017-04-07 11:23:42','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (54,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',54,'ab0a97f604550b5b5b99180a6dc04461','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (55,52,3,'Phones & Accessories item 055','Demonstration listing; exact model and brand unavailable in Olist.',99.9,NULL,10,'2018-02-21 10:11:39','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (55,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',55,'acdffc304400a49352181f5ee9a47c52','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (56,28,4,'Audio item 056','Demonstration listing; exact model and brand unavailable in Olist.',88.5,NULL,10,'2018-01-31 21:57:06','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (56,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',56,'ad1738621558e97cb99a5c6e6513fb48','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (57,32,3,'Phones & Accessories item 057','Demonstration listing; exact model and brand unavailable in Olist.',142.99,NULL,10,'2017-02-06 13:09:46','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (57,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',57,'ad53b56bfd80cb8adc160a3deaa239b9','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (58,14,5,'Tablets & Printing item 058','Demonstration listing; exact model and brand unavailable in Olist.',889.99,NULL,10,'2017-05-11 14:52:11','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (58,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',58,'b29c1749f99da888ea322a01420d5220','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (59,6,2,'Electronics item 059','Demonstration listing; exact model and brand unavailable in Olist.',18.9,NULL,10,'2017-05-21 18:53:29','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (59,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',59,'b65921838adc0239b7313971a9cb18de','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (60,28,3,'Phones & Accessories item 060','Demonstration listing; exact model and brand unavailable in Olist.',79.95,NULL,10,'2017-11-01 10:50:27','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (60,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',60,'bb580ac04bfbc59d40fdf59a5dfc2a8b','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (61,28,2,'Electronics item 061','Demonstration listing; exact model and brand unavailable in Olist.',550.0,NULL,10,'2018-02-28 00:19:14','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (61,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',61,'bb97ffd9ad088f593995b5b26dc9c24e','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (62,56,3,'Phones & Accessories item 062','Demonstration listing; exact model and brand unavailable in Olist.',15.99,NULL,10,'2017-05-09 17:21:09','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (62,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',62,'bba2c8c0d830b5d1eb20f4a343676de5','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (63,59,2,'Electronics item 063','Demonstration listing; exact model and brand unavailable in Olist.',31.9,NULL,10,'2018-02-04 14:43:48','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (63,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',63,'bc761b82b8d1a7de5bb80fc34eff146e','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (64,34,1,'Computers & Accessories item 064','Demonstration listing; exact model and brand unavailable in Olist.',49.9,NULL,10,'2016-10-08 11:47:15','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (64,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',64,'bcb4f6803e8889a70dc5ed14c2f5f785','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (65,38,1,'Computers & Accessories item 065','Demonstration listing; exact model and brand unavailable in Olist.',79.79,NULL,10,'2018-02-22 07:51:44','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (65,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',65,'be0dbdc3d67d55727a65d4cd696ca73c','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (66,50,1,'Computers & Accessories item 066','Demonstration listing; exact model and brand unavailable in Olist.',179.9,NULL,10,'2018-04-12 09:47:47','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (66,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',66,'c63ea4621680c1b0fca8864c0564bd78','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (67,31,6,'Gaming item 067','Demonstration listing; exact model and brand unavailable in Olist.',40.0,NULL,10,'2017-09-12 14:27:03','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (67,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',67,'c7dc39bcc7f9bf8a9b253b8727a0cde5','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (68,18,2,'Electronics item 068','Demonstration listing; exact model and brand unavailable in Olist.',44.0,NULL,10,'2017-11-29 10:01:03','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (68,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',68,'c8ae51eca4e84c8128e116c2098715c8','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (69,49,3,'Phones & Accessories item 069','Demonstration listing; exact model and brand unavailable in Olist.',22.99,NULL,10,'2017-10-29 21:49:11','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (69,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',69,'cae2167feedb9388aa9baffbff44e5f4','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (70,33,3,'Phones & Accessories item 070','Demonstration listing; exact model and brand unavailable in Olist.',19.99,NULL,10,'2017-11-25 15:30:59','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (70,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',70,'ce3524ed518a9e6ad7c72872ed88e461','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (71,36,2,'Electronics item 071','Demonstration listing; exact model and brand unavailable in Olist.',18.9,NULL,10,'2018-02-19 15:13:10','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (71,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',71,'ce8a29973a1fed3f8d22ea5514d9ea07','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (72,58,6,'Gaming item 072','Demonstration listing; exact model and brand unavailable in Olist.',39.9,NULL,10,'2017-07-04 07:51:47','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (72,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',72,'d45ce2e6ad33390b80c9be599c02ae05','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (73,51,6,'Gaming item 073','Demonstration listing; exact model and brand unavailable in Olist.',15.9,NULL,10,'2017-05-19 13:00:09','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (73,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',73,'d966205671b5b10dd91ce7a8abde38af','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (74,28,6,'Gaming item 074','Demonstration listing; exact model and brand unavailable in Olist.',73.0,NULL,10,'2017-05-03 13:08:06','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (74,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',74,'dac2eb7c1ddae28171b16e13c80a9730','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (75,25,4,'Audio item 075','Demonstration listing; exact model and brand unavailable in Olist.',79.0,NULL,10,'2017-03-12 12:10:44','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (75,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',75,'dca8cbb1c9d8a2db0fbc0c36b8d1a7bc','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (76,11,2,'Electronics item 076','Demonstration listing; exact model and brand unavailable in Olist.',189.7,NULL,10,'2018-07-07 18:46:47','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (76,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',76,'dddb4a3fd16bdf4c09003466f7e910cd','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (77,9,6,'Gaming item 077','Demonstration listing; exact model and brand unavailable in Olist.',46.69,NULL,10,'2018-03-02 09:35:13','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (77,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',77,'dea59da50d67605ee4505aade2fcfee7','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (78,41,4,'Audio item 078','Demonstration listing; exact model and brand unavailable in Olist.',87.4,NULL,10,'2017-03-06 14:14:46','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (78,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',78,'e6b6e13cf71449a457269f425b89dc74','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (79,25,1,'Computers & Accessories item 079','Demonstration listing; exact model and brand unavailable in Olist.',45.0,NULL,10,'2017-11-16 22:02:40','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (79,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',79,'e6c281e2c53db0da44ecb84c5451d25e','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (80,19,6,'Gaming item 080','Demonstration listing; exact model and brand unavailable in Olist.',1599.0,NULL,10,'2018-05-18 18:35:01','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (80,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',80,'e74384c9363e768848854356a37c73f4','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (81,42,4,'Audio item 081','Demonstration listing; exact model and brand unavailable in Olist.',369.0,NULL,10,'2017-11-26 19:43:27','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (81,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',81,'e95d807bbe3bf3e2147a2ebe9168b7ec','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (82,17,1,'Computers & Accessories item 082','Demonstration listing; exact model and brand unavailable in Olist.',70.0,NULL,10,'2018-01-16 14:33:54','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (82,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',82,'e97d6ed4cd62bf66d6cd2e7fd63984c3','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (83,54,3,'Phones & Accessories item 083','Demonstration listing; exact model and brand unavailable in Olist.',24.99,NULL,10,'2018-02-11 16:46:17','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (83,'assets/img/products/cat-3.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',83,'edcda2e50aadade37544f55a8da52207','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (84,48,2,'Electronics item 084','Demonstration listing; exact model and brand unavailable in Olist.',82.88,NULL,10,'2018-08-06 17:44:32','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (84,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',84,'f2890c4d40c6794ce51e525c1ec37660','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (85,35,6,'Gaming item 085','Demonstration listing; exact model and brand unavailable in Olist.',39.9,NULL,10,'2017-11-24 15:43:48','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (85,'assets/img/products/cat-6.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',85,'f6496641c1737293bf3afc7732942d06','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (86,53,5,'Tablets & Printing item 086','Demonstration listing; exact model and brand unavailable in Olist.',29.99,NULL,10,'2017-08-21 22:49:20','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (86,'assets/img/products/cat-5.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',86,'fa9d34c32a70b4e50a4c2c8c2c42051f','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (87,12,2,'Electronics item 087','Demonstration listing; exact model and brand unavailable in Olist.',169.9,NULL,10,'2018-03-22 15:00:34','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (87,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',87,'fb09ab0eb676b60b254250a28fd46e10','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (88,21,2,'Electronics item 088','Demonstration listing; exact model and brand unavailable in Olist.',29.9,NULL,10,'2017-03-20 20:19:09','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (88,'assets/img/products/cat-2.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',88,'fb14dbd8b5d4195d70df81f35b593889','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (89,30,4,'Audio item 089','Demonstration listing; exact model and brand unavailable in Olist.',129.9,NULL,10,'2017-09-16 23:44:56','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (89,'assets/img/products/cat-4.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',89,'fc8b21a0fa8ae9622a79bd557b380961','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `product` (`product_id`,`seller_id`,`category_id`,`product_name`,`description`,`price`,`market_price`,`stock_quantity`,`listing_date`,`listing_status`) VALUES (90,7,1,'Computers & Accessories item 090','Demonstration listing; exact model and brand unavailable in Olist.',239.9,NULL,10,'2018-06-18 14:47:44','Active');
INSERT INTO `product_image` (`product_id`,`image_url`,`is_primary`) VALUES (90,'assets/img/products/cat-1.svg',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('product',90,'fd4b4443bc919df49bbcc062742b8f06','Category and sampled median transaction price BRL; synthetic name/description/stock/illustration; listing date proxy; market price unknown');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (1,82,'2017-12-23 20:49:02','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (1,1,6,1,'shipped',181.01);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',1,'718b0347307048ab53739ec0458eb9a4','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',1,'718b0347307048ab53739ec0458eb9a4:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (2,148,'2017-12-29 16:26:05','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (2,2,6,1,'shipped',181.01);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',2,'a4ff93cafe11fd211ea627c3cd253480','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',2,'a4ff93cafe11fd211ea627c3cd253480:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (3,209,'2018-01-11 15:20:50','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (3,3,6,1,'shipped',181.01);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',3,'5e01f3bd3366dac914df62787e0d3b3d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',3,'5e01f3bd3366dac914df62787e0d3b3d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (4,96,'2018-01-21 14:45:12','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (4,4,6,1,'shipped',181.01);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',4,'38fc86c0e01c22306be55394abbbeb3c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',4,'38fc86c0e01c22306be55394abbbeb3c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (5,94,'2018-07-01 13:19:06','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (5,5,13,1,'shipped',30.5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',5,'2eb8d7103527b48ed39070bd8cb2368e','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',5,'2eb8d7103527b48ed39070bd8cb2368e:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (6,76,'2018-07-15 11:28:15','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (6,6,13,1,'shipped',34.5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',6,'55c5a129994903e122566941b7c4189d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',6,'55c5a129994903e122566941b7c4189d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (7,74,'2018-08-10 11:56:30','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (7,7,43,1,'shipped',139.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',7,'da9f86485be515d23d10033bdfe2f8ad','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',7,'da9f86485be515d23d10033bdfe2f8ad:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (8,178,'2018-07-07 21:30:58','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (8,8,46,1,'shipped',19.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',8,'2b8964f15c12ac5df6946804df101d82','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',8,'2b8964f15c12ac5df6946804df101d82:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (9,85,'2018-08-08 10:25:55','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (9,9,46,1,'shipped',19.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',9,'cf61ad2218e5c14397e7c0ba7a6a50f9','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',9,'cf61ad2218e5c14397e7c0ba7a6a50f9:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (10,261,'2018-01-16 14:33:54','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (10,10,82,1,'shipped',70.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',10,'5764b52361ed5b661d24dff30c8c3625','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',10,'5764b52361ed5b661d24dff30c8c3625:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (11,185,'2017-11-16 22:02:40','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (11,11,79,1,'shipped',45.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',11,'a2f9ff7df829bc4345e5cf8b5bab2e85','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',11,'a2f9ff7df829bc4345e5cf8b5bab2e85:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (12,230,'2018-01-16 07:25:53','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (12,12,79,1,'shipped',45.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',12,'9eff8d5a7b05aeaa583c225de3b134de','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',12,'9eff8d5a7b05aeaa583c225de3b134de:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (13,136,'2018-02-22 07:51:44','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (13,13,65,1,'shipped',79.79);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',13,'34e52c9f5c9ec68a599473a73c06a782','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',13,'34e52c9f5c9ec68a599473a73c06a782:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (14,235,'2018-02-23 17:30:06','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (14,14,65,1,'shipped',79.79);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',14,'629a311d2d78caf11bd453dd536c6da2','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',14,'629a311d2d78caf11bd453dd536c6da2:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (15,162,'2018-02-28 12:25:19','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (15,15,65,1,'shipped',79.79);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',15,'a548910a1c6147796b98fdf73dbeba33','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',15,'a548910a1c6147796b98fdf73dbeba33:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (16,196,'2018-02-28 16:14:15','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (16,16,65,1,'shipped',79.79);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',16,'2b6743c7c6f46239fe7f39c6611e4601','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',16,'2b6743c7c6f46239fe7f39c6611e4601:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (17,102,'2018-06-18 14:47:44','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (17,17,90,1,'shipped',239.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',17,'777f0ad29bd0edbbc5d6310b898685d7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',17,'777f0ad29bd0edbbc5d6310b898685d7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (18,105,'2016-10-08 11:47:15','Processing');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (18,18,64,1,'placed',64.8);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',18,'ed83f6065ae47112c8cfbd22e231b6d8','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',18,'ed83f6065ae47112c8cfbd22e231b6d8:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (19,177,'2017-02-27 19:33:53','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (19,19,64,1,'shipped',49.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',19,'9a48076f2c268d23ca5495c7c6069315','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',19,'9a48076f2c268d23ca5495c7c6069315:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (20,171,'2017-08-20 17:58:10','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (20,20,64,1,'shipped',49.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',20,'a43ab3ca4b7adf45f88bfd99b56816c5','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',20,'a43ab3ca4b7adf45f88bfd99b56816c5:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (21,200,'2017-10-12 21:45:28','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (21,21,64,1,'shipped',45.65);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',21,'ae2b8a343037817d18f1aa252696f08f','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',21,'ae2b8a343037817d18f1aa252696f08f:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (22,203,'2018-04-12 09:47:47','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (22,22,66,1,'shipped',179.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',22,'eef6b4895c4293f0b17e5fff1bac3c2d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',22,'eef6b4895c4293f0b17e5fff1bac3c2d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (23,227,'2018-04-25 07:48:30','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (23,23,66,1,'shipped',179.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',23,'e0e95960e8abbd803bbd543d2225c328','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',23,'e0e95960e8abbd803bbd543d2225c328:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (24,120,'2018-04-26 08:50:19','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (24,24,66,1,'shipped',179.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',24,'734b5a25b4318e6840301f241811ad1b','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',24,'734b5a25b4318e6840301f241811ad1b:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (25,226,'2018-05-02 18:03:13','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (25,25,66,1,'shipped',179.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',25,'2e212e37333cf24f1acef20a298f38c6','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',25,'2e212e37333cf24f1acef20a298f38c6:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (26,245,'2017-11-24 23:51:56','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (26,26,9,1,'shipped',39.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',26,'a769126f033474696dd593d143b450d4','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',26,'a769126f033474696dd593d143b450d4:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (27,240,'2017-11-28 11:44:58','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (27,27,9,1,'shipped',39.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',27,'c49ca2cf4b3efb3181fee5b28388b4a1','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',27,'c49ca2cf4b3efb3181fee5b28388b4a1:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (28,187,'2018-03-03 11:07:25','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (28,28,9,1,'shipped',39.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',28,'d28265eafbe1955982d540b0d2237076','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',28,'d28265eafbe1955982d540b0d2237076:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (29,62,'2018-05-01 11:57:05','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (29,29,9,1,'shipped',39.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',29,'fe0096592e11810b60646c95d63eb883','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',29,'fe0096592e11810b60646c95d63eb883:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (30,156,'2018-03-21 18:26:33','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (30,30,2,1,'shipped',105.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',30,'13834646826ae873256bfc9e6d22a019','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',30,'13834646826ae873256bfc9e6d22a019:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (31,201,'2018-05-06 17:48:17','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (31,31,2,1,'shipped',105.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',31,'17b3a989f0a87769c633d0ed07ad1319','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',31,'17b3a989f0a87769c633d0ed07ad1319:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (32,248,'2018-05-16 19:20:50','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (32,32,2,1,'shipped',105.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',32,'2dd788ca81b01065600706161793b829','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',32,'2dd788ca81b01065600706161793b829:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (33,238,'2018-07-06 11:33:14','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (33,33,2,1,'shipped',105.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',33,'b2c02abc77fd85115efdf30b9ca63b4c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',33,'b2c02abc77fd85115efdf30b9ca63b4c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (34,256,'2017-08-02 16:56:47','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (34,34,10,1,'shipped',199.5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',34,'d908e170d2b2f6e8a4ebe7dc3bcba4c4','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',34,'d908e170d2b2f6e8a4ebe7dc3bcba4c4:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (35,219,'2017-09-25 13:01:16','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (35,35,44,1,'shipped',44.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',35,'95d1d57cd27cd0857ef85f53ad2ed3b8','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',35,'95d1d57cd27cd0857ef85f53ad2ed3b8:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (36,69,'2017-10-02 18:47:09','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (36,36,44,1,'shipped',44.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',36,'5ab6412ef2b60684cba4139fe9eff658','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',36,'5ab6412ef2b60684cba4139fe9eff658:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (37,168,'2017-11-11 09:48:14','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (37,37,44,1,'shipped',44.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',37,'ba71f098ea405cb0930860794da15e11','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',37,'ba71f098ea405cb0930860794da15e11:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (38,233,'2017-11-11 13:33:26','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (38,38,44,1,'shipped',44.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',38,'e9f48be3096ea406d31f0dff6240fe29','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',38,'e9f48be3096ea406d31f0dff6240fe29:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (39,186,'2017-11-17 21:13:18','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (39,39,11,1,'shipped',299.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',39,'8fb9e44943fd93ec9a5eed36cce925c5','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',39,'8fb9e44943fd93ec9a5eed36cce925c5:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (40,131,'2017-11-18 13:10:48','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (40,40,11,1,'shipped',299.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',40,'82f82b9841866db1e2221eb82a0a85cc','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',40,'82f82b9841866db1e2221eb82a0a85cc:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (41,155,'2017-06-05 16:37:47','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (41,41,5,1,'shipped',239.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',41,'d245a4f2e759575b2586b033bacdea52','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',41,'d245a4f2e759575b2586b033bacdea52:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (42,115,'2017-08-21 10:59:48','Processing');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (42,42,5,1,'placed',239.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',42,'3757dc827b45811e32f858867877df67','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',42,'3757dc827b45811e32f858867877df67:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (43,137,'2018-07-07 18:46:47','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (43,43,76,1,'shipped',189.7);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',43,'3ee9cf1702011ef8cb10312b07124ec7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',43,'3ee9cf1702011ef8cb10312b07124ec7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (44,188,'2018-02-19 15:13:10','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (44,44,71,1,'shipped',18.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',44,'5a21bc094a00548eb4ede75095889e95','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',44,'5a21bc094a00548eb4ede75095889e95:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (45,194,'2018-02-20 10:39:34','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (45,45,71,1,'shipped',18.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',45,'9b2504f4428a8a4d047d22a966df321d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',45,'9b2504f4428a8a4d047d22a966df321d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (46,97,'2018-03-01 22:46:34','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (46,46,71,1,'shipped',18.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',46,'02c84deb7aa1f2e74090d56a0ec84120','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',46,'02c84deb7aa1f2e74090d56a0ec84120:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (47,220,'2018-03-08 17:41:50','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (47,47,71,1,'shipped',18.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',47,'1879b2219f6eeb88592378483e06c702','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',47,'1879b2219f6eeb88592378483e06c702:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (48,232,'2017-11-29 10:01:03','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (48,48,68,1,'shipped',44.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',48,'87262af9bce24d739bddfbe6b1a4bde3','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',48,'87262af9bce24d739bddfbe6b1a4bde3:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (49,71,'2018-08-06 17:44:32','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (49,49,84,1,'shipped',82.88);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',49,'63ac66255bb4562cd506681eb19c5be4','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',49,'63ac66255bb4562cd506681eb19c5be4:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (50,228,'2018-02-28 00:19:14','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (50,50,61,1,'shipped',550.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',50,'0efa0c45020bf70a48af010afcf0a3cc','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',50,'0efa0c45020bf70a48af010afcf0a3cc:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (51,211,'2018-02-10 17:58:16','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (51,51,20,1,'shipped',59.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',51,'b0200f320613faea21c999a90efa28ab','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',51,'b0200f320613faea21c999a90efa28ab:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (52,100,'2017-12-28 09:35:58','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (52,52,3,1,'shipped',19.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',52,'c302cf694cfc7a418d97e46fbf49bebf','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',52,'c302cf694cfc7a418d97e46fbf49bebf:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (53,202,'2018-01-21 01:34:55','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (53,53,3,1,'shipped',19.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',53,'d0df06d018f93a2c4be0637e728843ba','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',53,'d0df06d018f93a2c4be0637e728843ba:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (54,144,'2018-02-07 11:31:06','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (54,54,3,1,'shipped',19.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',54,'0ce50541293dbe475fde11c04962e953','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',54,'0ce50541293dbe475fde11c04962e953:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (55,121,'2018-02-09 09:45:41','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (55,55,3,1,'shipped',19.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',55,'eaa755795bc07ae1c3d55d7f6efe1dfc','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',55,'eaa755795bc07ae1c3d55d7f6efe1dfc:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (56,205,'2017-09-01 15:02:34','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (56,56,37,1,'shipped',89.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',56,'39f4de18c3b28bba19ed3eeac7b9ee33','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',56,'39f4de18c3b28bba19ed3eeac7b9ee33:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (57,158,'2017-10-31 13:17:19','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (57,57,37,1,'shipped',76.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',57,'5bdb1effd4c3c8074b27522b4f0f7af2','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',57,'5bdb1effd4c3c8074b27522b4f0f7af2:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (58,174,'2018-03-22 15:00:34','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (58,58,87,1,'shipped',169.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',58,'ddb831adbe504c02601f03328420af4d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',58,'ddb831adbe504c02601f03328420af4d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (59,243,'2018-08-07 19:13:51','Processing');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (59,59,45,1,'placed',29.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',59,'b81dc96814c73196e795524a469a2c35','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',59,'b81dc96814c73196e795524a469a2c35:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (60,104,'2018-08-07 21:26:48','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (60,60,45,1,'shipped',29.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',60,'ab2ba1e5a2f808d58d514a5e7a650b49','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',60,'ab2ba1e5a2f808d58d514a5e7a650b49:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (61,80,'2018-02-07 13:58:35','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (61,61,29,1,'shipped',15.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',61,'10c41c0172ecd7694a6aa595629ce73d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',61,'10c41c0172ecd7694a6aa595629ce73d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (62,210,'2018-02-08 21:03:27','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (62,62,29,1,'shipped',15.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',62,'d2f5633625bc4755a073b638481e8dcf','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',62,'d2f5633625bc4755a073b638481e8dcf:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (63,254,'2018-02-21 15:43:09','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (63,63,29,1,'shipped',15.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',63,'72356c7f42069d35de8cdab7e6ec6b6f','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',63,'72356c7f42069d35de8cdab7e6ec6b6f:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (64,169,'2018-02-23 15:11:04','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (64,64,29,1,'shipped',15.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',64,'0fb1f7c7042e9fa84d8d415c5fdec5c9','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',64,'0fb1f7c7042e9fa84d8d415c5fdec5c9:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (65,77,'2018-04-17 11:39:59','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (65,65,26,1,'shipped',24.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',65,'76575700bd0fef8974ff82601ad505bb','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',65,'76575700bd0fef8974ff82601ad505bb:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (66,259,'2018-04-25 09:23:37','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (66,66,26,1,'shipped',24.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',66,'6bd24c02ac923942e7428dde3797ecd4','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',66,'6bd24c02ac923942e7428dde3797ecd4:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (67,222,'2018-04-26 16:56:49','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (67,67,26,1,'shipped',24.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',67,'084ba79e5ae4e7d7ff0221c538c38832','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',67,'084ba79e5ae4e7d7ff0221c538c38832:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (68,141,'2018-04-27 16:14:55','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (68,68,26,1,'shipped',24.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',68,'c7550d69fe9004d827208e1e40a32bb0','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',68,'c7550d69fe9004d827208e1e40a32bb0:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (69,73,'2017-05-21 18:53:29','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (69,69,59,1,'shipped',18.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',69,'fcb5deccd553af305b15fb061d320647','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',69,'fcb5deccd553af305b15fb061d320647:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (70,93,'2018-02-14 12:23:07','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (70,70,15,1,'shipped',85.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',70,'a8bbc485329f055ce3addabfbf8d4f86','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',70,'a8bbc485329f055ce3addabfbf8d4f86:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (71,146,'2018-05-28 11:35:37','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (71,71,15,1,'shipped',79.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',71,'dcd9141cf681c0a831e8988b32156d3c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',71,'dcd9141cf681c0a831e8988b32156d3c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (72,173,'2017-11-25 18:54:34','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (72,72,41,1,'shipped',16.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',72,'c24115c3ad47e06931f1fd2617a46c8c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',72,'c24115c3ad47e06931f1fd2617a46c8c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (73,111,'2017-03-20 20:19:09','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (73,73,88,1,'shipped',29.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',73,'cdac2dd3643b01d8c79cb8bb30998c6a','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',73,'cdac2dd3643b01d8c79cb8bb30998c6a:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (74,160,'2017-04-06 12:35:55','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (74,74,88,1,'shipped',29.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',74,'aa8c2e4009c82d6fb84d9ecc0ce798f8','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',74,'aa8c2e4009c82d6fb84d9ecc0ce798f8:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (75,103,'2017-04-15 08:14:40','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (75,75,88,1,'shipped',29.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',75,'4ff360dbfc89fdc00cd35d99cb3efef6','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',75,'4ff360dbfc89fdc00cd35d99cb3efef6:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (76,167,'2017-04-19 16:38:00','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (76,76,88,1,'shipped',29.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',76,'b2a9ead363294c50ba001adc7b811756','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',76,'b2a9ead363294c50ba001adc7b811756:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (77,123,'2018-02-04 14:43:48','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (77,77,63,1,'shipped',31.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',77,'505bf01f1db6a65a3696e66ed7d44500','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',77,'505bf01f1db6a65a3696e66ed7d44500:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (78,113,'2018-08-28 11:26:59','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (78,78,28,1,'shipped',18.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',78,'576466ecdb1ad73bb848943a98649668','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',78,'576466ecdb1ad73bb848943a98649668:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (79,70,'2017-11-08 14:05:31','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (79,79,21,1,'shipped',27.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',79,'2d2d4e2aa4df8b00e751162c05be40e7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',79,'2d2d4e2aa4df8b00e751162c05be40e7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (80,119,'2017-11-17 13:00:16','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (80,80,21,1,'shipped',27.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',80,'ed212234a6a31d41245df34b141e1830','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',80,'ed212234a6a31d41245df34b141e1830:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (81,138,'2017-12-06 17:42:49','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (81,81,21,1,'shipped',27.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',81,'1bdd4c66aa68cf72d2fc25b9f9e4bb48','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',81,'1bdd4c66aa68cf72d2fc25b9f9e4bb48:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (82,189,'2018-01-25 14:50:14','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (82,82,21,1,'shipped',27.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',82,'3be8a1f84b766b7847d066e09de464c7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',82,'3be8a1f84b766b7847d066e09de464c7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (83,223,'2018-05-07 13:19:03','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (83,83,50,1,'shipped',14.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',83,'149e55a5e2cbc1bcdaa30bae10dd2c5a','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',83,'149e55a5e2cbc1bcdaa30bae10dd2c5a:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (84,231,'2018-02-21 10:11:39','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (84,84,55,1,'shipped',99.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',84,'add2976dccd076ad28a521b9f86c1012','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',84,'add2976dccd076ad28a521b9f86c1012:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (85,237,'2018-01-02 18:30:12','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (85,85,36,1,'shipped',29.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',85,'fd02009200e89316d5b945b9e795ad7a','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',85,'fd02009200e89316d5b945b9e795ad7a:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (86,250,'2017-05-22 22:35:09','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (86,86,18,1,'shipped',434.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',86,'ffa1dd97810de91a03abd7bd76d2fed1','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',86,'ffa1dd97810de91a03abd7bd76d2fed1:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (87,192,'2017-05-29 21:39:33','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (87,87,18,1,'shipped',399.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',87,'74c2f1a8063baecde689a28b1704993e','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',87,'74c2f1a8063baecde689a28b1704993e:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (88,84,'2017-05-31 17:36:48','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (88,88,18,1,'shipped',399.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',88,'af1c0dc1f2cdfc4a74069019fe837717','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',88,'af1c0dc1f2cdfc4a74069019fe837717:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (89,60,'2017-06-02 21:39:00','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (89,89,18,1,'shipped',399.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',89,'30b66faf9517facb67ba9b710f0b9628','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',89,'30b66faf9517facb67ba9b710f0b9628:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (90,164,'2018-08-02 12:06:25','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (90,90,48,1,'shipped',15.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',90,'fb10c8bcc7ea9a61120a84484aef8553','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',90,'fb10c8bcc7ea9a61120a84484aef8553:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (91,151,'2017-05-09 17:21:09','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (91,91,62,1,'shipped',15.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',91,'e0a341e9f5a2c4c054ef1f49f6836414','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',91,'e0a341e9f5a2c4c054ef1f49f6836414:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (92,67,'2018-06-23 18:59:11','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (92,92,32,1,'shipped',29.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',92,'6334bc047d9d52c079c55aa36e1ea593','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',92,'6334bc047d9d52c079c55aa36e1ea593:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (93,147,'2018-02-11 16:46:17','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (93,93,83,1,'shipped',24.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',93,'5a12e0695f758c08f1fa74925c3dc4dd','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',93,'5a12e0695f758c08f1fa74925c3dc4dd:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (94,213,'2018-03-04 22:24:47','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (94,94,83,1,'shipped',24.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',94,'cc8389c87998ef48d592285b08d5106d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',94,'cc8389c87998ef48d592285b08d5106d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (95,157,'2018-06-14 11:35:38','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (95,95,83,1,'shipped',24.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',95,'f9621d2a09f94ab31f27e78a400642ec','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',95,'f9621d2a09f94ab31f27e78a400642ec:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (96,101,'2018-02-06 16:10:45','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (96,96,35,1,'shipped',14.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',96,'e8a9b5c4c30f1e49cb5302ef0b3cc458','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',96,'e8a9b5c4c30f1e49cb5302ef0b3cc458:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (97,224,'2018-03-26 16:14:38','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (97,97,35,1,'shipped',14.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',97,'785e5848b43e60ee92f14e0e20dca105','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',97,'785e5848b43e60ee92f14e0e20dca105:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (98,149,'2017-02-06 13:09:46','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (98,98,57,1,'shipped',142.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',98,'d5c48cad732a71a573e038e81d428c18','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',98,'d5c48cad732a71a573e038e81d428c18:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (99,153,'2017-02-06 13:33:16','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (99,99,57,1,'shipped',142.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',99,'6b0918aeb353fa97d8df7b685c19e14f','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',99,'6b0918aeb353fa97d8df7b685c19e14f:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (100,75,'2017-02-07 11:44:41','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (100,100,57,1,'shipped',142.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',100,'7ca4e50d72a12009d398a335125b4871','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',100,'7ca4e50d72a12009d398a335125b4871:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (101,133,'2017-02-07 12:35:29','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (101,101,57,1,'shipped',142.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',101,'ef923bbb28876cc2a8e00a7ebc1a52f8','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',101,'ef923bbb28876cc2a8e00a7ebc1a52f8:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (102,215,'2017-10-29 21:49:11','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (102,102,69,1,'shipped',21.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',102,'431eb716029df1431f4ff0fbe57d2f06','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',102,'431eb716029df1431f4ff0fbe57d2f06:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (103,143,'2018-05-03 17:37:49','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (103,103,69,1,'shipped',23.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',103,'7a309e99001d2a284a1747c7cc4186bc','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',103,'7a309e99001d2a284a1747c7cc4186bc:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (104,253,'2017-11-01 10:50:27','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (104,104,60,1,'shipped',79.95);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',104,'a6f1dca3527b8ae1a077c9c9375d9f06','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',104,'a6f1dca3527b8ae1a077c9c9375d9f06:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (105,125,'2018-01-18 14:13:04','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (105,105,14,1,'shipped',17.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',105,'1125c81efc6a16e16349a678434feac0','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',105,'1125c81efc6a16e16349a678434feac0:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (106,258,'2017-11-25 15:30:59','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (106,106,70,1,'shipped',19.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',106,'adedc5c6c400a03abc3701e0bb8015d7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',106,'adedc5c6c400a03abc3701e0bb8015d7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (107,257,'2017-10-31 11:15:17','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (107,107,52,1,'shipped',19.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',107,'ca0b30de0e60967b91fd5366743ba643','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',107,'ca0b30de0e60967b91fd5366743ba643:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (108,99,'2018-01-11 13:38:23','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (108,108,52,1,'shipped',19.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',108,'b1629139e38e77931c032720fff0c091','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',108,'b1629139e38e77931c032720fff0c091:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (109,130,'2018-01-15 22:15:13','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (109,109,52,1,'shipped',19.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',109,'b0980803dc397415a4aee2d3a7c2604d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',109,'b0980803dc397415a4aee2d3a7c2604d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (110,95,'2018-01-21 16:32:51','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (110,110,52,1,'shipped',19.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',110,'9b0ca49107c50799985679a726bfd9f1','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',110,'9b0ca49107c50799985679a726bfd9f1:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (111,114,'2017-03-06 14:14:46','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (111,111,78,1,'shipped',79.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',111,'d8f560d2563965001d1f853e74c82b0c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',111,'d8f560d2563965001d1f853e74c82b0c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (112,183,'2017-03-28 14:25:44','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (112,112,78,1,'shipped',84.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',112,'283182f68c047a2b61aee07baeb819f0','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',112,'283182f68c047a2b61aee07baeb819f0:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (113,225,'2017-04-21 21:01:41','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (113,113,78,1,'shipped',89.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',113,'f9ae6383e4dfb7b5d309593d052000d6','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',113,'f9ae6383e4dfb7b5d309593d052000d6:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (114,72,'2017-04-25 00:15:22','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (114,114,78,1,'shipped',89.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',114,'6c714ec645881d7a96e3193eb2fb10f3','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',114,'6c714ec645881d7a96e3193eb2fb10f3:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (115,182,'2016-10-07 21:19:32','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (115,115,38,1,'shipped',132.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',115,'24523db64c1af3f40f27cb4416fa5ea6','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',115,'24523db64c1af3f40f27cb4416fa5ea6:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (116,106,'2017-02-15 09:14:49','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (116,116,53,1,'shipped',45.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',116,'e8af48c1f147fd9b865c90156fc39c8b','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',116,'e8af48c1f147fd9b865c90156fc39c8b:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (117,218,'2017-02-28 12:00:26','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (117,117,53,1,'shipped',45.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',117,'5a0606a14f282ad9c0ce9057cdf9dd68','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',117,'5a0606a14f282ad9c0ce9057cdf9dd68:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (118,98,'2017-03-07 21:54:39','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (118,118,53,1,'shipped',45.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',118,'3c860daefaca397a28e5f1909a3d6813','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',118,'3c860daefaca397a28e5f1909a3d6813:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (119,260,'2017-04-09 13:40:20','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (119,119,53,1,'shipped',75.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',119,'97c9dbbc595d9e8c581b6caf87eb91df','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',119,'97c9dbbc595d9e8c581b6caf87eb91df:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (120,175,'2017-03-16 13:30:46','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (120,120,47,1,'shipped',34.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',120,'c2abf9bb9aed7fde704bd9b34802c52a','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',120,'c2abf9bb9aed7fde704bd9b34802c52a:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (121,145,'2017-03-21 19:35:45','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (121,121,47,1,'shipped',34.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',121,'5a77e4bc8ac96edc52bed4bc00eaab7c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',121,'5a77e4bc8ac96edc52bed4bc00eaab7c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (122,88,'2017-03-27 17:11:10','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (122,122,47,1,'shipped',34.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',122,'143c703ed417ebaa64077dcdc2c820a9','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',122,'143c703ed417ebaa64077dcdc2c820a9:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (123,204,'2017-11-26 19:43:27','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (123,123,81,1,'shipped',369.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',123,'eb31fdfb332cea92e0b75fbe92b0a1cd','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',123,'eb31fdfb332cea92e0b75fbe92b0a1cd:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (124,78,'2017-12-19 20:35:32','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (124,124,42,1,'shipped',49.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',124,'9a0711872c4923672894e8289ecfab8c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',124,'9a0711872c4923672894e8289ecfab8c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (125,129,'2018-02-28 12:44:18','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (125,125,7,1,'shipped',22.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',125,'0749c0c521a53f4a99f4c7be0d92df95','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',125,'0749c0c521a53f4a99f4c7be0d92df95:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (126,208,'2018-01-31 21:57:06','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (126,126,56,1,'shipped',88.5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',126,'2b5651486ff397b00e9474c238c8657e','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',126,'2b5651486ff397b00e9474c238c8657e:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (127,199,'2017-05-17 08:59:49','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (127,127,24,1,'shipped',98.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',127,'f05c4e37bf7ce04b9cfe8e310d08eaf7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',127,'f05c4e37bf7ce04b9cfe8e310d08eaf7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (128,198,'2017-07-19 12:44:59','Shipped');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (128,128,24,1,'shipped',98.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',128,'aa380313c19905dd1651bd21e75f09bd','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',128,'aa380313c19905dd1651bd21e75f09bd:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (129,127,'2017-09-20 10:26:07','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (129,129,24,1,'shipped',98.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',129,'856fc8f6f0843d1f0de271cfd64e6cc4','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',129,'856fc8f6f0843d1f0de271cfd64e6cc4:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (130,139,'2018-04-26 14:44:51','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (130,130,24,1,'shipped',110.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',130,'aa3bb8a5c7740d386e6318f44046ac14','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',130,'aa3bb8a5c7740d386e6318f44046ac14:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (131,176,'2017-09-16 23:44:56','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (131,131,89,1,'shipped',129.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',131,'ff61c865c1495e71465c79009005611c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',131,'ff61c865c1495e71465c79009005611c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (132,152,'2017-03-12 12:10:44','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (132,132,75,1,'shipped',79.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',132,'9d8f8e29ae80be83c9a161e3d08bb9a4','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',132,'9d8f8e29ae80be83c9a161e3d08bb9a4:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (133,241,'2017-03-30 10:06:16','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (133,133,75,1,'shipped',79.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',133,'e33ed9bacaf02833f0c4dff6e8e20bff','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',133,'e33ed9bacaf02833f0c4dff6e8e20bff:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (134,150,'2017-04-04 06:25:31','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (134,134,75,1,'shipped',79.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',134,'3d7843619ba9dab89ba9aa58cfa11e31','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',134,'3d7843619ba9dab89ba9aa58cfa11e31:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (135,165,'2017-04-27 15:33:47','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (135,135,75,1,'shipped',79.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',135,'731fce79a6dfc4251b9ee57dc2f6b239','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',135,'731fce79a6dfc4251b9ee57dc2f6b239:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (136,92,'2018-06-24 17:36:05','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (136,136,39,1,'shipped',44.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',136,'f2c1189d5573ecb3a877c91242289b4f','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',136,'f2c1189d5573ecb3a877c91242289b4f:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (137,251,'2017-12-21 11:27:57','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (137,137,31,1,'shipped',36.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',137,'e72598a24e84f85f6b47b99c7fcb32fb','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',137,'e72598a24e84f85f6b47b99c7fcb32fb:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (138,140,'2017-10-12 18:58:54','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (138,138,27,1,'shipped',76.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',138,'5c758925752d0e3f0c7b35f5f0571bf9','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',138,'5c758925752d0e3f0c7b35f5f0571bf9:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (139,163,'2017-10-31 19:27:25','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (139,139,27,1,'shipped',76.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',139,'92e9fd4b71a068595476e2490bb24acd','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',139,'92e9fd4b71a068595476e2490bb24acd:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (140,66,'2017-11-04 17:46:25','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (140,140,27,1,'shipped',76.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',140,'36c03fb1172cec1edee00c380e3ae9ec','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',140,'36c03fb1172cec1edee00c380e3ae9ec:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (141,142,'2017-11-25 16:44:23','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (141,141,27,1,'shipped',76.89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',141,'73cafc0c127f9cee457b39b5c0e3fc16','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',141,'73cafc0c127f9cee457b39b5c0e3fc16:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (142,234,'2017-10-09 20:23:03','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (142,142,33,1,'shipped',24.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',142,'337ed97aec5fea9e7e8169cf04876433','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',142,'337ed97aec5fea9e7e8169cf04876433:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (143,212,'2017-11-17 15:33:05','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (143,143,33,1,'shipped',22.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',143,'b832b44bf5dbb96feec7409c23977046','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',143,'b832b44bf5dbb96feec7409c23977046:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (144,108,'2017-11-24 21:36:12','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (144,144,33,1,'shipped',14.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',144,'85bb28ec7b858a8b703d82a51b3f5e1f','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',144,'85bb28ec7b858a8b703d82a51b3f5e1f:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (145,107,'2017-05-11 14:52:11','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (145,145,58,1,'shipped',889.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',145,'8a5631237c1d8626971f2867b25c076e','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',145,'8a5631237c1d8626971f2867b25c076e:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (146,244,'2017-02-02 17:22:31','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (146,146,17,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',146,'c79fcf430e3532739c1344bdc0a021db','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',146,'c79fcf430e3532739c1344bdc0a021db:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (147,159,'2017-02-07 07:02:23','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (147,147,17,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',147,'4374c08bd3d2b8f7639e0704d80c0407','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',147,'4374c08bd3d2b8f7639e0704d80c0407:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (148,89,'2017-02-10 11:48:43','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (148,148,17,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',148,'a7b6b0d33a2814dff897167e737b22c8','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',148,'a7b6b0d33a2814dff897167e737b22c8:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (149,83,'2017-03-27 11:33:36','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (149,149,17,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',149,'d29d63928559ca53630a4e064a42381a','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',149,'d29d63928559ca53630a4e064a42381a:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (150,216,'2017-09-06 07:36:35','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (150,150,49,1,'shipped',35.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',150,'7f56220583170a9a779f55e555e7e986','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',150,'7f56220583170a9a779f55e555e7e986:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (151,126,'2017-11-23 22:24:09','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (151,151,49,1,'shipped',35.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',151,'dba28a189fd1425d68f33018e1d88808','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',151,'dba28a189fd1425d68f33018e1d88808:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (152,221,'2017-02-02 20:04:43','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (152,152,40,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',152,'f06876678e6f65feb46836d048f45a85','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',152,'f06876678e6f65feb46836d048f45a85:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (153,217,'2017-02-20 18:03:43','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (153,153,40,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',153,'30ac9eae54e817b40c3c77fdb444a1e0','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',153,'30ac9eae54e817b40c3c77fdb444a1e0:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (154,229,'2017-02-26 14:53:38','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (154,154,40,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',154,'d7b0fbace1976ca8aeb0e670bfcaf77b','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',154,'d7b0fbace1976ca8aeb0e670bfcaf77b:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (155,207,'2017-02-26 15:14:16','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (155,155,40,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',155,'8aa40dadd2c1f011024a9f8656853103','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',155,'8aa40dadd2c1f011024a9f8656853103:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (156,63,'2017-08-21 22:49:20','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (156,156,86,1,'shipped',29.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',156,'4fe73718f01ee4a8a5edb8f5c72d1994','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',156,'4fe73718f01ee4a8a5edb8f5c72d1994:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (157,86,'2017-02-23 13:39:37','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (157,157,22,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',157,'83fa07d1dc69104a4cb1468ce3fbdc49','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',157,'83fa07d1dc69104a4cb1468ce3fbdc49:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (158,61,'2017-03-03 09:05:17','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (158,158,22,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',158,'42e8893e9d0399ef8df568bc6bc24f21','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',158,'42e8893e9d0399ef8df568bc6bc24f21:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (159,134,'2017-04-01 21:10:08','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (159,159,22,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',159,'655b20c809450d9f4e2d3b62d5b7f416','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',159,'655b20c809450d9f4e2d3b62d5b7f416:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (160,242,'2017-04-11 12:35:07','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (160,160,22,1,'shipped',99.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',160,'443cb0e10e1568b0aedc7e11ab91dd2f','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',160,'443cb0e10e1568b0aedc7e11ab91dd2f:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (161,236,'2017-04-07 11:23:42','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (161,161,54,1,'shipped',14.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',161,'50430e1769dcc2c6d4a7db028ed50a81','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',161,'50430e1769dcc2c6d4a7db028ed50a81:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (162,246,'2017-08-11 18:11:14','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (162,162,54,1,'shipped',14.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',162,'47bfd5091e67cf36c5d7d5e6ca97db53','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',162,'47bfd5091e67cf36c5d7d5e6ca97db53:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (163,124,'2017-11-15 17:13:22','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (163,163,54,1,'shipped',14.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',163,'5dedf97d50ce7b64e7270e21a30fc97d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',163,'5dedf97d50ce7b64e7270e21a30fc97d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (164,118,'2017-04-02 15:25:31','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (164,164,19,1,'shipped',152.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',164,'36e138bc060bf5e8b34ff5a25cdef48c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',164,'36e138bc060bf5e8b34ff5a25cdef48c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (165,170,'2017-04-25 21:57:31','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (165,165,19,1,'shipped',152.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',165,'dbf8b46f6dad6cd41ed7e06b5dcbf4d1','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',165,'dbf8b46f6dad6cd41ed7e06b5dcbf4d1:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (166,112,'2017-05-23 00:08:56','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (166,166,19,1,'shipped',129.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',166,'e3e1b813f658feb4bc2c345bc2d399f5','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',166,'e3e1b813f658feb4bc2c345bc2d399f5:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (167,252,'2017-08-29 00:01:27','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (167,167,25,1,'shipped',109.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',167,'264079098544c963529838aa8bc915d6','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',167,'264079098544c963529838aa8bc915d6:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (168,81,'2017-05-19 13:00:09','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (168,168,73,1,'shipped',15.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',168,'99f5faa8c29a7443038cef67c91b9258','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',168,'99f5faa8c29a7443038cef67c91b9258:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (169,87,'2017-02-02 11:15:31','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (169,169,1,1,'shipped',343.4);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',169,'1fb19f4cd7486d32cfc488577cc28235','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',169,'1fb19f4cd7486d32cfc488577cc28235:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (170,154,'2017-02-02 11:58:17','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (170,170,1,1,'shipped',343.4);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',170,'d39b2823c7beda9e56a1783db04df596','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',170,'d39b2823c7beda9e56a1783db04df596:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (171,172,'2017-02-20 21:54:03','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (171,171,1,1,'shipped',343.4);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',171,'721c8ce6d70e0d7c73d0d0ec262b09bd','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',171,'721c8ce6d70e0d7c73d0d0ec262b09bd:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (172,90,'2017-03-03 18:23:39','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (172,172,1,1,'shipped',343.4);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',172,'9bc7a53b5ab2e7a8e227e321292e5b61','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',172,'9bc7a53b5ab2e7a8e227e321292e5b61:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (173,109,'2017-09-12 14:27:03','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (173,173,67,1,'shipped',40.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',173,'f01059d0d674e1282df4e8fbbe015aa2','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',173,'f01059d0d674e1282df4e8fbbe015aa2:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (174,116,'2017-09-28 08:54:38','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (174,174,67,1,'shipped',40.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',174,'5d952c5bc80b046c423373cd126ceb00','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',174,'5d952c5bc80b046c423373cd126ceb00:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (175,249,'2017-10-04 15:38:08','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (175,175,67,1,'shipped',40.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',175,'41d988f5ce84da983c265612abf2400a','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',175,'41d988f5ce84da983c265612abf2400a:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (176,117,'2017-10-30 17:31:30','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (176,176,67,1,'shipped',40.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',176,'29815bc0973b33856eeba7b668101f16','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',176,'29815bc0973b33856eeba7b668101f16:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (177,214,'2017-08-21 13:47:44','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (177,177,8,1,'shipped',99.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',177,'556d7ec009cdd5ae19dad069c808ad9c','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',177,'556d7ec009cdd5ae19dad069c808ad9c:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (178,193,'2017-10-09 19:38:30','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (178,178,8,1,'shipped',99.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',178,'bf341a18ec4507f2c05978d31e509291','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',178,'bf341a18ec4507f2c05978d31e509291:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (179,128,'2017-10-14 07:42:55','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (179,179,8,1,'shipped',99.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',179,'78ce488a8f58dbbb19e93dfd9d8d07be','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',179,'78ce488a8f58dbbb19e93dfd9d8d07be:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (180,255,'2018-06-22 10:18:32','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (180,180,12,1,'shipped',298.5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',180,'0be098c4a208559b0e6c96c3254481a7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',180,'0be098c4a208559b0e6c96c3254481a7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (181,166,'2018-06-22 11:58:33','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (181,181,12,1,'shipped',298.5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',181,'087f003cb486254f7454eead9265e992','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',181,'087f003cb486254f7454eead9265e992:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (182,132,'2018-06-25 08:27:21','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (182,182,12,1,'shipped',298.5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',182,'3d989e705eac70bfb1f4a430924f3402','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',182,'3d989e705eac70bfb1f4a430924f3402:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (183,110,'2018-07-02 13:58:59','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (183,183,12,1,'shipped',296.5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',183,'197edbaa61a8a349f382553fd2180ee1','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',183,'197edbaa61a8a349f382553fd2180ee1:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (184,64,'2018-07-01 20:21:03','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (184,184,34,1,'shipped',89.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',184,'0300095becf10f9b2993706759522741','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',184,'0300095becf10f9b2993706759522741:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (185,180,'2018-08-13 13:35:49','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (185,185,34,1,'shipped',107.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',185,'87f532dad65980681431fe6307b47fb3','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',185,'87f532dad65980681431fe6307b47fb3:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (186,184,'2018-08-14 09:39:16','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (186,186,34,1,'shipped',107.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',186,'8258256a5491a4e80cbc6e6d15362318','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',186,'8258256a5491a4e80cbc6e6d15362318:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (187,206,'2017-08-18 12:27:22','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (187,187,23,1,'shipped',177.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',187,'2f8eae41d935a729065d6b24ea0eebc0','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',187,'2f8eae41d935a729065d6b24ea0eebc0:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (188,247,'2017-10-06 18:44:45','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (188,188,23,1,'shipped',139.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',188,'90558ff73a60e332ae75a7eef8d36b83','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',188,'90558ff73a60e332ae75a7eef8d36b83:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (189,190,'2017-12-17 12:38:21','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (189,189,30,1,'shipped',118.99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',189,'e46f9622385a1b432c5376bc7a3be042','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',189,'e46f9622385a1b432c5376bc7a3be042:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (190,197,'2018-03-13 22:28:21','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (190,190,51,1,'shipped',98.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',190,'876fd8c751a56ed982b5a72dca56937f','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',190,'876fd8c751a56ed982b5a72dca56937f:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (191,195,'2018-01-12 14:05:41','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (191,191,4,1,'shipped',24.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',191,'bae1ccf3fe7baf222a4240bab9c095ca','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',191,'bae1ccf3fe7baf222a4240bab9c095ca:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (192,79,'2018-01-22 13:48:16','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (192,192,4,1,'shipped',24.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',192,'a7c0828101dce1d4c5ae13f5c1bd2d9e','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',192,'a7c0828101dce1d4c5ae13f5c1bd2d9e:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (193,65,'2018-01-22 18:01:39','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (193,193,4,1,'shipped',24.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',193,'deaa78be2b1ca6ec321fc94b91bb9e32','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',193,'deaa78be2b1ca6ec321fc94b91bb9e32:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (194,122,'2018-02-28 02:46:13','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (194,194,4,1,'shipped',24.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',194,'2d1bec8cfa830e47e6267b4e3c329dbd','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',194,'2d1bec8cfa830e47e6267b4e3c329dbd:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (195,191,'2017-05-03 13:08:06','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (195,195,74,1,'shipped',73.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',195,'4e859ec6c134b185e0102517fb986b4d','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',195,'4e859ec6c134b185e0102517fb986b4d:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (196,179,'2017-05-14 11:03:38','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (196,196,74,1,'shipped',73.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',196,'44160b4102f24599b8a331c1d606b227','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',196,'44160b4102f24599b8a331c1d606b227:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (197,181,'2017-08-20 20:29:08','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (197,197,74,1,'shipped',85.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',197,'4071fd2362f826dbb5ea79880533cccf','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',197,'4071fd2362f826dbb5ea79880533cccf:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (198,239,'2017-07-23 17:37:35','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (198,198,16,1,'shipped',439.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',198,'7f8345ecf528aa9b47423c9cc5ab3986','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',198,'7f8345ecf528aa9b47423c9cc5ab3986:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (199,161,'2018-05-18 18:35:01','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (199,199,80,1,'shipped',1599.0);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',199,'8fe62374fc90eef8870d0beed6ded1ae','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',199,'8fe62374fc90eef8870d0beed6ded1ae:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (200,91,'2017-11-24 15:43:48','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (200,200,85,1,'shipped',39.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',200,'9260fe164cbc9a78f0fbea132c3072d7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',200,'9260fe164cbc9a78f0fbea132c3072d7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (201,135,'2017-07-04 07:51:47','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (201,201,72,1,'shipped',39.9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',201,'2d7d83fd96dd73654af01305b5c917b7','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',201,'2d7d83fd96dd73654af01305b5c917b7:1','Olist price BRL; item status inferred from order status');
INSERT INTO `customer_order` (`order_id`,`user_id`,`order_date`,`order_status`) VALUES (202,68,'2018-03-02 09:35:13','Delivered');
INSERT INTO `order_item` (`order_item_id`,`order_id`,`product_id`,`quantity`,`status`,`unit_price`) VALUES (202,202,77,1,'shipped',46.69);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order',202,'afb8aeea3fe0100ad482da1f5c8cd860','Olist purchase timestamp and mapped order status; single item order');
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('order_item',202,'afb8aeea3fe0100ad482da1f5c8cd860:1','Olist price BRL; item status inferred from order status');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (1,38,182,5,NULL,'2016-10-20 00:00:00',115);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',1,'506f32953da5ad22161ae4995b5873d1','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (2,64,105,1,NULL,'2016-12-02 00:00:00',18);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',2,'3b850443ee703ff8381534dc0349847d','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (3,40,221,5,NULL,'2017-02-11 00:00:00',152);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',3,'3daedac0c2854a160fa0b4ee8dbb5002','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (4,1,154,5,NULL,'2017-02-15 00:00:00',170);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',4,'694180d9b211d4e401af63e007dde5f6','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (5,17,159,4,NULL,'2017-02-15 00:00:00',147);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',5,'427303d77f3ea34eba6eb4addf31472f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (6,57,75,5,NULL,'2017-02-15 00:00:00',100);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',6,'12ec6a3afc2d9b66ed7fdabb2b046304','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (7,57,153,5,NULL,'2017-02-16 00:00:00',99);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',7,'c1ec4ef5c97758f790673ed33f51a0bd','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (8,57,133,5,NULL,'2017-02-17 00:00:00',101);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',8,'643a6ec9e568c9427739abd83fa4f794','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (9,17,244,4,NULL,'2017-02-18 00:00:00',146);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',9,'667cc1f1dfa9db89dd8cb9ca86fb677b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (10,17,89,5,NULL,'2017-02-21 00:00:00',148);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',10,'16b71bb2ff8808b32e9cdec60db9cbfe','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (11,53,106,3,NULL,'2017-02-23 00:00:00',116);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',11,'784a032386ff010849afeb05a5b70d87','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (12,57,149,4,NULL,'2017-02-24 00:00:00',98);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',12,'05e52c40ef5a6e2485331f8837e2466f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (13,1,87,4,NULL,'2017-03-02 00:00:00',169);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',13,'b92da7fa0aca1495d336323cff856923','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (14,1,172,4,NULL,'2017-03-04 00:00:00',171);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',14,'345a3e034220a1e3d0c3b99f5f5fd6c7','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (15,40,217,1,NULL,'2017-03-11 00:00:00',153);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',15,'6121d90ea99ee4153fdab6773aacff41','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (16,22,86,5,NULL,'2017-03-11 00:00:00',157);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',16,'7f06ead40e41c6e023ab2bae81a95a2a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (17,22,61,3,NULL,'2017-03-14 00:00:00',158);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',17,'9b4e92e87a1337577ccfe9cdecdebc17','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (18,40,207,5,NULL,'2017-03-14 00:00:00',155);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',18,'711a447b4f9e4d27823949fc21275606','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (19,40,229,5,NULL,'2017-03-14 00:00:00',154);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',19,'dcdf85835c2bf7d1a9242933ba5aa356','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (20,78,114,5,NULL,'2017-03-15 00:00:00',111);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',20,'7c04d502372266eb3fd0ab614f4c9182','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (21,1,90,4,NULL,'2017-03-15 00:00:00',172);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',21,'7308a913583fe28d7a1660fcb7c6d18d','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (22,75,152,5,NULL,'2017-03-18 00:00:00',132);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',22,'2f832e1059b126da8db2ecec44a64f95','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (23,64,177,4,NULL,'2017-03-18 00:00:00',19);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',23,'216d156ff0186cdcaf8706be4df41f77','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (24,53,98,5,NULL,'2017-03-22 00:00:00',118);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',24,'76cd7c127d9c8153c6e7957317aef743','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (25,53,218,3,NULL,'2017-03-23 00:00:00',117);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',25,'6822b8f3a5bcf2a3448d05643efce469','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (26,47,175,1,NULL,'2017-03-29 00:00:00',120);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',26,'497babc32d838884766f030100f0be94','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (27,47,88,5,NULL,'2017-04-01 00:00:00',122);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',27,'7fa42a257fe4e87f08d10267e50ef299','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (28,88,111,1,NULL,'2017-04-04 00:00:00',73);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',28,'c0c0ecd7efd59bb1e29173784f2abcf0','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (29,47,145,4,NULL,'2017-04-05 00:00:00',121);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',29,'4367538deb73484efa7d88b6c49c6652','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (30,78,183,5,NULL,'2017-04-06 00:00:00',112);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',30,'a9d692f6a6d5a37d603d4e5cd8d1a58f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (31,17,83,5,NULL,'2017-04-11 00:00:00',149);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',31,'251823a2596281fc39e4f9e4fc1f43f3','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (32,88,160,5,NULL,'2017-04-12 00:00:00',74);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',32,'dc2f83e182b5fe68a8f0ba9b26d3cef5','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (33,19,118,4,NULL,'2017-04-13 00:00:00',164);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',33,'154076e76183157a3c0fe95b698e9fde','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (34,22,134,2,NULL,'2017-04-20 00:00:00',159);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',34,'1219254b06710d87180a40afcb37da20','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (35,54,236,3,NULL,'2017-04-21 00:00:00',161);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',35,'d97bf72b314a0dd0aa5d014ffcf93972','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (36,22,242,4,NULL,'2017-05-03 00:00:00',160);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',36,'45ac5b3f1448755d9bd7cec40a6070e5','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (37,88,167,5,NULL,'2017-05-03 00:00:00',76);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',37,'abd12f77ef2f5377d03c163385107e84','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (38,53,260,1,NULL,'2017-05-04 00:00:00',119);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',38,'0423ae2a605ec70a83e882496c13c7cc','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (39,75,241,1,NULL,'2017-05-05 00:00:00',133);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',39,'b2253bbad8b5eac2bdc94b8bfa401938','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (40,19,170,5,NULL,'2017-05-11 00:00:00',165);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',40,'05af9f5e7b145509dffdf39d173e47b8','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (41,88,103,5,NULL,'2017-05-12 00:00:00',75);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',41,'5073abd0a35317203121e5c5992098a4','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (42,78,225,5,NULL,'2017-05-12 00:00:00',113);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',42,'1c8d654682ff82692800bf151632806f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (43,75,150,2,NULL,'2017-05-14 00:00:00',134);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',43,'08bf1042f44f3a8fd86391ccdaf2c3ae','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (44,62,151,1,NULL,'2017-05-17 00:00:00',91);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',44,'3d190945474b7c3e2abd697b94dc86a2','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (45,75,165,2,NULL,'2017-05-22 00:00:00',135);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',45,'d3ab3abdad3c74e96299296cfd59b003','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (46,24,199,5,NULL,'2017-05-25 00:00:00',127);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',46,'ce15c10a0ca0a5d386cf1dd9612a2607','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (47,78,72,5,NULL,'2017-05-25 00:00:00',114);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',47,'7f67a148252495409a7b0a00b0fd0f8f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (48,74,191,5,NULL,'2017-05-27 00:00:00',195);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',48,'970b18be9149ecf0711fa646bfcfc7f2','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (49,74,179,3,NULL,'2017-05-30 00:00:00',196);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',49,'6c491e292cb1acdd35800b6ec1f573c8','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (50,59,73,4,NULL,'2017-06-01 00:00:00',69);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',50,'f129a1ca0c95e0f3f636de5806f5a6ff','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (51,73,81,5,NULL,'2017-06-06 00:00:00',168);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',51,'f8d86122de1569631ce1c0272306bdf5','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (52,18,250,5,NULL,'2017-06-07 00:00:00',86);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',52,'093d1c1d1e5bf2a802375abef6f3609e','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (53,18,192,4,NULL,'2017-06-13 00:00:00',87);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',53,'eb39773bb1847c8eb1c07e204a6d113b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (54,5,155,5,NULL,'2017-06-13 00:00:00',41);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',54,'a6ad01f841625206ec3f12745e3ce917','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (55,18,84,1,NULL,'2017-06-13 00:00:00',88);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',55,'0b00941c6eac6a6ab86086768dc6af01','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (56,18,60,4,NULL,'2017-06-17 00:00:00',89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',56,'2dc0f63cb127043d20ba2a88cdede369','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (57,72,135,5,NULL,'2017-07-19 00:00:00',201);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',57,'15a2a57609c2473059a9df17ff231a75','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (58,16,239,5,NULL,'2017-08-05 00:00:00',198);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',58,'374b7b2d3ea0a96efdb987cb1234e476','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (59,10,256,5,NULL,'2017-08-10 00:00:00',34);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',59,'4824819f61a00177cae14704694f5f2a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (60,24,198,5,NULL,'2017-08-16 00:00:00',128);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',60,'b0611ce5526d4e0f9e8b6962f8061346','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (61,23,206,5,NULL,'2017-08-26 00:00:00',187);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',61,'eb401136be88572963fdcca3b5fe19e3','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (62,74,181,5,NULL,'2017-08-26 00:00:00',197);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',62,'4c3b0330bfa40e3eceeab6968190a865','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (63,54,246,5,NULL,'2017-08-26 00:00:00',162);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',63,'3d9db1dbc3b75adb9611f8c96bbf3766','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (64,8,214,5,NULL,'2017-08-31 00:00:00',177);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',64,'1e4309ceb6f99eefb1bf14a352995ec4','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (65,86,63,5,NULL,'2017-09-04 00:00:00',156);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',65,'44b33be7e06ccc9291d9282a00df5d85','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (66,64,171,4,NULL,'2017-09-06 00:00:00',20);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',66,'23fadcea359d18a51236c6082c9eb2ee','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (67,37,205,1,NULL,'2017-09-09 00:00:00',56);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',67,'17b8e11b72cd14fde38bfb145e694043','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (68,49,216,2,NULL,'2017-09-15 00:00:00',150);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',68,'3b0465a7dd6c015a69c6966194c8ddc8','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (69,67,109,5,NULL,'2017-09-19 00:00:00',173);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',69,'8edeea1eb41ab63c99ae146b17bafa93','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (70,25,252,5,NULL,'2017-09-20 00:00:00',167);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',70,'a76f177a0194df4273b79cfa95067343','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (71,89,176,3,NULL,'2017-09-28 00:00:00',131);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',71,'72fc0c9262763d7a6b47cee12ecdbf96','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (72,44,219,4,NULL,'2017-10-05 00:00:00',35);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',72,'fb2949ab072ba42ff17b589ab3d076ff','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (73,24,127,5,NULL,'2017-10-06 00:00:00',129);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',73,'b0ee4699306c7645dcefb333c3dbf1c6','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (74,67,116,5,NULL,'2017-10-06 00:00:00',174);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',74,'6e5309b1580127701700c80d5bfb01dc','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (75,44,69,5,NULL,'2017-10-12 00:00:00',36);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',75,'f61990e17b8e147bd27d7c441036f2ab','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (76,23,247,5,NULL,'2017-10-17 00:00:00',188);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',76,'f421e36c1cbf6f3cbef5023a017a9580','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (77,8,193,4,NULL,'2017-10-18 00:00:00',178);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',77,'bf1cd0a2f298b0b5b67cf2208efdbb5c','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (78,67,249,5,NULL,'2017-10-18 00:00:00',175);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',78,'8478dccee50bd1ac3c308ac47bbcf85f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (79,64,200,4,NULL,'2017-10-21 00:00:00',21);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',79,'adce949008adb17b9ed6d64b374ceaff','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (80,27,140,4,NULL,'2017-10-21 00:00:00',138);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',80,'4ed1563ae2945e01a59aeb5444444eb0','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (81,33,234,1,NULL,'2017-11-02 00:00:00',142);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',81,'7ab8bc03c167aa7f8ae51ce8ce302b0a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (82,8,128,5,NULL,'2017-11-03 00:00:00',179);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',82,'fda26b1341acfa80d13e9c222546644d','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (83,69,215,4,NULL,'2017-11-04 00:00:00',102);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',83,'cd76b122245a3b133333b18a7bb9e2ba','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (84,27,163,3,NULL,'2017-11-04 00:00:00',139);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',84,'20b91584843e17aeebc0b3ed69ece47f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (85,67,117,5,NULL,'2017-11-08 00:00:00',176);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',85,'e070b3cc6bc4eb51c5f1d57ceb53ee29','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (86,27,66,5,NULL,'2017-11-10 00:00:00',140);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',86,'d7737e1cce216b8002ee747c6c442796','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (87,21,70,5,NULL,'2017-11-14 00:00:00',79);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',87,'4b73c06bc4cdb8cfbb49e8e7cdf5e1cd','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (88,60,253,4,NULL,'2017-11-15 00:00:00',104);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',88,'36552566d6909edf6ba5e1ef9b41d44e','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (89,44,233,5,NULL,'2017-11-17 00:00:00',38);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',89,'f7fad6ef6e37fbc06c117cf5e436e6c6','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (90,37,158,1,NULL,'2017-11-18 00:00:00',57);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',90,'75f538af23bfa022fc13128379278ab8','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (91,11,186,4,NULL,'2017-11-24 00:00:00',39);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',91,'d4fac432cb412c126b3941584cb28274','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (92,21,119,4,NULL,'2017-11-24 00:00:00',80);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',92,'8b4aaeb132cf93a714351d1104c332f5','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (93,44,168,5,NULL,'2017-11-25 00:00:00',37);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',93,'5f6109c3105f563d58a23f5c93330501','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (94,79,185,4,NULL,'2017-11-25 00:00:00',11);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',94,'dbab814b566f82dab9fb89ae6b5001ac','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (95,33,212,5,NULL,'2017-11-30 00:00:00',143);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',95,'1338c803f33132cd2a61ce6ed883f417','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (96,85,91,4,NULL,'2017-12-01 00:00:00',200);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',96,'794393e3d972c8769fb3e12735114089','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (97,9,245,5,NULL,'2017-12-02 00:00:00',26);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',97,'d2d04f94d8006cdf8fe4b23b6a4f5626','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (98,9,240,5,NULL,'2017-12-05 00:00:00',27);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',98,'ff8960015a06890a97c8707c0f1fc890','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (99,11,131,4,NULL,'2017-12-05 00:00:00',40);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',99,'1ee1e6b29fadd9c04ad5a8621da01bc0','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (100,70,258,1,NULL,'2017-12-06 00:00:00',106);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',100,'86e3b662ffe61311612d5ee7c904abf0','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (101,33,108,5,NULL,'2017-12-07 00:00:00',144);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',101,'2c9b0f9a1224d184cdab0acea6b892e5','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (102,54,124,4,NULL,'2017-12-08 00:00:00',163);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',102,'d9eabac2c0e62d3ff06eedeaa1e52f67','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (103,41,173,4,NULL,'2017-12-08 00:00:00',72);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',103,'3ecc5d3cb0bc1bbf88d92333acb65a00','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (104,49,126,1,NULL,'2017-12-12 00:00:00',151);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',104,'d346a8706243f6153b1b03919561ae1b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (105,81,204,1,NULL,'2017-12-13 00:00:00',123);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',105,'81aae8ed71e002e1b101c896312e33a3','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (106,68,232,5,NULL,'2017-12-19 00:00:00',48);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',106,'8820f30018e01ff41ed4057f646e9501','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (107,21,138,5,NULL,'2017-12-21 00:00:00',81);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',107,'899790c616533ff6c6ed2427b8891546','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (108,27,142,1,NULL,'2017-12-22 00:00:00',141);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',108,'c4aa3952af431d1e99b0608de0dedb5a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (109,31,251,5,NULL,'2017-12-28 00:00:00',137);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',109,'d4ebce773b272ec144fd87d8312da074','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (110,30,190,5,NULL,'2017-12-28 00:00:00',189);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',110,'57fc4d4b81aae0e13ec68e674e8a6c71','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (111,3,100,1,NULL,'2018-01-09 00:00:00',52);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',111,'833d741a69224faa77ce2414bdcef78c','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (112,6,148,5,NULL,'2018-01-10 00:00:00',2);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',112,'6cc7ced4dcd37fd53e8e331cbde84ae1','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (113,42,78,1,NULL,'2018-01-11 00:00:00',124);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',113,'5529acddc897789bbcd813ca0bbdfd86','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (114,4,195,5,NULL,'2018-01-23 00:00:00',191);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',114,'c72bb2ac0b37b74ce3185fc051f755be','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (115,36,237,3,NULL,'2018-01-24 00:00:00',85);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',115,'2953765ae8fb89aae67e3407c6b77819','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (116,52,130,3,NULL,'2018-01-24 00:00:00',109);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',116,'b28a7b00febe6bd205877476a23b1381','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (117,52,99,2,NULL,'2018-01-25 00:00:00',108);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',117,'bda01c24e7c52136cd6845f33764db9d','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (118,6,82,4,NULL,'2018-01-26 00:00:00',1);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',118,'9cfbfd04bd1b58f1bcf96c1b5955626d','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (119,82,261,3,NULL,'2018-01-26 00:00:00',10);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',119,'31fd3cc5e688fae302383de72ebcbe0b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (120,3,202,3,NULL,'2018-01-30 00:00:00',53);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',120,'3a8ad9a305e3cdd367e1b1c837562065','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (121,4,79,3,NULL,'2018-01-30 00:00:00',192);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',121,'e8ac6ae65a51fc2ed8cb867c78e28258','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (122,6,96,5,NULL,'2018-01-30 00:00:00',4);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',122,'6e35feac0f9b1664641388049e8a2553','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (123,79,230,5,NULL,'2018-01-30 00:00:00',12);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',123,'3e9a3434ebb9c4c30f6ecd81affa4f5a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (124,6,209,4,NULL,'2018-01-30 00:00:00',3);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',124,'5ccc5d628f753cc19027605e90679019','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (125,52,95,5,NULL,'2018-02-01 00:00:00',110);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',125,'af55e9abe0f514c0422c72a100b31648','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (126,14,125,5,NULL,'2018-02-06 00:00:00',105);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',126,'6727ba6672ea605e8da7c6457687e8c2','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (127,4,65,3,NULL,'2018-02-16 00:00:00',193);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',127,'7dd542cbed64e83a78d4944ce5ecd5dc','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (128,21,189,4,NULL,'2018-02-17 00:00:00',82);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',128,'da3f6dd86656feeb6f06c76d0d055f72','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (129,3,144,5,NULL,'2018-02-17 00:00:00',54);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',129,'e74c1ef059f75189c6c30bc69fba6629','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (130,56,208,3,NULL,'2018-02-18 00:00:00',126);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',130,'4c10f1b69545ff87797299bc8a9f1e2b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (131,20,211,5,NULL,'2018-02-21 00:00:00',51);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',131,'a0b607355c55f96f976655f6b28f1265','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (132,35,101,5,NULL,'2018-02-24 00:00:00',96);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',132,'4bcd1d28b37e394c77aa246fbdab256e','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (133,3,121,5,NULL,'2018-02-27 00:00:00',55);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',133,'420cbbaf26551d24408164025b017d16','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (134,29,210,5,NULL,'2018-02-28 00:00:00',62);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',134,'2fab803815e554c668afc81446750f66','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (135,83,147,3,NULL,'2018-02-28 00:00:00',93);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',135,'ecb986a1711b7e0f971660f0e810a309','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (136,71,194,1,NULL,'2018-03-01 00:00:00',45);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',136,'0bb0275b3ba4ff9c8d8937908029c5d1','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (137,15,93,4,NULL,'2018-03-03 00:00:00',70);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',137,'1b711c45da5a15840adf1a25482d2d1a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (138,63,123,5,NULL,'2018-03-06 00:00:00',77);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',138,'403b477c3386fb802f7d7d97df88fbce','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (139,29,80,5,NULL,'2018-03-06 00:00:00',61);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',139,'c41020d81ce29baacecf6c97e025e18c','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (140,61,228,4,NULL,'2018-03-08 00:00:00',50);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',140,'a3c8b9f11e3514e1357b59228a5a2199','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (141,55,231,5,NULL,'2018-03-09 00:00:00',84);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',141,'4b03a7d041388b8b1b4ce0176be1a6da','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (142,65,136,5,NULL,'2018-03-09 00:00:00',13);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',142,'c437b6cb79213b855c7ea470268527b6','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (143,65,162,5,NULL,'2018-03-10 00:00:00',15);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',143,'80e641a11e56f04c1ad469d5645fdfde','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (144,71,188,3,NULL,'2018-03-15 00:00:00',44);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',144,'664ca2fb368f6ac0525434032ab15313','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (145,65,235,5,NULL,'2018-03-15 00:00:00',14);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',145,'8a068b668569bdf537d9ef5f8244b641','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (146,65,196,2,NULL,'2018-03-15 00:00:00',16);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',146,'26a8c84bfbb79cdc24bfe22fbc616593','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (147,77,68,3,NULL,'2018-03-16 00:00:00',202);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',147,'a1f393b22952b24246dfe2e43c2623bd','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (148,29,169,3,NULL,'2018-03-17 00:00:00',64);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',148,'dc5e213c214c73278a56023072e3f748','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (149,29,254,5,NULL,'2018-03-18 00:00:00',63);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',149,'3661f285da286dc74170eba668bc8d92','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (150,9,187,5,NULL,'2018-03-20 00:00:00',28);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',150,'f1611d49983583852084df26646d8a17','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (151,7,129,1,NULL,'2018-03-21 00:00:00',125);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',151,'128a735b2343028678544f7254b81c6b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (152,4,122,3,NULL,'2018-03-21 00:00:00',194);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',152,'3bde5a2d5063c9da7ab6076dd50fd32b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (153,51,197,5,NULL,'2018-03-23 00:00:00',190);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',153,'a8332b6d23190bdcbf06da01a7707ca7','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (154,71,97,1,NULL,'2018-03-25 00:00:00',46);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',154,'6ac48f6b99cdced66e3a0b027e381e98','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (155,35,224,5,NULL,'2018-03-29 00:00:00',97);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',155,'7ea08db468643c2305022ee1b8f842d3','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (156,83,213,1,NULL,'2018-03-29 00:00:00',94);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',156,'8865969b57001ecdf1e67b27f46e4a89','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (157,2,156,5,NULL,'2018-03-29 00:00:00',30);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',157,'71e996dbe4e458c0d48c6c67e23522d3','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (158,71,220,1,NULL,'2018-04-06 00:00:00',47);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',158,'bb494afa424c413a384b1e548c98b82c','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (159,87,174,1,NULL,'2018-04-25 00:00:00',58);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',159,'4eaefa6ae4da462db720de6315e8f8df','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (160,66,203,5,NULL,'2018-04-26 00:00:00',22);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',160,'dd64a0795653ccbf535c4fe5b89f12e7','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (161,26,222,5,NULL,'2018-05-04 00:00:00',67);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',161,'346366aa8f06f93df6ba775332d8477b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (162,66,120,4,NULL,'2018-05-04 00:00:00',24);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',162,'34038d478bf82bddccf23c9ee4289fc1','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (163,26,259,5,NULL,'2018-05-06 00:00:00',66);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',163,'092cd9df2f191d371caba7977fcdf982','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (164,24,139,5,NULL,'2018-05-08 00:00:00',130);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',164,'03e6644b0dbc179f5cd992dc1ba61179','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (165,66,227,5,NULL,'2018-05-09 00:00:00',23);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',165,'b795c8243d5018238bf65f350553aec9','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (166,69,143,5,NULL,'2018-05-09 00:00:00',103);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',166,'530780aff6e6e975b7d27dbeb9364edf','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (167,2,201,1,NULL,'2018-05-10 00:00:00',31);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',167,'7c1c5966a45085e0e06acfe1fcebc2ea','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (168,9,62,4,NULL,'2018-05-13 00:00:00',29);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',168,'296a5a89eb1b004f7ce144bd19ac84d7','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (169,50,223,5,NULL,'2018-05-15 00:00:00',83);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',169,'b074929472f2721ce6382ef631ac7b5f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (170,26,141,3,NULL,'2018-05-16 00:00:00',68);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',170,'f274839a3b3d940e97eaa264f110a776','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (171,26,77,1,NULL,'2018-05-18 00:00:00',65);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',171,'46df38af47163bd32b83e97e95498b9d','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (172,2,248,5,NULL,'2018-05-22 00:00:00',32);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',172,'ea701970ef4d149eb3563d2237d9a4ff','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (173,80,161,3,NULL,'2018-06-05 00:00:00',199);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',173,'90e08dc058c0d5aef5584581df447dd1','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (174,15,146,4,NULL,'2018-06-09 00:00:00',71);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',174,'2d42213ba7e168b249383b108c2f6262','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (175,66,226,2,NULL,'2018-06-09 00:00:00',25);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',175,'272ba9584b25a407590763f66ed3d7d8','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (176,83,157,5,NULL,'2018-06-19 00:00:00',95);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',176,'b85a008f69f9c6398130fd43cff195bb','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (177,90,102,5,NULL,'2018-06-26 00:00:00',17);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',177,'2cccc5bf902031b10d7a3e8760fed8b9','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (178,12,255,5,NULL,'2018-06-29 00:00:00',180);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',178,'c2aa1cfe7ec7e57ef01153b86af55823','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (179,32,67,4,NULL,'2018-07-03 00:00:00',92);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',179,'7701a69f9860c1f7e121ddd10602df43','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (180,12,166,5,NULL,'2018-07-07 00:00:00',181);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',180,'57b2500ffb8dd7296ea69abe2196b5fa','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (181,39,92,5,NULL,'2018-07-10 00:00:00',136);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',181,'c3ea26509a2a50d3ecc7a7322ff49f6f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (182,34,64,3,NULL,'2018-07-11 00:00:00',184);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',182,'184cd314ec0c4235e93d9ff3faeb6c6f','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (183,13,94,1,NULL,'2018-07-11 00:00:00',5);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',183,'bf52bf7d943af102277ca0814c718f65','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (184,12,132,5,NULL,'2018-07-12 00:00:00',182);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',184,'db68bf1403035b05dd19ad5c339dcf38','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (185,12,110,4,NULL,'2018-07-12 00:00:00',183);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',185,'c14dacc8a1cd7bbbe585c409d59c058a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (186,46,178,4,NULL,'2018-07-12 00:00:00',8);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',186,'d1706e7fbde9d6d95f5a3f4f72cfed6b','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (187,2,238,5,NULL,'2018-07-13 00:00:00',33);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',187,'8f9cb04ac6e8f0fc8109b5f3639ceb8a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (188,76,137,5,NULL,'2018-07-25 00:00:00',43);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',188,'28493d3e4bfbe85a8594edfc35911b82','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (189,13,76,5,NULL,'2018-07-28 00:00:00',6);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',189,'c7316a5f90c11c5bebdffa9b5d0522bc','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (190,48,164,5,NULL,'2018-08-08 00:00:00',90);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',190,'49b52fae442c0de0819cccd35beea491','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (191,84,71,5,NULL,'2018-08-11 00:00:00',49);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',191,'7629603f1f362dd403eb621d7653c896','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (192,46,85,5,NULL,'2018-08-15 00:00:00',9);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',192,'c119c6c509b0c674ef92196e3bb186d2','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (193,34,180,3,NULL,'2018-08-18 00:00:00',185);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',193,'de292a99e33f4dd61cd09fa514e079f9','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (194,45,104,4,NULL,'2018-08-21 00:00:00',60);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',194,'af258691f77441234fc29eb0ac238844','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (195,43,74,5,NULL,'2018-08-21 00:00:00',7);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',195,'f6a2fc66fbe47bff6d92f65bcb9933f7','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (196,45,243,1,NULL,'2018-08-23 00:00:00',59);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',196,'353a4b1f5adad77779f34e57ae42d98a','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (197,34,184,1,NULL,'2018-08-24 00:00:00',186);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',197,'aa06519a57b802f420fd54410ad60613','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `review` (`review_id`,`product_id`,`user_id`,`rating`,`comment`,`review_date`,`order_item_id`) VALUES (198,28,113,5,NULL,'2018-08-31 00:00:00',78);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('review',198,'12588003a92c76aefda4b34695db04ce','Olist order rating mapped to single item; original comment omitted');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (1,182,38,23,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2016-10-21 21:19:32','Open',115);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',1,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (2,159,17,4,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-02-21 07:02:23','Open',147);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',2,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (3,229,40,4,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-03-12 14:53:38','Open',154);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',3,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (4,152,75,25,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-03-26 12:10:44','Open',132);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',4,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (5,134,22,4,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-04-15 21:10:08','Open',159);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',5,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (6,167,88,21,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-05-03 16:38:00','Open',76);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',6,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (7,179,74,28,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-05-28 11:03:38','Open',196);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',7,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (8,60,18,32,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-06-16 21:39:00','Open',89);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',8,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (9,171,64,34,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-09-03 17:58:10','Open',20);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',9,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (10,109,67,31,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-09-26 14:27:03','Open',173);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',10,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (11,193,8,35,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-10-23 19:38:30','Open',178);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',11,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (12,158,37,45,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-11-14 13:17:19','Open',57);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',12,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (13,185,79,25,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-11-30 22:02:40','Open',11);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',13,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (14,245,9,3,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-12-08 23:51:56','Open',26);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',14,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (15,190,30,51,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2017-12-31 12:38:21','Open',189);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',15,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (16,209,6,2,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-01-25 15:20:50','Open',3);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',16,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (17,95,52,27,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-02-04 16:32:51','Open',110);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',17,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (18,80,29,36,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-02-21 13:58:35','Open',61);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',18,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (19,231,55,52,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-03-07 10:11:39','Open',84);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',19,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (20,129,7,55,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-03-14 12:44:18','Open',125);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',20,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (21,156,2,47,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-04-04 18:26:33','Open',30);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',21,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (22,139,24,18,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-05-10 14:44:51','Open',130);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',22,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (23,248,2,47,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-05-30 19:20:50','Open',32);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',23,NULL,'Entire complaint synthetic');
INSERT INTO `complaint` (`complaint_id`,`user_id`,`product_id`,`seller_id`,`complaint_type`,`description`,`submitted_date`,`status`,`order_id`) VALUES (24,92,39,37,'Demonstration issue','Synthetic complaint for interface testing; not an actual allegation.','2018-07-08 17:36:05','Open',136);
INSERT INTO `dataset_provenance` (`entity_type`,`entity_id`,`source_id`,`notes`) VALUES ('complaint',24,NULL,'Entire complaint synthetic');
ALTER TABLE review MODIFY order_item_id INT NOT NULL, ADD UNIQUE KEY uq_review_item (order_item_id);
ALTER TABLE complaint MODIFY order_id INT NOT NULL;
