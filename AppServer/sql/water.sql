create table `user` (
  `id` int(10) not null auto_increment comment '用户ID',
  -- `user_id` bigint(20) not null comment '用户ID',
  -- utf8mb4_general_ci 这个就是排序的时候有点速度上的优势 仅此而已
  `username` varchar(64) collate utf8mb4_general_ci not null,
  `password` varchar(64) collate utf8mb4_general_ci not null,
  `email` varchar(64) collate utf8mb4_general_ci,
  `phone` varchar(20) collate utf8mb4_general_ci,
  `avatar` varchar(255) collate utf8mb4_general_ci comment '用户头像',
  `gender` tinyint not null default '0' comment '0:默认 1:男 2:女',
  -- 这个就是插入数据的时候 可以自动设置时间
  `create_time` timestamp null default  current_timestamp,
  -- 更新数据饿的时候 时间戳也可以自动更新
  `update_time` timestamp null default  current_timestamp on update current_timestamp,
  `state` tinyint unsigned default '0',
  primary key (`id`),
  -- 建立索引 加快存储速度 同时unique key 代表是唯一的 不能重复
  unique key `idx_username` (`username`) using btree
  -- unique key `idx_user_id` (`user_id`) using btree
) engine=InnoDB
  default charset=utf8mb4
  collate=utf8mb4_general_ci comment='用户';

create table `im_user` (
  `id` int(10) not null auto_increment comment '用户ID',
  `user_id` int(10) not null comment '用户ID',
  `im_user_id` varchar(20) not null comment 'im用户ID',
  `im_token` varchar(255) collate utf8mb4_general_ci comment 'im token',
  -- 这个就是插入数据的时候 可以自动设置时间
  `create_time` timestamp null default  current_timestamp,
  -- 更新数据饿的时候 时间戳也可以自动更新
  `update_time` timestamp null default  current_timestamp on update current_timestamp,
  primary key (`id`),
  -- 建立索引 加快存储速度 同时unique key 代表是唯一的 不能重复
  unique key `idx_im_user_id` (`im_user_id`) using btree,
  unique key `idx_user_id` (`user_id`) using btree
) engine=InnoDB
  default charset=utf8mb4
  collate=utf8mb4_general_ci comment='用户';


CREATE TABLE `friend` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `user_1_id` int(10) NOT NULL,
  `user_2_id` int(10) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0' comment '0:默认,非好友 1:请求阶段 2:已同意',
  `create_time` timestamp null default  current_timestamp,
  -- 更新数据饿的时候 时间戳也可以自动更新
  `update_time` timestamp null default  current_timestamp on update current_timestamp,
  PRIMARY KEY (`id`),
  INDEX user_1_index (user_1_id),
  INDEX user_2_index (user_2_id),
  UNIQUE KEY `unique_index` (`user_1_id`,`user_2_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

create table `community` (
    `id`             int(10)                                 not null auto_increment,
    -- 板块id
    `community_id`   varchar(20) unsigned                        not null,
    -- 板块名称
    `community_name` varchar(128) collate utf8mb4_general_ci not null,
    -- 板块介绍
    `introduction`   varchar(256) collate utf8mb4_general_ci not null,
    `create_time`    timestamp                               not null default current_timestamp,
    `update_time`    timestamp                               not null default current_timestamp on update current_timestamp,
    primary key (`id`),
    unique key `idx_community_id` (`community_id`),
    unique key `idx_community_name` (`community_name`)
) engine = InnoDB
  default charset = utf8mb4
  collate = utf8mb4_general_ci;

drop table if exists `blog`;
create table `blog`
(
    `id`           int(10)                               not null auto_increment,
    `blog_id`      varchar(20)                             not null comment '帖子id',
    `title`        varchar(128) collate utf8mb4_general_ci  not null comment '标题',
    `content`      varchar(8192) collate utf8mb4_general_ci not null comment '内容',
    `author_id`    int(10)                               not null comment '作者id',
    `community_id` varchar(20)                             not null default '1' comment '板块id',
    `status`       tinyint(4)                               not null default '1' comment '帖子状态',
    `create_time`  timestamp                                not null default current_timestamp comment '创建时间',
    `update_time`  timestamp                                not null default current_timestamp on update current_timestamp comment '更新时间',
    primary key (`id`),
    -- 唯一索引
    unique key `idx_blog_id` (`blog_id`),
    -- 普通索引
    key `idx_author_id` (`author_id`),
    key `idx_community_id` (`community_id`)
) engine = InnoDB
  default charset = utf8mb4
  collate = utf8mb4_general_ci;

create table `note` (
  `id` int(10) unsigned not null auto_increment,
  `title` varchar(100) default '' comment '标题',
  `desc` varchar(255) default '' comment '简述',
  `content` text,
  `user_id` int(10) not null default '0' comment '用户',
  `create_time` timestamp null default current_timestamp,
  `update_time` timestamp null default current_timestamp on update current_timestamp,
  `state` tinyint unsigned default '1' comment '状态 0为禁用1为启用',
  primary key  (`id`)
) engine=InnoDB default charset=utf8 comment='笔记表';

