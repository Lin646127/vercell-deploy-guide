-- 日志审计表
CREATE TABLE IF NOT EXISTS `log` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `no` VARCHAR(50) DEFAULT NULL COMMENT '账号',
  `name` VARCHAR(50) DEFAULT NULL COMMENT '姓名',
  `role` VARCHAR(50) DEFAULT NULL COMMENT '角色',
  `operation` VARCHAR(200) DEFAULT NULL COMMENT '操作描述',
  `method` VARCHAR(200) DEFAULT NULL COMMENT '请求方法',
  `params` TEXT COMMENT '请求参数',
  `ip` VARCHAR(50) DEFAULT NULL COMMENT 'IP地址',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='日志审计表';

-- 插入测试数据
INSERT INTO `log` (`no`, `name`, `role`, `operation`, `method`, `params`, `ip`) VALUES
('admin001', '系统管理员', 'ADMIN', '登录系统', 'POST', '/login', '127.0.0.1'),
('admin001', '系统管理员', 'ADMIN', '查询员工信息', 'GET', '/employee/selectPage', '127.0.0.1'),
('2310181000', '赵偶', 'TEACHER', '登录系统', 'POST', '/login', '192.168.1.100');