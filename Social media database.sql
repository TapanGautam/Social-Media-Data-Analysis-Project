CREATE DATABASE MarketingAnalyticsDB;
USE MarketingAnalyticsDB;
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(20),
    gender VARCHAR(10),
    age INT,
    country VARCHAR(50),
    city VARCHAR(50),
    signup_date DATETIME,
    last_login DATETIME,
    device_type VARCHAR(50),
    os VARCHAR(50),
    browser VARCHAR(50),
    acquisition_channel VARCHAR(50), -- Organic, Paid, Referral
    customer_segment VARCHAR(50), -- New, Returning, VIP
    lifetime_value DECIMAL(12,2)
);
CREATE TABLE Campaigns (
    campaign_id INT PRIMARY KEY,
    campaign_name VARCHAR(150),
    platform VARCHAR(50), -- Facebook, Instagram
    campaign_type VARCHAR(50), -- Awareness, Conversion
    objective VARCHAR(50),
    start_date DATE,
    end_date DATE,
    total_budget DECIMAL(12,2),
    daily_budget DECIMAL(10,2),
    bidding_strategy VARCHAR(50),
    target_audience VARCHAR(100),
    status VARCHAR(50)
);
CREATE TABLE Ad_Sets (
    ad_set_id INT PRIMARY KEY,
    campaign_id INT,
    audience_type VARCHAR(100), -- Lookalike, Custom
    age_group VARCHAR(20),
    gender_target VARCHAR(10),
    placement VARCHAR(50), -- Feed, Stories
    bid_amount DECIMAL(10,2),
    optimization_goal VARCHAR(50)
);
CREATE TABLE Ads (
    ad_id INT PRIMARY KEY,
    ad_set_id INT,
    ad_name VARCHAR(150),
    creative_type VARCHAR(50), -- Video, Image, Carousel
    headline VARCHAR(200),
    call_to_action VARCHAR(50),
    launch_date DATETIME,
    status VARCHAR(50)
);
CREATE TABLE Ad_Performance (
    performance_id INT PRIMARY KEY,
    ad_id INT,
    date DATE,
    impressions INT,
    clicks INT,
    ctr DECIMAL(5,2),
    cpc DECIMAL(10,2),
    spend DECIMAL(12,2),
    conversions INT,
    revenue DECIMAL(12,2)
);
CREATE TABLE Website_Sessions (
    session_id INT PRIMARY KEY,
    user_id INT,
    session_start DATETIME,
    session_end DATETIME,
    session_duration INT,
    traffic_source VARCHAR(50),
    campaign_id INT,
    ad_id INT,
    landing_page VARCHAR(200),
    bounce_flag BOOLEAN,
    pages_viewed INT,
    device VARCHAR(50),
    geo_location VARCHAR(100)
);
CREATE TABLE Page_Views (
    page_view_id INT PRIMARY KEY,
    session_id INT,
    user_id INT,
    page_url VARCHAR(200),
    page_category VARCHAR(50), -- Home, Product, Cart, Checkout
    entry_page BOOLEAN,
    exit_page BOOLEAN,
    time_spent_seconds INT,
    scroll_percentage INT,
    click_events INT,
    view_timestamp DATETIME
);
CREATE TABLE Events (
    event_id INT PRIMARY KEY,
    user_id INT,
    session_id INT,
    event_type VARCHAR(100), -- Add_to_cart, Wishlist, Checkout_start
    event_value DECIMAL(10,2),
    product_id INT,
    event_timestamp DATETIME
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    brand VARCHAR(100),
    price DECIMAL(10,2),
    cost DECIMAL(10,2),
    margin DECIMAL(10,2),
    stock INT,
    rating DECIMAL(3,2)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATETIME,
    total_amount DECIMAL(12,2),
    discount_amount DECIMAL(10,2),
    tax_amount DECIMAL(10,2),
    shipping_cost DECIMAL(10,2),
    net_amount DECIMAL(12,2),
    payment_method VARCHAR(50),
    order_status VARCHAR(50),
    delivery_status VARCHAR(50),
    campaign_id INT
);
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    discount DECIMAL(10,2),
    final_price DECIMAL(10,2)
);
CREATE TABLE Funnel_Tracking (
    funnel_id INT PRIMARY KEY,
    user_id INT,
    session_id INT,
    stage VARCHAR(50), -- Landing, Product, Cart, Checkout, Purchase
    stage_time DATETIME,
    drop_off_flag BOOLEAN
);
INSERT INTO Users VALUES
(1,'Rahul','Sharma','rahul1@gmail.com','9000000001','Male',28,'India','Delhi','2024-01-10','2026-03-01','Mobile','Android','Chrome','Paid','New',1200),
(2,'Priya','Verma','priya2@gmail.com','9000000002','Female',25,'India','Mumbai','2024-02-15','2026-03-02','Desktop','Windows','Edge','Organic','Returning',3500),
(3,'Amit','Patel','amit3@gmail.com','9000000003','Male',32,'India','Ahmedabad','2024-03-12','2026-03-03','Mobile','iOS','Safari','Paid','VIP',8000),
(4,'Neha','Singh','neha4@gmail.com','9000000004','Female',29,'India','Bangalore','2024-04-20','2026-03-01','Tablet','Android','Chrome','Referral','New',900),
(5,'Arjun','Reddy','arjun5@gmail.com','9000000005','Male',35,'India','Hyderabad','2024-05-10','2026-03-04','Desktop','Windows','Chrome','Paid','VIP',12000),
(6,'Karan','Mehta','k6@gmail.com','9000000006','Male',30,'India','Pune','2024-06-11','2026-03-05','Mobile','Android','Chrome','Organic','Returning',4200),
(7,'Sneha','Iyer','s7@gmail.com','9000000007','Female',27,'India','Chennai','2024-07-12','2026-03-06','Mobile','iOS','Safari','Paid','New',1100),
(8,'Rohit','Das','r8@gmail.com','9000000008','Male',31,'India','Kolkata','2024-08-13','2026-03-07','Desktop','Windows','Edge','Referral','Returning',5000),
(9,'Anjali','Kapoor','a9@gmail.com','9000000009','Female',26,'India','Delhi','2024-09-14','2026-03-08','Mobile','Android','Chrome','Paid','VIP',9000),
(10,'Vikas','Yadav','v10@gmail.com','9000000010','Male',34,'India','Lucknow','2024-10-15','2026-03-09','Tablet','Android','Chrome','Organic','New',1500),
(11,'Pooja','Shah','p11@gmail.com','9000000011','Female',29,'India','Surat','2024-11-16','2026-03-10','Mobile','iOS','Safari','Paid','Returning',3800),
(12,'Manish','Gupta','m12@gmail.com','9000000012','Male',33,'India','Jaipur','2024-12-17','2026-03-11','Desktop','Windows','Chrome','Referral','VIP',10000),
(13,'Riya','Sen','r13@gmail.com','9000000013','Female',24,'India','Kolkata','2025-01-01','2026-03-12','Mobile','Android','Chrome','Organic','New',800),
(14,'Deepak','Joshi','d14@gmail.com','9000000014','Male',36,'India','Bhopal','2025-01-05','2026-03-13','Desktop','Windows','Edge','Paid','VIP',15000),
(15,'Nikita','Arora','n15@gmail.com','9000000015','Female',28,'India','Delhi','2025-01-10','2026-03-14','Mobile','iOS','Safari','Referral','Returning',6000),
(16,'Suresh','Naik','s16@gmail.com','9000000016','Male',40,'India','Goa','2025-01-15','2026-03-15','Tablet','Android','Chrome','Organic','New',2000),
(17,'Kavya','Menon','k17@gmail.com','9000000017','Female',27,'India','Kochi','2025-01-20','2026-03-16','Mobile','iOS','Safari','Paid','VIP',11000),
(18,'Ajay','Mishra','a18@gmail.com','9000000018','Male',38,'India','Varanasi','2025-01-25','2026-03-17','Desktop','Windows','Chrome','Organic','Returning',4500),
(19,'Divya','Nair','d19@gmail.com','9000000019','Female',31,'India','Trivandrum','2025-02-01','2026-03-18','Mobile','Android','Chrome','Paid','VIP',9500),
(20,'Sameer','Khan','s20@gmail.com','9000000020','Male',29,'India','Mumbai','2025-02-05','2026-03-19','Desktop','Windows','Edge','Referral','New',1300);

