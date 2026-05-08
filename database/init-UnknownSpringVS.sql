CREATE DATABASE IF NOT EXISTS UnknownSpringVS
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE UnknownSpringVS;

CREATE TABLE IF NOT EXISTS admins (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  email VARCHAR(100),
  phone VARCHAR(30),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  description TEXT NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  category VARCHAR(50) NOT NULL,
  image_url VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_products_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS cart (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_cart_user_product (user_id, product_id),
  CONSTRAINT fk_cart_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_cart_product FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO admins (username, password)
VALUES ('admin', '123456')
ON DUPLICATE KEY UPDATE password = VALUES(password);

INSERT INTO products (name, description, price, stock, category, image_url)
VALUES
  ('岩茶', '岩骨花香，滋味醇厚，焙火香与花果香交织，适合喜欢浓郁口感的茶友。', 168.00, 50, '乌龙茶', 'img/岩茶.png'),
  ('普洱', '汤色红浓，口感顺滑，陈香明显，适合日常品饮与慢慢收藏。', 128.00, 60, '黑茶', 'img/普洱.png'),
  ('铁观音', '香气清雅，回甘明显，传统乌龙茶代表，清饮或待客都合适。', 98.00, 80, '乌龙茶', 'img/铁观音.png'),
  ('红茶', '茶汤温润甜香，入口柔和，适合新手入门和搭配点心。', 88.00, 100, '红茶', 'img/红茶.png'),
  ('白茶', '清甜鲜爽，风味自然，茶汤淡雅，适合轻饮和午后慢泡。', 108.00, 70, '白茶', 'img/白茶.png'),
  ('茉莉绿茶', '绿茶茶底配合茉莉花香，清新爽口，适合夏季冷泡。', 78.00, 90, '绿茶', 'img/茶叶.png'),
  ('桂花乌龙', '乌龙茶韵配桂花甜香，香气柔和，适合办公和下午茶。', 118.00, 55, '花茶', 'img/茶叶冲泡.jpg'),
  ('陈皮白茶', '白茶清甜搭配陈皮果香，口感温和，适合秋冬热饮。', 138.00, 45, '白茶', 'img/白茶.png'),
  ('滇红金芽', '芽叶金毫显露，蜜香浓郁，茶汤甜润饱满。', 158.00, 42, '红茶', 'img/红茶.png'),
  ('大红袍礼盒', '经典岩茶礼盒装，香气高扬，适合节日礼赠。', 298.00, 30, '礼盒', 'img/岩茶.png'),
  ('茶室体验券', '线下茶室体验预约券，包含基础茶艺讲解与品鉴。', 68.00, 120, '体验课', 'img/茶室.png'),
  ('茶叶冲泡课程', '适合初学者的冲泡课程，学习水温、投茶量与出汤节奏。', 49.00, 200, '课程', 'img/视频教学.jpg')
ON DUPLICATE KEY UPDATE
  description = VALUES(description),
  price = VALUES(price),
  stock = VALUES(stock),
  category = VALUES(category),
  image_url = VALUES(image_url);
