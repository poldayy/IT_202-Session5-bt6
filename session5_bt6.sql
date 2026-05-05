create database session5_bt6_db;

use session5_bt6_db;


-- 1. Bản vẽ logic (Mổ xẻ bẫy): Việc sử dụng nhiều toán tử OR cho yêu cầu 3 lại dễ làm hỏng yêu cầu 1,2 vì: nếu viết yêu cầu 1 AND yêu cầu 2 
-- OR yêu cầu 3 thì theo thứ tự ưu tiên toán tử thì với việc AND ưu tiên cao nhất thực hiện đầu tiên và sau đó ra kết quả lại được coi là 1 
-- vế của OR nên nếu điều kiện 1 sai nhưng điều kiện 3 đúng thì vẫn truy vấn đến dẫn đến tình trạng lỗi bẫy. Và kỹ thuật SQL dùng để khóa 
-- chặt bẫy này là: dấu "()" và toán tử AND giữa các dấu "()" vì dấu "()" có độ ưu tiên cao nhất tạo ra các kết quả và nối bằng toán tử
-- AND yêu cầu tất cả yêu cầu 1,2,3 đều phải đúng 

-- 2. Quy trình chống bẫy đầu vào: Nếu Client API bị lỗi và truyền xuống tham số Page = 0 hoặc Page = -5, em sẽ chặn bằng code ở tầng backend
-- là: Em sẽ lưu page = 3 (Trang người dùng chọn) vào một bảng nhớ tạm trong sever và dùng khối lệnh 
-- if(page !== inputPage){
-- 		Hiển thị lỗi
-- 		Xử lý lại
-- } else {
-- 		Truyền đến SQL và lấy dữ liệu
-- }

-- 3. Mã nguồn DATABASE:
CREATE DATABASE order_management_db;
USE order_management_db;

CREATE TABLE Users (
	id int primary key auto_increment,
    name varchar(255)
);

CREATE TABLE Orders (
	id int auto_increment primary key,
    name varchar(255) NOT NULL,
    status ENUM ('CANCELLED', 'SUCCESS'),
    total_amount decimal(10,2),
    note varchar(255),
    user_id int,
    foreign key (user_id) references Users (id)
);

INSERT INTO Users (name) VALUES
('User A'),
('User B'),
('User C');

