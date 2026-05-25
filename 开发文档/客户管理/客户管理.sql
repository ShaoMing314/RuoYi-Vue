-- 客户管理建表语句
-- 表名前缀：ht_（华唐）

DROP TABLE IF EXISTS ht_customer;
CREATE TABLE ht_customer (
    customer_id       BIGINT         NOT NULL AUTO_INCREMENT    COMMENT '客户ID',
    customer_name     VARCHAR(50)    DEFAULT NULL               COMMENT '客户姓名',
    customer_phone    VARCHAR(20)    DEFAULT NULL               COMMENT '客户电话',
    customer_address  VARCHAR(255)   DEFAULT NULL               COMMENT '客户地址',
    customer_type     VARCHAR(20)    DEFAULT NULL               COMMENT '客户类型（装修公司/散户/门市/其他）',
    create_by         VARCHAR(64)    DEFAULT ''                 COMMENT '创建者',
    create_time       DATETIME       DEFAULT NULL               COMMENT '创建时间',
    update_by         VARCHAR(64)    DEFAULT ''                 COMMENT '更新者',
    update_time       DATETIME       DEFAULT NULL               COMMENT '更新时间',
    remark            VARCHAR(500)   DEFAULT NULL               COMMENT '备注',
    del_flag          CHAR(1)        DEFAULT '0'               COMMENT '删除标志（0正常 1删除）',
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='客户信息表';