INSERT INTO Campaigns VALUES
(101,'Summer Sale','Facebook','Conversion','Sales','2025-06-01','2025-06-30',50000,2000,'CPC','18-35','Active'),
(102,'Festive Offer','Instagram','Awareness','Traffic','2025-10-01','2025-10-20',30000,1500,'CPM','20-40','Active'),
(103,'Clearance','Facebook','Conversion','Sales','2025-11-01','2025-11-15',40000,1800,'CPA','All','Paused'),
(104,'Winter Deals','Instagram','Conversion','Sales','2025-12-01','2025-12-31',60000,2500,'CPC','18-45','Active'),
(105,'New Year Blast','Facebook','Awareness','Traffic','2026-01-01','2026-01-10',20000,1000,'CPM','All','Active'),
(106,'Republic Sale','Instagram','Conversion','Sales','2026-01-20','2026-01-30',45000,2000,'CPA','18-40','Active'),
(107,'Valentine Special','Facebook','Conversion','Sales','2026-02-01','2026-02-14',35000,1500,'CPC','20-35','Active'),
(108,'Spring Launch','Instagram','Awareness','Traffic','2026-02-15','2026-02-28',30000,1200,'CPM','18-30','Active'),
(109,'Flash Sale','Facebook','Conversion','Sales','2026-03-01','2026-03-05',25000,1500,'CPA','All','Active'),
(110,'Mega Discount','Instagram','Conversion','Sales','2026-03-06','2026-03-15',55000,2200,'CPC','18-50','Active'),
(111,'Back to School','Facebook','Awareness','Traffic','2025-07-01','2025-07-10',15000,800,'CPM','18-25','Paused'),
(112,'Diwali Dhamaka','Instagram','Conversion','Sales','2025-10-25','2025-11-05',70000,3000,'CPA','All','Active'),
(113,'Black Friday','Facebook','Conversion','Sales','2025-11-25','2025-11-30',80000,3500,'CPC','All','Active'),
(114,'Cyber Monday','Instagram','Conversion','Sales','2025-12-01','2025-12-02',60000,3000,'CPC','All','Active'),
(115,'Year End Sale','Facebook','Conversion','Sales','2025-12-20','2025-12-31',65000,2800,'CPA','All','Active'),
(116,'App Install','Instagram','Awareness','App','2026-01-05','2026-01-20',30000,1500,'CPM','18-40','Active'),
(117,'Brand Awareness','Facebook','Awareness','Reach','2026-02-01','2026-02-20',20000,1000,'CPM','All','Active'),
(118,'Lead Generation','Instagram','Conversion','Leads','2026-02-10','2026-02-28',40000,1800,'CPL','25-45','Active'),
(119,'Retargeting','Facebook','Conversion','Sales','2026-03-01','2026-03-20',50000,2000,'CPA','All','Active'),
(120,'Influencer Push','Instagram','Awareness','Reach','2026-03-10','2026-03-25',45000,2000,'CPM','18-35','Active');

