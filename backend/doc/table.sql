CREATE TABLE `gift_record` (
                               `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                               `record_date` date NOT NULL COMMENT '记录日期',
                               `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
                               `relationship` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '关系',
                               `occasion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '事由(婚礼/丧事/乔迁等)',
                               `amount` decimal(10,2) NOT NULL COMMENT '金额',
                               `type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '类型: income-收礼, expense-送礼',
                               `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
                               PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='礼账记录表';