INSERT INTO Orders (name, status, total_amount, note, user_id) VALUES
('Don 1', 'SUCCESS', 4500000, 'gấp', 1),
('Don 2', 'SUCCESS', 3000000, 'gấp', 2),
('Don 3', 'SUCCESS', 2500000, NULL, NULL),
('Don 4', 'SUCCESS', 10000000, 'gấp', 1),
('Don 5', 'SUCCESS', 1500000, 'gấp', 1),
('Don 6', 'CANCELLED', 3000000, 'gấp', 1),
('Don 7', 'SUCCESS', 3000000, 'bình thường', 1),
('Don 8', 'SUCCESS', 3500000, 'bình thường', NULL),
('Don 9', 'CANCELLED', 4000000, NULL, NULL),
('Don 10', 'SUCCESS', 4800000, 'gấp', 2),
('Don 11', 'SUCCESS', 3000000, 'bình thường', 3),
('Don 12', 'SUCCESS', 2000000, 'gấp', 1),
('Don 13', 'SUCCESS', 5000000, 'gấp', 1),
('Don 14', 'SUCCESS', 3000000, 'gấp', 1),
('Don 15', 'SUCCESS', 3200000, 'gấp', 2),
('Don 16', 'SUCCESS', 2800000, 'gap', 1),
('Don 17', 'SUCCESS', 3500000, 'gấp', 2),
('Don 18', 'SUCCESS', 6000000, 'gấp', 1),
('Don 19', 'SUCCESS', 3900000, 'gấp', 2),
('Don 20', 'CANCELLED', 3100000, 'gấp', 1),
('Don 21', 'SUCCESS', 3300000, 'gấp', 2),
('Don 22', 'SUCCESS', 3600000, 'bình thường', NULL),
('Don 23', 'SUCCESS', 3700000, 'gấp', 2),
('Don 24', 'SUCCESS', -1000000, 'gấp', 1),
('Don 25', 'SUCCESS', 4300000, 'gấp', 2),
('Don 26', NULL, 2900000, 'gấp', 1),
('Don 27', 'SUCCESS', 3400000, 'gấp', 2),
('Don 28', 'SUCCESS', 4500000, 'gấppp', 1),
('Don 29', 'SUCCESS', 4700000, 'gấp', 2),
('Don 30', 'SUCCESS', 1000000, 'gấp', 1),
('Don 31', 'SUCCESS', 2700000, 'gấp', 2),
('Don 32', 'SUCCESS', 3800000, NULL, 1),
('Don 33', 'SUCCESS', 3950000, 'gấp', 2),
('Don 34', 'SUCCESS', 4050000, 'gấp', 1),
('Don 35', 'CANCELLED', 4150000, NULL, NULL),
('Don 36', 'SUCCESS', 3050000, 'gấp', 1),
('Don 37', 'SUCCESS', 3150000, 'gấp', 2),
('Don 38', 'SUCCESS', 7000000, NULL, NULL),
('Don 39', 'SUCCESS', 3350000, 'gấp', 2),
('Don 40', 'SUCCESS', 3450000, 'gấp', 1),
('Don 41', 'SUCCESS', 3000000, 'gấp', 1),
('Don 42', 'SUCCESS', 3100000, 'gấp', 2),
('Don 43', 'SUCCESS', 3200000, 'gấp', 1),
('Don 44', 'SUCCESS', 3300000, 'gấp', 2),
('Don 45', 'SUCCESS', 3400000, 'gấp', 1),
('Don 46', 'SUCCESS', 3500000, 'gấp', 2),
('Don 47', 'SUCCESS', 3600000, 'gấp', 1),
('Don 48', 'SUCCESS', 3700000, 'gấp', 2),
('Don 49', 'SUCCESS', 3800000, 'gấp', 1),
('Don 50', 'SUCCESS', 3900000, 'gấp', 2),
('Don 51', 'SUCCESS', 4000000, 'gấp', 1),
('Don 52', 'SUCCESS', 4100000, 'gấp', 2),
('Don 53', 'SUCCESS', 4200000, 'gấp', 1),
('Don 54', 'SUCCESS', 4300000, 'gấp', 2),
('Don 55', 'SUCCESS', 4400000, 'gấp', 1),
('Don 56', 'SUCCESS', 4500000, 'gấp', 2),
('Don 57', 'SUCCESS', 4600000, 'gấp', 1),
('Don 58', 'SUCCESS', 4700000, 'gấp', 2),
('Don 59', 'SUCCESS', 4800000, 'gấp', 1),
('Don 60', 'SUCCESS', 4900000, 'gấp', 2),
('Don 61', 'SUCCESS', 3000000, 'gấp', 1),
('Don 62', 'SUCCESS', 3100000, 'gấp', 2),
('Don 63', 'SUCCESS', 3200000, 'gấp', 1),
('Don 64', 'SUCCESS', 3300000, 'gấp', 2),
('Don 65', 'SUCCESS', 3400000, 'gấp', 1),
('Don 66', 'SUCCESS', 3500000, 'gấp', 2),
('Don 67', 'SUCCESS', 3600000, 'gấp', 1),
('Don 68', 'SUCCESS', 3700000, 'gấp', 2),
('Don 69', 'SUCCESS', 3800000, 'gấp', 1),
('Don 70', 'SUCCESS', 3900000, 'gấp', 2);

SELECT *, 
		CASE 
			WHEN total_amount > 4000000 THEN 'Nguy hiểm'
            ELSE 'Bình thường'
		END AS 'Alert_Level'
FROM Orders
WHERE (total_amount BETWEEN 2000000 AND 5000000) AND (status != 'CANCELLED') AND (note like ('%gấp%') OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20
OFFSET 40;