INSERT INTO Ad_Sets VALUES
(201,101,'Lookalike','18-30','Male','Feed',20,'Conversions'),
(202,101,'Custom','25-40','Female','Stories',25,'Clicks'),
(203,102,'Custom','20-35','All','Reels',15,'Traffic'),
(204,103,'Lookalike','30-45','Male','Feed',18,'Conversions'),
(205,104,'Custom','18-28','Female','Stories',22,'Clicks'),
(206,105,'Lookalike','22-35','All','Feed',19,'Traffic'),
(207,106,'Custom','25-45','Male','Reels',21,'Conversions'),
(208,107,'Lookalike','18-30','Female','Stories',23,'Clicks'),
(209,108,'Custom','20-40','All','Feed',17,'Traffic'),
(210,109,'Lookalike','25-35','Male','Reels',20,'Conversions'),
(211,110,'Custom','30-50','Female','Feed',24,'Clicks'),
(212,111,'Lookalike','18-25','All','Stories',15,'Traffic'),
(213,112,'Custom','20-45','Male','Feed',26,'Conversions'),
(214,113,'Lookalike','25-50','Female','Reels',28,'Clicks'),
(215,114,'Custom','18-35','All','Stories',18,'Traffic'),
(216,115,'Lookalike','30-60','Male','Feed',30,'Conversions'),
(217,116,'Custom','20-40','Female','Reels',16,'Clicks'),
(218,117,'Lookalike','18-50','All','Feed',14,'Traffic'),
(219,118,'Custom','25-45','Male','Stories',27,'Conversions'),
(220,119,'Lookalike','30-55','Female','Reels',29,'Clicks');

