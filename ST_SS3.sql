SET SQL_SAFE_UPDATES = 0;

CREATE TABLE CART_ITEMS (
CartItemID INT PRIMARY KEY AUTO_INCREMENT,
UserID INT,
ProductID INT,
Quantity INT,
AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


UPDATE CART_ITEMS
SET Quantity = Quantity + 1
WHERE UserID = 1 AND ProductID = 101;


INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
SELECT 1, 101, 1
WHERE NOT EXISTS (
    SELECT 1 
    FROM CART_ITEMS 
    WHERE UserID = 1 AND ProductID = 101
);

UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserID = 1 
AND ProductID = 101
AND 5 > 0;

DELETE FROM CART_ITEMS
WHERE UserID = 1 
AND ProductID = 101;

-- Hệ thống cần validate dữ liệu đầu vào, chỉ cho phép Quantity > 0 để đảm bảo tính toàn vẹn dữ liệu.
-- Khi sản phẩm đã tồn tại trong giỏ, hệ thống nên cập nhật số lượng thay vì thêm dòng mới để tránh trùng lặp dữ liệu.
-- Hệ thống cần kiểm tra tính hợp lệ của dữ liệu đầu vào (Quantity > 0) và xử lý trùng sản phẩm bằng cách UPDATE thay vì INSERT, nhằm đảm bảo tính nhất quán và tránh dữ liệu dư thừa trong giỏ hàng.