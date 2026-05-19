CREATE TABLE IF NOT EXISTS `notice` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` VARCHAR(200) NOT NULL COMMENT '通知标题',
  `category` VARCHAR(50) DEFAULT 'class' COMMENT '分类: school-学校, college-学院, class-班级',
  `publisher` VARCHAR(100) NOT NULL COMMENT '发布人',
  `content` TEXT NOT NULL COMMENT '通知内容',
  `is_important` TINYINT(1) DEFAULT 0 COMMENT '是否重要: 0-否, 1-是',
  `publish_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
  `attachments` TEXT COMMENT '附件JSON',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='通知公告表';

INSERT INTO `notice` (`title`, `category`, `publisher`, `content`, `is_important`, `publish_time`) VALUES
('关于2026年暑期实习管理工作的通知', 'school', '学校办公室', '<p>各学院、各部门：</p>\n<p>为做好2026年暑期实习管理工作，现将有关事项通知如下：</p>\n<p>一、实习时间：2026年7月10日至8月30日</p>\n<p>二、实习要求：</p>\n<ol>\n<li>每位学生必须完成至少8周的实习</li>\n<li>每周提交实习周记</li>\n<li>实习结束后提交实习报告</li>\n</ol>\n<p>请各学院认真组织落实。</p>\n<p>学校办公室</p>\n<p>2026年5月10日</p>', 1, '2026-05-10 09:30:00'),
('学籍异动审核流程更新说明', 'college', '教务处', '<p>各位老师、同学：</p>\n<p>为进一步规范学籍异动管理，学校对学籍异动审核流程进行了优化更新，自2026年5月15日起启用新流程。</p>\n<p>主要变化：</p>\n<ol>\n<li>新增班主任初审环节</li>\n<li>缩短审批周期</li>\n<li>优化系统界面</li>\n</ol>\n<p>特此通知。</p>\n<p>教务处</p>\n<p>2026年5月8日</p>', 0, '2026-05-08 14:15:00'),
('系统维护通知（5月15日）', 'school', '信息中心', '<p>各位用户：</p>\n<p>为提升系统性能，学校信息中心计划于2026年5月15日（星期五）凌晨1:00-5:00进行系统维护升级。</p>\n<p>维护期间，以下系统将暂停服务：</p>\n<ul>\n<li>教务管理系统</li>\n<li>学生信息管理系统</li>\n<li>图书借阅系统</li>\n</ul>\n<p>请提前做好相关安排，给您带来的不便敬请谅解。</p>\n<p>信息中心</p>\n<p>2026年5月5日</p>', 1, '2026-05-05 10:00:00');