INSERT INTO Ads VALUES
(301,201,'Ad1','Video','Big Sale','Shop Now','2025-06-01','Active'),
(302,202,'Ad2','Image','Discount Offer','Buy Now','2025-06-02','Active'),
(303,203,'Ad3','Carousel','Festive Deals','Explore','2025-10-01','Active'),
(304,204,'Ad4','Video','Clearance','Shop','2025-11-01','Active'),
(305,205,'Ad5','Image','Winter Sale','Buy','2025-12-01','Active'),
(306,206,'Ad6','Carousel','New Year','Explore','2026-01-01','Active'),
(307,207,'Ad7','Video','Republic','Shop','2026-01-20','Active'),
(308,208,'Ad8','Image','Valentine','Buy','2026-02-01','Active'),
(309,209,'Ad9','Carousel','Spring','Explore','2026-02-15','Active'),
(310,210,'Ad10','Video','Flash','Shop','2026-03-01','Active'),
(311,211,'Ad11','Image','Mega','Buy','2026-03-06','Active'),
(312,212,'Ad12','Carousel','School','Explore','2025-07-01','Paused'),
(313,213,'Ad13','Video','Diwali','Shop','2025-10-25','Active'),
(314,214,'Ad14','Image','Black Friday','Buy','2025-11-25','Active'),
(315,215,'Ad15','Carousel','Cyber','Explore','2025-12-01','Active'),
(316,216,'Ad16','Video','Year End','Shop','2025-12-20','Active'),
(317,217,'Ad17','Image','App Install','Download','2026-01-05','Active'),
(318,218,'Ad18','Carousel','Brand','Explore','2026-02-01','Active'),
(319,219,'Ad19','Video','Leads','Sign Up','2026-02-10','Active'),
(320,220,'Ad20','Image','Retarget','Buy','2026-03-01','Active');

INSERT INTO Ad_Performance VALUES
(1,301,'2025-06-01',10000,500,5.0,10,5000,50,20000),
(2,302,'2025-06-02',8000,300,3.75,12,3600,30,12000),
(3,303,'2025-10-01',15000,700,4.6,8,5600,70,30000),
(4,304,'2025-11-01',9000,400,4.4,9,3600,40,16000),
(5,305,'2025-12-01',11000,550,5.0,7,3850,55,22000),
(6,306,'2026-01-01',13000,600,4.6,8,4800,60,24000),
(7,307,'2026-01-20',14000,650,4.6,9,5850,65,26000),
(8,308,'2026-02-01',12000,500,4.1,10,5000,50,20000),
(9,309,'2026-02-15',10000,450,4.5,8,3600,45,18000),
(10,310,'2026-03-01',9000,420,4.6,7,2940,42,17000),
(11,311,'2026-03-06',15000,750,5.0,6,4500,75,30000),
(12,312,'2025-07-01',7000,200,2.8,12,2400,20,8000),
(13,313,'2025-10-25',16000,800,5.0,7,5600,80,32000),
(14,314,'2025-11-25',17000,900,5.2,6,5400,90,36000),
(15,315,'2025-12-01',14000,700,5.0,7,4900,70,28000),
(16,316,'2025-12-20',13000,650,5.0,8,5200,65,26000),
(17,317,'2026-01-05',8000,300,3.7,9,2700,30,12000),
(18,318,'2026-02-01',9000,400,4.4,8,3200,40,16000),
(19,319,'2026-02-10',10000,500,5.0,7,3500,50,20000),
(20,320,'2026-03-01',11000,550,5.0,6,3300,55,22000);

