-- 礼账记录表 DDL (MySQL)
-- 数据库: democursor

CREATE TABLE IF NOT EXISTS gift_record (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    record_date DATE NOT NULL COMMENT '记录日期',
    name VARCHAR(50) NOT NULL COMMENT '姓名',
    relationship VARCHAR(50) DEFAULT NULL COMMENT '关系',
    occasion VARCHAR(100) DEFAULT NULL COMMENT '事由(婚礼/丧事/乔迁等)',
    amount DECIMAL(10, 2) NOT NULL COMMENT '金额',
    type VARCHAR(10) NOT NULL COMMENT '类型: income-收礼, expense-送礼',
    remark VARCHAR(500) DEFAULT NULL COMMENT '备注',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='礼账记录表';

-- 常用查询索引(可选)
-- CREATE INDEX idx_record_date ON gift_record(record_date);
-- CREATE INDEX idx_name ON gift_record(name);
-- CREATE INDEX idx_type ON gift_record(type);
