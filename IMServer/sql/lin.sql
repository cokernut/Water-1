create table `user` (
  `id` int(10) not null auto_increment,
  `user_id` varchar(20) not null comment '用户ID',
  -- utf8mb4_general_ci 这个就是排序的时候有点速度上的优势 仅此而已
  `username` varchar(64) collate utf8mb4_general_ci not null,
  `avatar` varchar(250) collate utf8mb4_general_ci comment '用户头像',
  -- 这个就是插入数据的时候 可以自动设置时间
  `create_time` timestamp null default  current_timestamp,
  -- 更新数据饿的时候 时间戳也可以自动更新
  `update_time` timestamp null default  current_timestamp on update current_timestamp,
  `state` tinyint unsigned default '0',
  primary key (`id`),
  -- 建立索引 加快存储速度 同时unique key 代表是唯一的 不能重复
  unique key `idx_user_id` (`user_id`) using btree
) engine=InnoDB
  default charset=utf8mb4
  collate=utf8mb4_general_ci comment='用户';


create table `message` (
  `id` int(10) not null auto_increment,
  `message_id` varchar(20) not null comment '消息ID',
  `send_id` varchar(20) not null comment '发送用户ID',
  `target_id` varchar(20) not null comment '接收用户ID',
  `content` varchar(1000) collate utf8mb4_general_ci not null comment '消息内容',
  `extend` varchar(500) collate utf8mb4_general_ci comment '消息扩展',
  `message_type` tinyint unsigned default '0' comment '消息类型',
  -- 这个就是插入数据的时候 可以自动设置时间
  `create_time` timestamp null default  current_timestamp,
  -- 更新数据饿的时候 时间戳也可以自动更新
  `update_time` timestamp null default  current_timestamp on update current_timestamp,
  `state` tinyint unsigned default '0' comment '消息状态（未发送、已发送、已接收、已读等）',
  primary key (`id`),
  -- 建立索引 加快存储速度 同时unique key 代表是唯一的 不能重复
  unique key `idx_message_id` (`message_id`) using btree
) engine=InnoDB
  default charset=utf8mb4
  collate=utf8mb4_general_ci comment='消息'