INSERT INTO Website_Sessions VALUES
(401,1,'2026-03-01 10:00','2026-03-01 10:20',1200,'Facebook',101,301,'Home',0,5,'Mobile','India'),
(402,2,'2026-03-02 11:00','2026-03-02 11:10',600,'Organic',NULL,NULL,'Product',1,2,'Desktop','India'),
(403,3,'2026-03-03 09:00','2026-03-03 09:30',1800,'Instagram',102,303,'Landing',0,8,'Mobile','India'),
(404,4,'2026-03-04 08:00','2026-03-04 08:15',900,'Facebook',103,304,'Home',0,4,'Tablet','India'),
(405,5,'2026-03-05 07:00','2026-03-05 07:25',1500,'Instagram',104,305,'Product',0,6,'Desktop','India'),
(406,6,'2026-03-06 10:00','2026-03-06 10:18',1080,'Organic',NULL,NULL,'Home',1,3,'Mobile','India'),
(407,7,'2026-03-07 11:00','2026-03-07 11:22',1320,'Facebook',105,306,'Landing',0,7,'Mobile','India'),
(408,8,'2026-03-08 09:30','2026-03-08 09:50',1200,'Instagram',106,307,'Product',0,6,'Desktop','India'),
(409,9,'2026-03-09 12:00','2026-03-09 12:30',1800,'Facebook',107,308,'Home',0,9,'Mobile','India'),
(410,10,'2026-03-10 14:00','2026-03-10 14:20',1200,'Organic',NULL,NULL,'Landing',1,2,'Tablet','India'),
(411,11,'2026-03-11 15:00','2026-03-11 15:30',1800,'Instagram',108,309,'Product',0,8,'Mobile','India'),
(412,12,'2026-03-12 16:00','2026-03-12 16:25',1500,'Facebook',109,310,'Cart',0,6,'Desktop','India'),
(413,13,'2026-03-13 17:00','2026-03-13 17:10',600,'Organic',NULL,NULL,'Home',1,2,'Mobile','India'),
(414,14,'2026-03-14 18:00','2026-03-14 18:35',2100,'Instagram',110,311,'Checkout',0,10,'Desktop','India'),
(415,15,'2026-03-15 19:00','2026-03-15 19:20',1200,'Facebook',111,312,'Landing',0,5,'Mobile','India'),
(416,16,'2026-03-16 20:00','2026-03-16 20:30',1800,'Organic',NULL,NULL,'Product',0,7,'Tablet','India'),
(417,17,'2026-03-17 21:00','2026-03-17 21:40',2400,'Instagram',112,313,'Cart',0,12,'Mobile','India'),
(418,18,'2026-03-18 22:00','2026-03-18 22:15',900,'Facebook',113,314,'Home',1,3,'Desktop','India'),
(419,19,'2026-03-19 23:00','2026-03-19 23:25',1500,'Instagram',114,315,'Product',0,6,'Mobile','India'),
(420,20,'2026-03-20 09:00','2026-03-20 09:30',1800,'Facebook',115,316,'Checkout',0,8,'Desktop','India');

INSERT INTO Page_Views VALUES
(1,401,1,'/home','Home',1,0,60,80,3,'2026-03-01 10:01'),
(2,401,1,'/product','Product',0,0,120,90,5,'2026-03-01 10:05'),
(3,401,1,'/cart','Cart',0,0,80,70,2,'2026-03-01 10:10'),
(4,402,2,'/product','Product',1,1,40,50,1,'2026-03-02 11:05'),
(5,403,3,'/landing','Landing',1,0,100,85,4,'2026-03-03 09:01'),
(6,403,3,'/product','Product',0,0,140,90,6,'2026-03-03 09:10'),
(7,404,4,'/home','Home',1,0,70,60,2,'2026-03-04 08:01'),
(8,405,5,'/product','Product',1,0,110,75,3,'2026-03-05 07:05'),
(9,406,6,'/home','Home',1,1,50,40,1,'2026-03-06 10:02'),
(10,407,7,'/landing','Landing',1,0,90,80,4,'2026-03-07 11:01'),
(11,408,8,'/product','Product',1,0,130,85,5,'2026-03-08 09:35'),
(12,409,9,'/home','Home',1,0,100,88,6,'2026-03-09 12:01'),
(13,410,10,'/landing','Landing',1,1,60,55,2,'2026-03-10 14:01'),
(14,411,11,'/product','Product',1,0,150,92,7,'2026-03-11 15:02'),
(15,412,12,'/cart','Cart',1,0,120,80,4,'2026-03-12 16:05'),
(16,413,13,'/home','Home',1,1,40,30,1,'2026-03-13 17:02'),
(17,414,14,'/checkout','Checkout',1,0,180,95,8,'2026-03-14 18:02'),
(18,415,15,'/landing','Landing',1,0,70,65,3,'2026-03-15 19:02'),
(19,416,16,'/product','Product',1,0,140,85,5,'2026-03-16 20:02'),
(20,417,17,'/cart','Cart',1,0,160,90,6,'2026-03-17 21:05');

