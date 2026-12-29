CREATE TABLE `t_banner` (
  `ban_id` int(11) NOT NULL AUTO_INCREMENT,
  `ban_name` varchar(30) DEFAULT NULL,
  `ban_title` varchar(80) DEFAULT NULL,
  `ban_path` varchar(30) DEFAULT '' COMMENT '轮播图路径',
  `scen_id` int(11) DEFAULT NULL COMMENT '景点',
  PRIMARY KEY (`ban_id`),
  KEY `Prim_scenid` (`scen_id`),
  CONSTRAINT `Prim_scenid` FOREIGN KEY (`scen_id`) REFERENCES `t_scen` (`scen_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8 COMMENT='图片轮播';

CREATE TABLE `t_group` (
  `group_id` int(11) NOT NULL,
  `group_name` varchar(100) NOT NULL COMMENT '级别',
  PRIMARY KEY (`group_id`),
  KEY `group_id` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='管理员级别';

CREATE TABLE `t_info` (
  `info_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `info_title` varchar(100) NOT NULL COMMENT '标题',
  `info_txt` varchar(500) NOT NULL COMMENT '内容',
  `info_tag` varchar(20) DEFAULT NULL,
  `info_pic` varchar(40) DEFAULT NULL COMMENT '图片',
  `info_video` varchar(40) DEFAULT NULL COMMENT '视频',
  `info_url` varchar(80) DEFAULT NULL COMMENT 'URl',
  `info_date` date DEFAULT NULL COMMENT '日期',
  `info_order` int(11) DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`info_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8 COMMENT='资讯表';

CREATE TABLE `t_msg` (
  `msg_id` int(11) NOT NULL AUTO_INCREMENT,
  `author` varchar(20) DEFAULT NULL COMMENT '用户昵称',
  `msg_text` varchar(255) DEFAULT NULL COMMENT '内容',
  `msg_time` datetime DEFAULT NULL COMMENT '留言时间',
  `msg_ip` varchar(64) DEFAULT NULL COMMENT '留言IP',
  `email` varchar(32) DEFAULT NULL COMMENT '邮箱',
  PRIMARY KEY (`msg_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COMMENT='留言表';

CREATE TABLE `t_pic` (
  `pic_id` int(11) NOT NULL AUTO_INCREMENT,
  `pic_name` varchar(255) DEFAULT NULL COMMENT '图片名',
  `pic_title` varchar(255) DEFAULT '' COMMENT '标题',
  `pic_path` varchar(255) DEFAULT NULL COMMENT '路径',
  `pic_url` varchar(50) DEFAULT NULL COMMENT '路径',
  KEY `pic_id` (`pic_id`)
) ENGINE=InnoDB AUTO_INCREMENT=124 DEFAULT CHARSET=utf8 COMMENT='全表图片';

CREATE TABLE `t_scen` (
  `scen_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `scen_name` varchar(100) NOT NULL COMMENT '景点名称',
  `scen_intro` varchar(1000) DEFAULT NULL COMMENT '介绍',
  `scen_level` varchar(20) DEFAULT NULL COMMENT '等级',
  `scen_title` varchar(100) DEFAULT NULL COMMENT '标题',
  `scen_feature` varchar(100) DEFAULT NULL COMMENT '特色',
  `scen_traff` varchar(500) DEFAULT NULL COMMENT '交通',
  `scen_map` varchar(50) DEFAULT NULL COMMENT '地图描述',
  `pic_path` varchar(50) DEFAULT NULL COMMENT '展示图片',
  `video_path` varchar(50) DEFAULT NULL COMMENT '视频路径',
  `scen_add` varchar(50) DEFAULT NULL COMMENT '地址',
  `scen_name_en` varchar(100) DEFAULT NULL COMMENT '英文名',
  `scen_order` int(11) DEFAULT NULL COMMENT '排序',
  `scen_url` varchar(30) DEFAULT NULL COMMENT 'URL地址',
  PRIMARY KEY (`scen_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8 COMMENT='景点信息';

CREATE TABLE `t_scen_pic` (
  `scen_id` int(11) DEFAULT NULL,
  `pic_id` int(11) NOT NULL AUTO_INCREMENT,
  `pic_title` varchar(255) DEFAULT NULL,
  `pic_name` varchar(255) DEFAULT NULL,
  `pic_path` varchar(255) DEFAULT NULL,
  `pic_url` varchar(50) DEFAULT NULL COMMENT '路径',
  PRIMARY KEY (`pic_id`),
  KEY `Scen_id` (`scen_id`),
  CONSTRAINT `Scen_id` FOREIGN KEY (`scen_id`) REFERENCES `t_scen` (`scen_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COMMENT='景点图片库';

CREATE TABLE `t_site` (
  `site_name` varchar(50) NOT NULL DEFAULT '',
  `site_keyword` varchar(50) DEFAULT NULL COMMENT '关键词',
  `site_desc` varchar(50) DEFAULT NULL COMMENT '描述',
  `site_copy` varchar(20) DEFAULT NULL COMMENT '版权信息',
  `site_beian` varchar(20) DEFAULT NULL COMMENT '备案号',
  PRIMARY KEY (`site_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='网站基本设置';

CREATE TABLE `t_user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` char(32) NOT NULL COMMENT '密码',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `register_time` date NOT NULL COMMENT '注册时间',
  `register_ip` varchar(50) NOT NULL DEFAULT '127.0.0.1' COMMENT '注册IP',
  `group_id` int(11) NOT NULL DEFAULT '0' COMMENT '管理员级别',
  `gender` varchar(3) DEFAULT NULL COMMENT '性别',
  `user_pic` varchar(30) DEFAULT NULL COMMENT '用户头像',
  `user_stat` int(11) DEFAULT '1' COMMENT '状态',
  PRIMARY KEY (`user_id`),
  KEY `F_group_id` (`group_id`),
  CONSTRAINT `F_group_id` FOREIGN KEY (`group_id`) REFERENCES `t_group` (`group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COMMENT='用户表';

CREATE TABLE `t_video` (
  `video_id` int(11) NOT NULL,
  `video_name` varchar(100) DEFAULT NULL COMMENT '视频名称',
  `video_path` varchar(100) NOT NULL COMMENT '视频路径',
  `video_title` varchar(100) DEFAULT NULL COMMENT '标题',
  `video_url` varchar(50) DEFAULT NULL COMMENT '路径',
  PRIMARY KEY (`video_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='视频';