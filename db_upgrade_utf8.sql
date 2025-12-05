-- =====================================================
-- AI进修者平台 - 数据库升级脚本
-- 版本：2.0 学术社区版
-- =====================================================

USE springboot45y5d;

-- -----------------------------------------------------
-- 1. 学术经历表 (Academic Experience)
-- 支持用户记录教育背景和工作经历
-- -----------------------------------------------------
DROP TABLE IF EXISTS `academic_experience`;
CREATE TABLE `academic_experience` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `user_type` varchar(20) NOT NULL DEFAULT 'yonghu' COMMENT '用户类型(yonghu/bozhu)',
  `experience_type` varchar(20) NOT NULL DEFAULT 'education' COMMENT '经历类型(education教育/work工作/research科研)',
  `institution` varchar(200) NOT NULL COMMENT '机构名称(学校/公司/研究所)',
  `degree` varchar(50) DEFAULT NULL COMMENT '学位(本科/硕士/博士/博士后)',
  `major` varchar(100) DEFAULT NULL COMMENT '专业/研究方向',
  `position` varchar(100) DEFAULT NULL COMMENT '职位/职称',
  `start_date` date NOT NULL COMMENT '开始日期',
  `end_date` date DEFAULT NULL COMMENT '结束日期(NULL表示至今)',
  `is_current` tinyint(1) DEFAULT 0 COMMENT '是否当前经历',
  `description` text COMMENT '描述/研究内容',
  `achievements` text COMMENT '成就/荣誉',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`, `user_type`),
  KEY `idx_type` (`experience_type`),
  KEY `idx_date` (`start_date`, `end_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学术经历表';

-- -----------------------------------------------------
-- 2. 用户技能表 (User Skills)
-- 技术栈能力标签，支持雷达图展示
-- -----------------------------------------------------
DROP TABLE IF EXISTS `user_skills`;
CREATE TABLE `user_skills` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `user_type` varchar(20) NOT NULL DEFAULT 'yonghu' COMMENT '用户类型(yonghu/bozhu)',
  `skill_category` varchar(50) NOT NULL COMMENT '技能分类(ai/database/frontend/backend/tools)',
  `skill_name` varchar(100) NOT NULL COMMENT '技能名称',
  `proficiency` tinyint(1) NOT NULL DEFAULT 3 COMMENT '熟练度(1-5)',
  `years_of_exp` decimal(3,1) DEFAULT NULL COMMENT '使用年限',
  `is_primary` tinyint(1) DEFAULT 0 COMMENT '是否主要技能',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`, `user_type`),
  KEY `idx_category` (`skill_category`),
  UNIQUE KEY `uk_user_skill` (`user_id`, `user_type`, `skill_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户技能表';

-- -----------------------------------------------------
-- 3. 科研成果表 (Research Publications)
-- 论文、专利、项目等学术成果
-- -----------------------------------------------------
DROP TABLE IF EXISTS `research_publication`;
CREATE TABLE `research_publication` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `user_type` varchar(20) NOT NULL DEFAULT 'yonghu' COMMENT '用户类型',
  `pub_type` varchar(30) NOT NULL DEFAULT 'paper' COMMENT '成果类型(paper论文/patent专利/project项目/award奖项)',
  `title` varchar(500) NOT NULL COMMENT '标题',
  `authors` varchar(500) DEFAULT NULL COMMENT '作者列表',
  `venue` varchar(200) DEFAULT NULL COMMENT '发表venue(期刊/会议名)',
  `pub_date` date DEFAULT NULL COMMENT '发表日期',
  `doi` varchar(100) DEFAULT NULL COMMENT 'DOI号',
  `url` varchar(500) DEFAULT NULL COMMENT '链接地址',
  `abstract_text` text COMMENT '摘要',
  `keywords` varchar(300) DEFAULT NULL COMMENT '关键词(逗号分隔)',
  `citation_count` int(11) DEFAULT 0 COMMENT '引用数',
  `is_first_author` tinyint(1) DEFAULT 0 COMMENT '是否第一作者',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`, `user_type`),
  KEY `idx_type` (`pub_type`),
  KEY `idx_doi` (`doi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='科研成果表';