INSERT INTO Events VALUES
(1,1,401,'Add_to_cart',2000,1001,'2026-03-01 10:10'),
(2,1,401,'Checkout_start',2000,1001,'2026-03-01 10:12'),
(3,2,402,'View_product',800,1002,'2026-03-02 11:05'),
(4,3,403,'Add_to_cart',5000,1003,'2026-03-03 09:15'),
(5,4,404,'View_product',2000,1001,'2026-03-04 08:05'),
(6,5,405,'Add_to_cart',800,1002,'2026-03-05 07:10'),
(7,6,406,'View_product',2000,1001,'2026-03-06 10:05'),
(8,7,407,'Add_to_cart',5000,1003,'2026-03-07 11:10'),
(9,8,408,'Checkout_start',800,1002,'2026-03-08 09:40'),
(10,9,409,'Add_to_cart',2000,1001,'2026-03-09 12:10'),
(11,10,410,'View_product',800,1002,'2026-03-10 14:05'),
(12,11,411,'Add_to_cart',5000,1003,'2026-03-11 15:10'),
(13,12,412,'Checkout_start',2000,1001,'2026-03-12 16:10'),
(14,13,413,'View_product',800,1002,'2026-03-13 17:05'),
(15,14,414,'Add_to_cart',5000,1003,'2026-03-14 18:10'),
(16,15,415,'View_product',2000,1001,'2026-03-15 19:05'),
(17,16,416,'Add_to_cart',800,1002,'2026-03-16 20:10'),
(18,17,417,'Checkout_start',5000,1003,'2026-03-17 21:15'),
(19,18,418,'View_product',2000,1001,'2026-03-18 22:05'),
(20,19,419,'Add_to_cart',800,1002,'2026-03-19 23:10');

INSERT INTO Products VALUES
(1001,'Shoes','Fashion','Footwear','Nike',2000,1200,800,50,4.5),
(1002,'T-shirt','Fashion','Clothing','Adidas',800,400,400,100,4.2),
(1003,'Watch','Accessories','Wrist','Fossil',5000,3000,2000,30,4.7),
(1004,'Laptop','Electronics','Computers','Dell',60000,50000,10000,20,4.6),
(1005,'Phone','Electronics','Mobile','Samsung',30000,25000,5000,40,4.4),
(1006,'Headphones','Electronics','Audio','Sony',5000,3500,1500,60,4.3),
(1007,'Bag','Fashion','Accessories','Puma',1500,800,700,70,4.1),
(1008,'Jacket','Fashion','Clothing','Zara',4000,2500,1500,25,4.5),
(1009,'Sunglasses','Accessories','Eye wear','RayBan',3000,2000,1000,45,4.6),
(1010,'Tablet','Electronics','Devices','Apple',40000,32000,8000,15,4.8),
(1011,'Mouse','Electronics','Accessories','Logitech',1000,500,500,80,4.2),
(1012,'Keyboard','Electronics','Accessories','HP',2000,1200,800,60,4.3),
(1013,'Monitor','Electronics','Display','LG',15000,12000,3000,35,4.5),
(1014,'Shoes2','Fashion','Footwear','Reebok',2500,1500,1000,40,4.2),
(1015,'T-shirt2','Fashion','Clothing','Nike',900,500,400,90,4.1),
(1016,'Watch2','Accessories','Wrist','Casio',3000,2000,1000,50,4.4),
(1017,'Bag2','Fashion','Accessories','Skybags',2000,1200,800,60,4.3),
(1018,'Phone2','Electronics','Mobile','OnePlus',35000,28000,7000,30,4.5),
(1019,'Laptop2','Electronics','Computers','HP',55000,45000,10000,18,4.6),
(1020,'Headphones2','Electronics','Audio','JBL',4000,2500,1500,55,4.2);

