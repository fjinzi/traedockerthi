INSERT INTO users (id, username, password, email, role, status, deleted, created_time, updated_time) VALUES
(1, 'admin', '123456', 'admin@example.com', 'administrator', 'active', 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 'zhangsan', '123456', 'zhangsan@example.com', 'user', 'active', 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 'lisi', '123456', 'lisi@example.com', 'user', 'active', 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(4, 'wangwu', '123456', 'wangwu@example.com', 'user', 'inactive', 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(5, 'test', '123456', 'test@example.com', 'tester', 'active', 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