-- -----------------------------------------------------
-- 4. 用户关注表 (User Follow)
-- 关注/粉丝系统
-- -----------------------------------------------------
DROP TABLE IF EXISTS `user_follow`;
CREATE TABLE `user_follow` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `follower_id` bigint(20) NOT NULL COMMENT '关注者ID',
  `follower_type` varchar(20) NOT NULL COMMENT '关注者类型',
  `followed_id` bigint(20) NOT NULL COMMENT '被关注者ID',
  `followed_type` varchar(20) NOT NULL COMMENT '被关注者类型',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '关注时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_follow` (`follower_id`, `follower_type`, `followed_id`, `followed_type`),
  KEY `idx_follower` (`follower_id`, `follower_type`),
  KEY `idx_followed` (`followed_id`, `followed_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户关注表';

-- -----------------------------------------------------
-- 5. 问答表 (Questions)
-- StackOverflow式问答系统
-- -----------------------------------------------------
DROP TABLE IF EXISTS `question`;
CREATE TABLE `question` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '提问者ID',
  `user_type` varchar(20) NOT NULL COMMENT '提问者类型',
  `title` varchar(300) NOT NULL COMMENT '问题标题',
  `content` text NOT NULL COMMENT '问题内容(支持Markdown)',
  `tags` varchar(200) DEFAULT NULL COMMENT '标签(逗号分隔)',
  `category` varchar(50) DEFAULT NULL COMMENT '分类',
  `bounty_points` int(11) DEFAULT 0 COMMENT '悬赏积分',
  `view_count` int(11) DEFAULT 0 COMMENT '浏览次数',
  `answer_count` int(11) DEFAULT 0 COMMENT '回答数',
  `is_solved` tinyint(1) DEFAULT 0 COMMENT '是否已解决',
  `accepted_answer_id` bigint(20) DEFAULT NULL COMMENT '采纳的回答ID',
  `status` tinyint(1) DEFAULT 1 COMMENT '状态(1正常/0关闭)',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updatetime` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`, `user_type`),
  KEY `idx_solved` (`is_solved`),
  KEY `idx_time` (`addtime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='问答表';

-- -----------------------------------------------------
-- 6. 回答表 (Answers)
-- -----------------------------------------------------
DROP TABLE IF EXISTS `answer`;
CREATE TABLE `answer` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `question_id` bigint(20) NOT NULL COMMENT '问题ID',
  `user_id` bigint(20) NOT NULL COMMENT '回答者ID',
  `user_type` varchar(20) NOT NULL COMMENT '回答者类型',
  `content` text NOT NULL COMMENT '回答内容(支持Markdown)',
  `upvote_count` int(11) DEFAULT 0 COMMENT '赞同数',
  `downvote_count` int(11) DEFAULT 0 COMMENT '反对数',
  `is_accepted` tinyint(1) DEFAULT 0 COMMENT '是否被采纳',
  `status` tinyint(1) DEFAULT 1 COMMENT '状态',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updatetime` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_question` (`question_id`),
  KEY `idx_user` (`user_id`, `user_type`),
  KEY `idx_accepted` (`is_accepted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='回答表';

-- -----------------------------------------------------
-- 7. 私信表 (Direct Messages)
-- -----------------------------------------------------
DROP TABLE IF EXISTS `direct_message`;
CREATE TABLE `direct_message` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `sender_id` bigint(20) NOT NULL COMMENT '发送者ID',
  `sender_type` varchar(20) NOT NULL COMMENT '发送者类型',
  `receiver_id` bigint(20) NOT NULL COMMENT '接收者ID',
  `receiver_type` varchar(20) NOT NULL COMMENT '接收者类型',
  `content` text NOT NULL COMMENT '消息内容',
  `is_read` tinyint(1) DEFAULT 0 COMMENT '是否已读',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  PRIMARY KEY (`id`),
  KEY `idx_sender` (`sender_id`, `sender_type`),
  KEY `idx_receiver` (`receiver_id`, `receiver_type`),
  KEY `idx_conversation` (`sender_id`, `receiver_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='私信表';

-- -----------------------------------------------------
-- 8. 用户积分表 (User Points)
-- 积分激励系统
-- -----------------------------------------------------
DROP TABLE IF EXISTS `user_points`;
CREATE TABLE `user_points` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `user_type` varchar(20) NOT NULL COMMENT '用户类型',
  `total_points` int(11) DEFAULT 0 COMMENT '总积分',
  `available_points` int(11) DEFAULT 0 COMMENT '可用积分',
  `level` int(11) DEFAULT 1 COMMENT '等级',
  `exp` int(11) DEFAULT 0 COMMENT '经验值',
  `updatetime` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user` (`user_id`, `user_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户积分表';

-- -----------------------------------------------------
-- 9. 积分流水表 (Points Log)
-- -----------------------------------------------------
DROP TABLE IF EXISTS `points_log`;
CREATE TABLE `points_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `user_type` varchar(20) NOT NULL COMMENT '用户类型',
  `points` int(11) NOT NULL COMMENT '积分变动(正为增加,负为扣除)',
  `action_type` varchar(50) NOT NULL COMMENT '操作类型(publish/answer/accepted/bounty等)',
  `ref_id` bigint(20) DEFAULT NULL COMMENT '关联ID',
  `ref_type` varchar(50) DEFAULT NULL COMMENT '关联类型',
  `description` varchar(200) DEFAULT NULL COMMENT '描述',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`, `user_type`),
  KEY `idx_action` (`action_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='积分流水表';

-- -----------------------------------------------------
-- 10. 技能标签字典表 (Skill Tags)
-- 预定义的AI/CS领域技能标签
-- -----------------------------------------------------
DROP TABLE IF EXISTS `skill_tags`;
CREATE TABLE `skill_tags` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `category` varchar(50) NOT NULL COMMENT '分类',
  `tag_name` varchar(100) NOT NULL COMMENT '标签名',
  `tag_icon` varchar(100) DEFAULT NULL COMMENT '图标',
  `sort_order` int(11) DEFAULT 0 COMMENT '排序',
  `is_hot` tinyint(1) DEFAULT 0 COMMENT '是否热门',
  PRIMARY KEY (`id`),
  KEY `idx_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技能标签字典表';

-- 插入预定义的AI/CS技能标签
INSERT INTO `skill_tags` (`category`, `tag_name`, `is_hot`) VALUES
-- AI/机器学习
('ai', 'PyTorch', 1),
('ai', 'TensorFlow', 1),
('ai', 'Transformer', 1),
('ai', 'NLP', 1),
('ai', 'Computer Vision', 1),
('ai', 'Deep Learning', 1),
('ai', 'Machine Learning', 1),
('ai', 'Reinforcement Learning', 0),
('ai', 'GANs', 0),
('ai', 'LLM', 1),
('ai', 'Stable Diffusion', 1),
('ai', 'Hugging Face', 1),
('ai', 'Keras', 0),
('ai', 'Scikit-learn', 1),
-- 数据库
('database', 'MySQL', 1),
('database', 'PostgreSQL', 0),
('database', 'MongoDB', 0),
('database', 'Redis', 1),
('database', 'Elasticsearch', 0),
('database', 'SQL优化', 1),
('database', '数据库设计', 1),
-- 后端开发
('backend', 'Java', 1),
('backend', 'Spring Boot', 1),
('backend', 'Python', 1),
('backend', 'FastAPI', 0),
('backend', 'Flask', 0),
('backend', 'Node.js', 0),
('backend', 'Go', 0),
-- 前端开发
('frontend', 'Vue.js', 1),
('frontend', 'React', 1),
('frontend', 'JavaScript', 1),
('frontend', 'TypeScript', 0),
('frontend', 'CSS/SASS', 0),
-- 工具/其他
('tools', 'Git', 1),
('tools', 'Docker', 1),
('tools', 'Linux', 1),
('tools', 'Kubernetes', 0),
('tools', 'AWS/云计算', 0),
('tools', 'LaTeX', 0),
('tools', 'Jupyter Notebook', 1);

-- -----------------------------------------------------
-- 11. 扩展博主表字段
-- -----------------------------------------------------
ALTER TABLE `bozhu` 
ADD COLUMN `bio` varchar(500) DEFAULT NULL COMMENT '个人简介' AFTER `touxiang`,
ADD COLUMN `github_url` varchar(200) DEFAULT NULL COMMENT 'GitHub主页',
ADD COLUMN `blog_url` varchar(200) DEFAULT NULL COMMENT '个人博客',
ADD COLUMN `research_interests` varchar(300) DEFAULT NULL COMMENT '研究兴趣(逗号分隔)',
ADD COLUMN `follower_count` int(11) DEFAULT 0 COMMENT '粉丝数',
ADD COLUMN `following_count` int(11) DEFAULT 0 COMMENT '关注数',
ADD COLUMN `article_count` int(11) DEFAULT 0 COMMENT '文章数',
ADD COLUMN `total_views` int(11) DEFAULT 0 COMMENT '总浏览量',
ADD COLUMN `total_likes` int(11) DEFAULT 0 COMMENT '总点赞数';

-- -----------------------------------------------------
-- 12. 扩展用户表字段
-- -----------------------------------------------------
ALTER TABLE `yonghu`
ADD COLUMN `bio` varchar(500) DEFAULT NULL COMMENT '个人简介' AFTER `touxiang`,
ADD COLUMN `github_url` varchar(200) DEFAULT NULL COMMENT 'GitHub主页',
ADD COLUMN `learning_goal` varchar(300) DEFAULT NULL COMMENT '学习目标',
ADD COLUMN `interests` varchar(300) DEFAULT NULL COMMENT '兴趣领域(逗号分隔)',
ADD COLUMN `follower_count` int(11) DEFAULT 0 COMMENT '粉丝数',
ADD COLUMN `following_count` int(11) DEFAULT 0 COMMENT '关注数';

-- -----------------------------------------------------
-- 13. 扩展文章表字段
-- -----------------------------------------------------
ALTER TABLE `bozhuwenzhang`
ADD COLUMN `content_type` varchar(20) DEFAULT 'markdown' COMMENT '内容类型(markdown/richtext)',
ADD COLUMN `has_code` tinyint(1) DEFAULT 0 COMMENT '是否包含代码',
ADD COLUMN `has_math` tinyint(1) DEFAULT 0 COMMENT '是否包含数学公式',
ADD COLUMN `read_time` int(11) DEFAULT 5 COMMENT '预计阅读时间(分钟)',
ADD COLUMN `difficulty` varchar(20) DEFAULT 'intermediate' COMMENT '难度(beginner/intermediate/advanced)',
ADD COLUMN `tags` varchar(200) DEFAULT NULL COMMENT '标签(逗号分隔)',
ADD COLUMN `view_count` int(11) DEFAULT 0 COMMENT '浏览次数',
ADD COLUMN `like_count` int(11) DEFAULT 0 COMMENT '点赞数',
ADD COLUMN `collect_count` int(11) DEFAULT 0 COMMENT '收藏数',
ADD COLUMN `comment_count` int(11) DEFAULT 0 COMMENT '评论数';

-- -----------------------------------------------------
-- 完成提示
-- -----------------------------------------------------
SELECT '数据库升级完成！新增10张表，扩展3张表字段。' AS message;