INSERT INTO Orders VALUES
(501,1,'2026-03-01 10:20',2000,200,100,50,1850,'UPI','Completed','Delivered',101),
(502,3,'2026-03-03 09:40',800,50,40,20,810,'Card','Completed','Shipped',102),
(503,5,'2026-03-05 07:30',5000,500,200,100,4600,'UPI','Completed','Delivered',104),
(504,7,'2026-03-07 11:40',3000,200,100,50,2750,'Card','Completed','Delivered',105),
(505,9,'2026-03-09 12:40',2000,100,80,40,2020,'UPI','Completed','Delivered',107),
(506,11,'2026-03-11 15:40',5000,300,200,100,5000,'Card','Completed','Shipped',108),
(507,12,'2026-03-12 16:40',2000,200,100,50,1950,'UPI','Completed','Delivered',109),
(508,14,'2026-03-14 18:50',5000,500,200,100,4800,'Card','Completed','Delivered',110),
(509,17,'2026-03-17 21:50',3000,200,100,50,2950,'UPI','Completed','Delivered',112),
(510,19,'2026-03-19 23:50',800,50,40,20,810,'Card','Completed','Delivered',114),
(511,2,'2026-03-02 11:20',1500,100,60,30,1490,'UPI','Completed','Delivered',101),
(512,4,'2026-03-04 08:20',2000,150,80,40,1970,'Card','Completed','Delivered',103),
(513,6,'2026-03-06 10:20',1800,100,70,30,1800,'UPI','Completed','Delivered',105),
(514,8,'2026-03-08 09:55',2200,120,90,40,2210,'Card','Completed','Delivered',106),
(515,10,'2026-03-10 14:30',2500,150,100,50,2500,'UPI','Completed','Delivered',108),
(516,13,'2026-03-13 17:30',900,50,40,20,910,'Card','Completed','Delivered',110),
(517,15,'2026-03-15 19:40',2000,100,80,40,2020,'UPI','Completed','Delivered',111),
(518,16,'2026-03-16 20:40',1800,100,70,30,1800,'Card','Completed','Delivered',113),
(519,18,'2026-03-18 22:30',2200,120,90,40,2210,'UPI','Completed','Delivered',114),
(520,20,'2026-03-20 09:40',2500,150,100,50,2500,'Card','Completed','Delivered',115);

INSERT INTO Order_Items VALUES
(1,501,1001,1,2000,200,1800),
(2,502,1002,1,800,50,750),
(3,503,1003,1,5000,500,4500),
(4,504,1009,1,3000,200,2800),
(5,505,1001,1,2000,100,1900),
(6,506,1003,1,5000,300,4700),
(7,507,1002,2,1600,200,1400),
(8,508,1003,1,5000,500,4500),
(9,509,1009,1,3000,200,2800),
(10,510,1002,1,800,50,750),
(11,511,1007,1,1500,100,1400),
(12,512,1008,1,2000,150,1850),
(13,513,1011,2,2000,100,1900),
(14,514,1012,1,2200,120,2080),
(15,515,1013,1,2500,150,2350),
(16,516,1015,1,900,50,850),
(17,517,1017,1,2000,100,1900),
(18,518,1011,2,2000,100,1900),
(19,519,1012,1,2200,120,2080),
(20,520,1013,1,2500,150,2350);

INSERT INTO Funnel_Tracking VALUES
(1,1,401,'Landing','2026-03-01 10:00',0),
(2,1,401,'Product','2026-03-01 10:05',0),
(3,1,401,'Cart','2026-03-01 10:10',0),
(4,1,401,'Checkout','2026-03-01 10:12',0),
(5,1,401,'Purchase','2026-03-01 10:20',0),
(6,2,402,'Product','2026-03-02 11:05',1),
(7,3,403,'Landing','2026-03-03 09:00',0),
(8,3,403,'Product','2026-03-03 09:10',0),
(9,3,403,'Cart','2026-03-03 09:15',0),
(10,4,404,'Landing','2026-03-04 08:00',1),
(11,5,405,'Product','2026-03-05 07:05',0),
(12,5,405,'Cart','2026-03-05 07:10',1),
(13,6,406,'Landing','2026-03-06 10:00',1),
(14,7,407,'Landing','2026-03-07 11:00',0),
(15,7,407,'Product','2026-03-07 11:05',0),
(16,8,408,'Product','2026-03-08 09:35',1),
(17,9,409,'Landing','2026-03-09 12:00',0),
(18,9,409,'Cart','2026-03-09 12:10',1),
(19,10,410,'Landing','2026-03-10 14:00',1),
(20,11,411,'Product','2026-03-11 15:00',0);

CREATE VIEW campaign_ad_performance AS
SELECT 
    c.campaign_id AS campaign_id,
    c.campaign_name,
    
    s.ad_set_id,
    s.campaign_id AS adset_campaign_id,
    
    a.ad_id,
    a.ad_name,
    
    ap.clicks,
    ap.impressions,
    ap.ctr
FROM campaigns c
JOIN ad_sets s 
    ON c.campaign_id = s.campaign_id
JOIN ads a 
    ON s.ad_set_id = a.ad_set_id
JOIN ad_performance ap 
    ON a.ad_id = ap.ad_id;