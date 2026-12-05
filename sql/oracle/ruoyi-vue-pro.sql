/*
 Yudao Database Transfer Tool

 Source Server Type    : MySQL

 Target Server Type    : Oracle

 Date: 2026-09-20 13:27:15
*/


-- ----------------------------
-- Table structure for infra_api_access_log
-- ----------------------------
CREATE TABLE infra_api_access_log (
    id number  NOT NULL,
    trace_id varchar2(64 char) DEFAULT '' NULL,
    user_id number DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    application_name varchar2(50 char)  NULL,
    request_method varchar2(16 char) DEFAULT '' NULL,
    request_url varchar2(255 char) DEFAULT '' NULL,
    request_params clob  NULL,
    response_body clob  NULL,
    user_ip varchar2(50 char)  NULL,
    user_agent varchar2(512 char)  NULL,
    operate_module varchar2(50 char) DEFAULT NULL NULL,
    operate_name varchar2(50 char) DEFAULT NULL NULL,
    operate_type smallint DEFAULT 0 NULL,
    begin_time date  NOT NULL,
    end_time date  NOT NULL,
    duration number  NOT NULL,
    result_code number DEFAULT 0 NOT NULL,
    result_msg varchar2(512 char) DEFAULT '' NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE infra_api_access_log ADD CONSTRAINT pk_infra_api_access_log PRIMARY KEY (id);

CREATE INDEX idx_infra_api_access_log_01 ON infra_api_access_log (create_time);

COMMENT ON COLUMN infra_api_access_log.id IS '日志主键';
COMMENT ON COLUMN infra_api_access_log.trace_id IS '链路追踪编号';
COMMENT ON COLUMN infra_api_access_log.user_id IS '用户编号';
COMMENT ON COLUMN infra_api_access_log.user_type IS '用户类型';
COMMENT ON COLUMN infra_api_access_log.application_name IS '应用名';
COMMENT ON COLUMN infra_api_access_log.request_method IS '请求方法名';
COMMENT ON COLUMN infra_api_access_log.request_url IS '请求地址';
COMMENT ON COLUMN infra_api_access_log.request_params IS '请求参数';
COMMENT ON COLUMN infra_api_access_log.response_body IS '响应结果';
COMMENT ON COLUMN infra_api_access_log.user_ip IS '用户 IP';
COMMENT ON COLUMN infra_api_access_log.user_agent IS '浏览器 UA';
COMMENT ON COLUMN infra_api_access_log.operate_module IS '操作模块';
COMMENT ON COLUMN infra_api_access_log.operate_name IS '操作名';
COMMENT ON COLUMN infra_api_access_log.operate_type IS '操作分类';
COMMENT ON COLUMN infra_api_access_log.begin_time IS '开始请求时间';
COMMENT ON COLUMN infra_api_access_log.end_time IS '结束请求时间';
COMMENT ON COLUMN infra_api_access_log.duration IS '执行时长';
COMMENT ON COLUMN infra_api_access_log.result_code IS '结果码';
COMMENT ON COLUMN infra_api_access_log.result_msg IS '结果提示';
COMMENT ON COLUMN infra_api_access_log.creator IS '创建者';
COMMENT ON COLUMN infra_api_access_log.create_time IS '创建时间';
COMMENT ON COLUMN infra_api_access_log.updater IS '更新者';
COMMENT ON COLUMN infra_api_access_log.update_time IS '更新时间';
COMMENT ON COLUMN infra_api_access_log.deleted IS '是否删除';
COMMENT ON COLUMN infra_api_access_log.tenant_id IS '租户编号';
COMMENT ON TABLE infra_api_access_log IS 'API 访问日志表';

CREATE SEQUENCE infra_api_access_log_seq
    START WITH 1;
-- ----------------------------
-- Table structure for infra_api_error_log
-- ----------------------------
CREATE TABLE infra_api_error_log (
    id number  NOT NULL,
    trace_id varchar2(64 char)  NULL,
    user_id number DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    application_name varchar2(50 char)  NULL,
    request_method varchar2(16 char)  NULL,
    request_url varchar2(255 char)  NULL,
    request_params varchar2(4000 char)  NULL,
    user_ip varchar2(50 char)  NULL,
    user_agent varchar2(512 char)  NULL,
    exception_time date  NOT NULL,
    exception_name varchar2(128 char) DEFAULT '' NULL,
    exception_message clob  NULL,
    exception_root_cause_message clob  NULL,
    exception_stack_trace clob  NULL,
    exception_class_name varchar2(512 char)  NULL,
    exception_file_name varchar2(512 char)  NULL,
    exception_method_name varchar2(512 char)  NULL,
    exception_line_number number  NOT NULL,
    process_status smallint  NOT NULL,
    process_time date DEFAULT NULL NULL,
    process_user_id number DEFAULT 0 NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE infra_api_error_log ADD CONSTRAINT pk_infra_api_error_log PRIMARY KEY (id);

CREATE INDEX idx_infra_api_error_log_01 ON infra_api_error_log (create_time);

COMMENT ON COLUMN infra_api_error_log.id IS '编号';
COMMENT ON COLUMN infra_api_error_log.trace_id IS '链路追踪编号';
COMMENT ON COLUMN infra_api_error_log.user_id IS '用户编号';
COMMENT ON COLUMN infra_api_error_log.user_type IS '用户类型';
COMMENT ON COLUMN infra_api_error_log.application_name IS '应用名';
COMMENT ON COLUMN infra_api_error_log.request_method IS '请求方法名';
COMMENT ON COLUMN infra_api_error_log.request_url IS '请求地址';
COMMENT ON COLUMN infra_api_error_log.request_params IS '请求参数';
COMMENT ON COLUMN infra_api_error_log.user_ip IS '用户 IP';
COMMENT ON COLUMN infra_api_error_log.user_agent IS '浏览器 UA';
COMMENT ON COLUMN infra_api_error_log.exception_time IS '异常发生时间';
COMMENT ON COLUMN infra_api_error_log.exception_name IS '异常名';
COMMENT ON COLUMN infra_api_error_log.exception_message IS '异常导致的消息';
COMMENT ON COLUMN infra_api_error_log.exception_root_cause_message IS '异常导致的根消息';
COMMENT ON COLUMN infra_api_error_log.exception_stack_trace IS '异常的栈轨迹';
COMMENT ON COLUMN infra_api_error_log.exception_class_name IS '异常发生的类全名';
COMMENT ON COLUMN infra_api_error_log.exception_file_name IS '异常发生的类文件';
COMMENT ON COLUMN infra_api_error_log.exception_method_name IS '异常发生的方法名';
COMMENT ON COLUMN infra_api_error_log.exception_line_number IS '异常发生的方法所在行';
COMMENT ON COLUMN infra_api_error_log.process_status IS '处理状态';
COMMENT ON COLUMN infra_api_error_log.process_time IS '处理时间';
COMMENT ON COLUMN infra_api_error_log.process_user_id IS '处理用户编号';
COMMENT ON COLUMN infra_api_error_log.creator IS '创建者';
COMMENT ON COLUMN infra_api_error_log.create_time IS '创建时间';
COMMENT ON COLUMN infra_api_error_log.updater IS '更新者';
COMMENT ON COLUMN infra_api_error_log.update_time IS '更新时间';
COMMENT ON COLUMN infra_api_error_log.deleted IS '是否删除';
COMMENT ON COLUMN infra_api_error_log.tenant_id IS '租户编号';
COMMENT ON TABLE infra_api_error_log IS '系统异常日志';

CREATE SEQUENCE infra_api_error_log_seq
    START WITH 1;
-- ----------------------------
-- Table structure for infra_codegen_column
-- ----------------------------
CREATE TABLE infra_codegen_column (
    id number  NOT NULL,
    table_id number  NOT NULL,
    column_name varchar2(200 char)  NULL,
    data_type varchar2(100 char)  NULL,
    column_comment varchar2(500 char)  NULL,
    nullable number(1,0)  NOT NULL,
    primary_key number(1,0)  NOT NULL,
    ordinal_position number  NOT NULL,
    java_type varchar2(32 char)  NULL,
    java_field varchar2(64 char)  NULL,
    dict_type varchar2(200 char) DEFAULT '' NULL,
    example varchar2(64 char) DEFAULT NULL NULL,
    create_operation number(1,0)  NOT NULL,
    update_operation number(1,0)  NOT NULL,
    list_operation number(1,0)  NOT NULL,
    list_operation_condition varchar2(32 char) DEFAULT '=' NULL,
    list_operation_result number(1,0)  NOT NULL,
    html_type varchar2(32 char)  NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_codegen_column ADD CONSTRAINT pk_infra_codegen_column PRIMARY KEY (id);

CREATE INDEX idx_infra_codegen_column_01 ON infra_codegen_column (table_id);

COMMENT ON COLUMN infra_codegen_column.id IS '编号';
COMMENT ON COLUMN infra_codegen_column.table_id IS '表编号';
COMMENT ON COLUMN infra_codegen_column.column_name IS '字段名';
COMMENT ON COLUMN infra_codegen_column.data_type IS '字段类型';
COMMENT ON COLUMN infra_codegen_column.column_comment IS '字段描述';
COMMENT ON COLUMN infra_codegen_column.nullable IS '是否允许为空';
COMMENT ON COLUMN infra_codegen_column.primary_key IS '是否主键';
COMMENT ON COLUMN infra_codegen_column.ordinal_position IS '排序';
COMMENT ON COLUMN infra_codegen_column.java_type IS 'Java 属性类型';
COMMENT ON COLUMN infra_codegen_column.java_field IS 'Java 属性名';
COMMENT ON COLUMN infra_codegen_column.dict_type IS '字典类型';
COMMENT ON COLUMN infra_codegen_column.example IS '数据示例';
COMMENT ON COLUMN infra_codegen_column.create_operation IS '是否为 Create 创建操作的字段';
COMMENT ON COLUMN infra_codegen_column.update_operation IS '是否为 Update 更新操作的字段';
COMMENT ON COLUMN infra_codegen_column.list_operation IS '是否为 List 查询操作的字段';
COMMENT ON COLUMN infra_codegen_column.list_operation_condition IS 'List 查询操作的条件类型';
COMMENT ON COLUMN infra_codegen_column.list_operation_result IS '是否为 List 查询操作的返回字段';
COMMENT ON COLUMN infra_codegen_column.html_type IS '显示类型';
COMMENT ON COLUMN infra_codegen_column.creator IS '创建者';
COMMENT ON COLUMN infra_codegen_column.create_time IS '创建时间';
COMMENT ON COLUMN infra_codegen_column.updater IS '更新者';
COMMENT ON COLUMN infra_codegen_column.update_time IS '更新时间';
COMMENT ON COLUMN infra_codegen_column.deleted IS '是否删除';
COMMENT ON TABLE infra_codegen_column IS '代码生成表字段定义';

CREATE SEQUENCE infra_codegen_column_seq
    START WITH 1;
-- ----------------------------
-- Table structure for infra_codegen_table
-- ----------------------------
CREATE TABLE infra_codegen_table (
    id number  NOT NULL,
    data_source_config_id number  NOT NULL,
    scene smallint DEFAULT 1 NOT NULL,
    table_name varchar2(200 char) DEFAULT '' NULL,
    table_comment varchar2(500 char) DEFAULT '' NULL,
    remark varchar2(500 char) DEFAULT NULL NULL,
    module_name varchar2(30 char)  NULL,
    business_name varchar2(30 char)  NULL,
    class_name varchar2(100 char) DEFAULT '' NULL,
    class_comment varchar2(50 char)  NULL,
    author varchar2(50 char)  NULL,
    template_type smallint DEFAULT 1 NOT NULL,
    front_type smallint  NOT NULL,
    parent_menu_id number DEFAULT NULL NULL,
    master_table_id number DEFAULT NULL NULL,
    sub_join_column_id number DEFAULT NULL NULL,
    sub_join_many number(1,0) DEFAULT NULL NULL,
    tree_parent_column_id number DEFAULT NULL NULL,
    tree_name_column_id number DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_codegen_table ADD CONSTRAINT pk_infra_codegen_table PRIMARY KEY (id);

COMMENT ON COLUMN infra_codegen_table.id IS '编号';
COMMENT ON COLUMN infra_codegen_table.data_source_config_id IS '数据源配置的编号';
COMMENT ON COLUMN infra_codegen_table.scene IS '生成场景';
COMMENT ON COLUMN infra_codegen_table.table_name IS '表名称';
COMMENT ON COLUMN infra_codegen_table.table_comment IS '表描述';
COMMENT ON COLUMN infra_codegen_table.remark IS '备注';
COMMENT ON COLUMN infra_codegen_table.module_name IS '模块名';
COMMENT ON COLUMN infra_codegen_table.business_name IS '业务名';
COMMENT ON COLUMN infra_codegen_table.class_name IS '类名称';
COMMENT ON COLUMN infra_codegen_table.class_comment IS '类描述';
COMMENT ON COLUMN infra_codegen_table.author IS '作者';
COMMENT ON COLUMN infra_codegen_table.template_type IS '模板类型';
COMMENT ON COLUMN infra_codegen_table.front_type IS '前端类型';
COMMENT ON COLUMN infra_codegen_table.parent_menu_id IS '父菜单编号';
COMMENT ON COLUMN infra_codegen_table.master_table_id IS '主表的编号';
COMMENT ON COLUMN infra_codegen_table.sub_join_column_id IS '子表关联主表的字段编号';
COMMENT ON COLUMN infra_codegen_table.sub_join_many IS '主表与子表是否一对多';
COMMENT ON COLUMN infra_codegen_table.tree_parent_column_id IS '树表的父字段编号';
COMMENT ON COLUMN infra_codegen_table.tree_name_column_id IS '树表的名字字段编号';
COMMENT ON COLUMN infra_codegen_table.creator IS '创建者';
COMMENT ON COLUMN infra_codegen_table.create_time IS '创建时间';
COMMENT ON COLUMN infra_codegen_table.updater IS '更新者';
COMMENT ON COLUMN infra_codegen_table.update_time IS '更新时间';
COMMENT ON COLUMN infra_codegen_table.deleted IS '是否删除';
COMMENT ON TABLE infra_codegen_table IS '代码生成表定义';

CREATE SEQUENCE infra_codegen_table_seq
    START WITH 1;
-- ----------------------------
-- Table structure for infra_config
-- ----------------------------
CREATE TABLE infra_config (
    id number  NOT NULL,
    category varchar2(50 char)  NULL,
    type smallint  NOT NULL,
    name varchar2(100 char) DEFAULT '' NULL,
    config_key varchar2(100 char) DEFAULT '' NULL,
    value varchar2(500 char) DEFAULT '' NULL,
    visible number(1,0)  NOT NULL,
    remark varchar2(500 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_config ADD CONSTRAINT pk_infra_config PRIMARY KEY (id);

CREATE INDEX idx_infra_config_01 ON infra_config (config_key);

COMMENT ON COLUMN infra_config.id IS '参数主键';
COMMENT ON COLUMN infra_config.category IS '参数分组';
COMMENT ON COLUMN infra_config.type IS '参数类型';
COMMENT ON COLUMN infra_config.name IS '参数名称';
COMMENT ON COLUMN infra_config.config_key IS '参数键名';
COMMENT ON COLUMN infra_config.value IS '参数键值';
COMMENT ON COLUMN infra_config.visible IS '是否可见';
COMMENT ON COLUMN infra_config.remark IS '备注';
COMMENT ON COLUMN infra_config.creator IS '创建者';
COMMENT ON COLUMN infra_config.create_time IS '创建时间';
COMMENT ON COLUMN infra_config.updater IS '更新者';
COMMENT ON COLUMN infra_config.update_time IS '更新时间';
COMMENT ON COLUMN infra_config.deleted IS '是否删除';
COMMENT ON TABLE infra_config IS '参数配置表';

-- ----------------------------
-- Records of infra_config
-- ----------------------------
-- @formatter:off
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (2, 'biz', 1, '用户管理-账号初始密码', 'system.user.init-password', '123456', '0', '初始化密码 123456', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-07-20 17:22:47', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (7, 'url', 2, 'MySQL 监控的地址', 'url.druid', '', '1', '', '1', to_date('2023-04-07 13:41:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-04-07 14:33:38', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (8, 'url', 2, 'SkyWalking 监控的地址', 'url.skywalking', '', '1', '', '1', to_date('2023-04-07 13:41:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-04-07 14:57:03', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (9, 'url', 2, 'Spring Boot Admin 监控的地址', 'url.spring-boot-admin', '', '1', '', '1', to_date('2023-04-07 13:41:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-04-07 14:52:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (10, 'url', 2, 'Swagger 接口文档的地址', 'url.swagger', '', '1', '', '1', to_date('2023-04-07 13:41:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-04-07 14:59:00', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (13, '用户管理-账号初始密码', 2, '用户管理-注册开关', 'system.user.register-enabled', 'true', '0', '', '1', to_date('2025-04-26 17:23:41', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-26 17:23:41', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE infra_config_seq
    START WITH 14;
-- ----------------------------
-- Table structure for infra_data_source_config
-- ----------------------------
CREATE TABLE infra_data_source_config (
    id number  NOT NULL,
    name varchar2(100 char) DEFAULT '' NULL,
    url varchar2(1024 char)  NULL,
    username varchar2(255 char)  NULL,
    password varchar2(255 char) DEFAULT '' NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_data_source_config ADD CONSTRAINT pk_infra_data_source_config PRIMARY KEY (id);

COMMENT ON COLUMN infra_data_source_config.id IS '主键编号';
COMMENT ON COLUMN infra_data_source_config.name IS '参数名称';
COMMENT ON COLUMN infra_data_source_config.url IS '数据源连接';
COMMENT ON COLUMN infra_data_source_config.username IS '用户名';
COMMENT ON COLUMN infra_data_source_config.password IS '密码';
COMMENT ON COLUMN infra_data_source_config.creator IS '创建者';
COMMENT ON COLUMN infra_data_source_config.create_time IS '创建时间';
COMMENT ON COLUMN infra_data_source_config.updater IS '更新者';
COMMENT ON COLUMN infra_data_source_config.update_time IS '更新时间';
COMMENT ON COLUMN infra_data_source_config.deleted IS '是否删除';
COMMENT ON TABLE infra_data_source_config IS '数据源配置表';

CREATE SEQUENCE infra_data_source_config_seq
    START WITH 1;
-- ----------------------------
-- Table structure for infra_file
-- ----------------------------
CREATE TABLE infra_file (
    id number  NOT NULL,
    config_id number DEFAULT NULL NULL,
    name varchar2(256 char) DEFAULT NULL NULL,
    path varchar2(512 char)  NULL,
    url varchar2(1024 char)  NULL,
    type varchar2(128 char) DEFAULT NULL NULL,
    "size" number  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_file ADD CONSTRAINT pk_infra_file PRIMARY KEY (id);

COMMENT ON COLUMN infra_file.id IS '文件编号';
COMMENT ON COLUMN infra_file.config_id IS '配置编号';
COMMENT ON COLUMN infra_file.name IS '文件名';
COMMENT ON COLUMN infra_file.path IS '文件路径';
COMMENT ON COLUMN infra_file.url IS '文件 URL';
COMMENT ON COLUMN infra_file.type IS '文件类型';
COMMENT ON COLUMN infra_file."size" IS '文件大小';
COMMENT ON COLUMN infra_file.creator IS '创建者';
COMMENT ON COLUMN infra_file.create_time IS '创建时间';
COMMENT ON COLUMN infra_file.updater IS '更新者';
COMMENT ON COLUMN infra_file.update_time IS '更新时间';
COMMENT ON COLUMN infra_file.deleted IS '是否删除';
COMMENT ON TABLE infra_file IS '文件表';

CREATE SEQUENCE infra_file_seq
    START WITH 1;
-- ----------------------------
-- Table structure for infra_file_config
-- ----------------------------
CREATE TABLE infra_file_config (
    id number  NOT NULL,
    name varchar2(63 char)  NULL,
    storage smallint  NOT NULL,
    remark varchar2(255 char) DEFAULT NULL NULL,
    master number(1,0)  NOT NULL,
    config varchar2(4000 char)  NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_file_config ADD CONSTRAINT pk_infra_file_config PRIMARY KEY (id);

COMMENT ON COLUMN infra_file_config.id IS '编号';
COMMENT ON COLUMN infra_file_config.name IS '配置名';
COMMENT ON COLUMN infra_file_config.storage IS '存储器';
COMMENT ON COLUMN infra_file_config.remark IS '备注';
COMMENT ON COLUMN infra_file_config.master IS '是否为主配置';
COMMENT ON COLUMN infra_file_config.config IS '存储配置';
COMMENT ON COLUMN infra_file_config.creator IS '创建者';
COMMENT ON COLUMN infra_file_config.create_time IS '创建时间';
COMMENT ON COLUMN infra_file_config.updater IS '更新者';
COMMENT ON COLUMN infra_file_config.update_time IS '更新时间';
COMMENT ON COLUMN infra_file_config.deleted IS '是否删除';
COMMENT ON TABLE infra_file_config IS '文件配置表';

-- ----------------------------
-- Records of infra_file_config
-- ----------------------------
-- @formatter:off
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (4, '数据库（示例）', 1, '我是数据库', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.db.DBFileClientConfig","domain":"http://127.0.0.1:48080"}', '1', to_date('2022-03-15 23:56:24', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-01 16:54:50', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (22, '七牛存储器（示例）', 20, '请换成你自己的密钥！！！', '1', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"s3-cn-south-1.qiniucs.com","domain":"http://test.yudao.iocoder.cn","bucket":"ruoyi-vue-pro","accessKey":"3TvrJ70gl2Gt6IBe7_IZT1F6i_k0iMuRtyEv4EyS","accessSecret":"wd0tbVBYlp0S-ihA8Qg2hPLncoP83wyrIq24OZuY","enablePathStyleAccess":false,"enablePublicAccess":true,"region":null}', '1', to_date('2024-01-13 22:11:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-01 16:54:50', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (24, '腾讯云存储（示例）', 20, '请换成你的密钥！！！', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"https://cos.ap-shanghai.myqcloud.com","domain":"http://tengxun-oss.iocoder.cn","bucket":"aoteman-1255880240","accessKey":"AKIDAF6WSh1uiIjwqtrOsGSN3WryqTM6cTMt","accessSecret":"X","enablePathStyleAccess":false,"enablePublicAccess":true}', '1', to_date('2024-11-09 16:03:22', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (25, '阿里云存储（示例）', 20, '', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"oss-cn-beijing.aliyuncs.com","domain":"http://ali-oss.iocoder.cn","bucket":"yunai-aoteman","accessKey":"LTAI5tEQLgnDyjh3WpNcdMKA","accessSecret":"X","enablePathStyleAccess":false,"enablePublicAccess":true}', '1', to_date('2024-11-09 16:47:08', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (26, '火山云存储（示例）', 20, '', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"tos-s3-cn-beijing.volces.com","domain":null,"bucket":"yunai","accessKey":"AKLTZjc3Zjc4MzZmMjU3NDk0ZTgxYmIyMmFkNTIwMDI1ZGE","accessSecret":"X==","enablePathStyleAccess":false,"enablePublicAccess":true}', '1', to_date('2024-11-09 16:56:42', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (27, '华为云存储（示例）', 20, '', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"obs.cn-east-3.myhuaweicloud.com","domain":"","bucket":"yudao","accessKey":"PVDONDEIOTW88LF8DC4U","accessSecret":"X","enablePathStyleAccess":false,"enablePublicAccess":true}', '1', to_date('2024-11-09 17:18:41', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (28, 'MinIO 存储（示例）', 20, '', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://127.0.0.1:9000","domain":"http://127.0.0.1:9000/yudao","bucket":"yudao","accessKey":"admin","accessSecret":"password","enablePathStyleAccess":false,"enablePublicAccess":true}', '1', to_date('2024-11-09 17:43:10', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (29, '本地存储（示例）', 10, 'mac/linux 使用 /，windows 使用 \\', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.local.LocalFileClientConfig","basePath":"/Users/yunai/tmp/file","domain":"http://127.0.0.1:48080"}', '1', to_date('2025-05-02 11:25:45', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (30, 'SFTP 存储（示例）', 12, '', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.sftp.SftpFileClientConfig","basePath":"/upload","domain":"http://127.0.0.1:48080","host":"127.0.0.1","port":2222,"username":"foo","password":"pass"}', '1', to_date('2025-05-02 16:34:10', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (34, '七牛云存储【私有】（示例）', 20, '请换成你自己的密钥！！！', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"s3.cn-south-1.qiniucs.com","domain":"http://t151glocd.hn-bkt.clouddn.com","bucket":"ruoyi-vue-pro-private","accessKey":"3TvrJ70gl2Gt6IBe7_IZT1F6i_k0iMuRtyEv4EyS","accessSecret":"wd0tbVBYlp0S-ihA8Qg2hPLncoP83wyrIq24OZuY","enablePathStyleAccess":false,"enablePublicAccess":false}', '1', to_date('2025-08-17 21:22:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (35, '1', 20, '1', '0', '{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://www.baidu.com","domain":"http://www.xxx.com","bucket":"1","accessKey":"2","accessSecret":"3","enablePathStyleAccess":false,"enablePublicAccess":false,"region":"1"}', '1', to_date('2025-10-02 14:32:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-02 15:35:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE infra_file_config_seq
    START WITH 36;
-- ----------------------------
-- Table structure for infra_file_content
-- ----------------------------
CREATE TABLE infra_file_content (
    id number  NOT NULL,
    config_id number  NOT NULL,
    path varchar2(512 char)  NULL,
    content blob  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_file_content ADD CONSTRAINT pk_infra_file_content PRIMARY KEY (id);

CREATE INDEX idx_infra_file_content_01 ON infra_file_content (config_id, path);

COMMENT ON COLUMN infra_file_content.id IS '编号';
COMMENT ON COLUMN infra_file_content.config_id IS '配置编号';
COMMENT ON COLUMN infra_file_content.path IS '文件路径';
COMMENT ON COLUMN infra_file_content.content IS '文件内容';
COMMENT ON COLUMN infra_file_content.creator IS '创建者';
COMMENT ON COLUMN infra_file_content.create_time IS '创建时间';
COMMENT ON COLUMN infra_file_content.updater IS '更新者';
COMMENT ON COLUMN infra_file_content.update_time IS '更新时间';
COMMENT ON COLUMN infra_file_content.deleted IS '是否删除';
COMMENT ON TABLE infra_file_content IS '文件表';

CREATE SEQUENCE infra_file_content_seq
    START WITH 1;
-- ----------------------------
-- Table structure for infra_job
-- ----------------------------
CREATE TABLE infra_job (
    id number  NOT NULL,
    name varchar2(32 char)  NULL,
    status smallint  NOT NULL,
    handler_name varchar2(64 char)  NULL,
    handler_param varchar2(255 char) DEFAULT NULL NULL,
    cron_expression varchar2(32 char)  NULL,
    retry_count number DEFAULT 0 NOT NULL,
    retry_interval number DEFAULT 0 NOT NULL,
    monitor_timeout number DEFAULT 0 NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_job ADD CONSTRAINT pk_infra_job PRIMARY KEY (id);

COMMENT ON COLUMN infra_job.id IS '任务编号';
COMMENT ON COLUMN infra_job.name IS '任务名称';
COMMENT ON COLUMN infra_job.status IS '任务状态';
COMMENT ON COLUMN infra_job.handler_name IS '处理器的名字';
COMMENT ON COLUMN infra_job.handler_param IS '处理器的参数';
COMMENT ON COLUMN infra_job.cron_expression IS 'CRON 表达式';
COMMENT ON COLUMN infra_job.retry_count IS '重试次数';
COMMENT ON COLUMN infra_job.retry_interval IS '重试间隔';
COMMENT ON COLUMN infra_job.monitor_timeout IS '监控超时时间';
COMMENT ON COLUMN infra_job.creator IS '创建者';
COMMENT ON COLUMN infra_job.create_time IS '创建时间';
COMMENT ON COLUMN infra_job.updater IS '更新者';
COMMENT ON COLUMN infra_job.update_time IS '更新时间';
COMMENT ON COLUMN infra_job.deleted IS '是否删除';
COMMENT ON TABLE infra_job IS '定时任务表';

-- ----------------------------
-- Records of infra_job
-- ----------------------------
-- @formatter:off
COMMIT;
-- @formatter:on

CREATE SEQUENCE infra_job_seq
    START WITH 12909;
-- ----------------------------
-- Table structure for infra_job_log
-- ----------------------------
CREATE TABLE infra_job_log (
    id number  NOT NULL,
    job_id number  NOT NULL,
    handler_name varchar2(64 char)  NULL,
    handler_param varchar2(255 char) DEFAULT NULL NULL,
    execute_index smallint DEFAULT 1 NOT NULL,
    begin_time date  NOT NULL,
    end_time date DEFAULT NULL NULL,
    duration number DEFAULT NULL NULL,
    status smallint  NOT NULL,
    result varchar2(4000 char) DEFAULT '' NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE infra_job_log ADD CONSTRAINT pk_infra_job_log PRIMARY KEY (id);

CREATE INDEX idx_infra_job_log_01 ON infra_job_log (job_id);
CREATE INDEX idx_infra_job_log_02 ON infra_job_log (create_time);

COMMENT ON COLUMN infra_job_log.id IS '日志编号';
COMMENT ON COLUMN infra_job_log.job_id IS '任务编号';
COMMENT ON COLUMN infra_job_log.handler_name IS '处理器的名字';
COMMENT ON COLUMN infra_job_log.handler_param IS '处理器的参数';
COMMENT ON COLUMN infra_job_log.execute_index IS '第几次执行';
COMMENT ON COLUMN infra_job_log.begin_time IS '开始执行时间';
COMMENT ON COLUMN infra_job_log.end_time IS '结束执行时间';
COMMENT ON COLUMN infra_job_log.duration IS '执行时长';
COMMENT ON COLUMN infra_job_log.status IS '任务状态';
COMMENT ON COLUMN infra_job_log.result IS '结果数据';
COMMENT ON COLUMN infra_job_log.creator IS '创建者';
COMMENT ON COLUMN infra_job_log.create_time IS '创建时间';
COMMENT ON COLUMN infra_job_log.updater IS '更新者';
COMMENT ON COLUMN infra_job_log.update_time IS '更新时间';
COMMENT ON COLUMN infra_job_log.deleted IS '是否删除';
COMMENT ON TABLE infra_job_log IS '定时任务日志表';

CREATE SEQUENCE infra_job_log_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_dept
-- ----------------------------
CREATE TABLE system_dept (
    id number  NOT NULL,
    name varchar2(30 char) DEFAULT '' NULL,
    parent_id number DEFAULT 0 NOT NULL,
    sort number DEFAULT 0 NOT NULL,
    leader_user_id number DEFAULT NULL NULL,
    phone varchar2(11 char) DEFAULT NULL NULL,
    email varchar2(50 char) DEFAULT NULL NULL,
    status smallint  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_dept ADD CONSTRAINT pk_system_dept PRIMARY KEY (id);

COMMENT ON COLUMN system_dept.id IS '部门id';
COMMENT ON COLUMN system_dept.name IS '部门名称';
COMMENT ON COLUMN system_dept.parent_id IS '父部门id';
COMMENT ON COLUMN system_dept.sort IS '显示顺序';
COMMENT ON COLUMN system_dept.leader_user_id IS '负责人';
COMMENT ON COLUMN system_dept.phone IS '联系电话';
COMMENT ON COLUMN system_dept.email IS '邮箱';
COMMENT ON COLUMN system_dept.status IS '部门状态（0正常 1停用）';
COMMENT ON COLUMN system_dept.creator IS '创建者';
COMMENT ON COLUMN system_dept.create_time IS '创建时间';
COMMENT ON COLUMN system_dept.updater IS '更新者';
COMMENT ON COLUMN system_dept.update_time IS '更新时间';
COMMENT ON COLUMN system_dept.deleted IS '是否删除';
COMMENT ON COLUMN system_dept.tenant_id IS '租户编号';
COMMENT ON TABLE system_dept IS '部门表';

-- ----------------------------
-- Records of system_dept
-- ----------------------------
-- @formatter:off
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (100, '芋道源码', 0, 0, 1, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-01-04 18:01:12', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (101, '深圳总公司', 100, 1, 104, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-03-29 15:49:55', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (102, '长沙分公司', 100, 2, NULL, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2021-12-15 05:01:40', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (103, '研发部门', 101, 1, 104, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-01-04 18:01:24', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (104, '市场部门', 101, 2, NULL, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2021-12-15 05:01:38', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (105, '测试部门', 101, 3, NULL, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-05-16 20:25:15', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (106, '财务部门', 101, 4, 103, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '103', to_date('2022-01-15 21:32:22', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (107, '运维部门', 101, 5, 1, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-12-02 09:28:22', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (108, '市场部门', 102, 1, NULL, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-02-16 08:35:45', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (109, '财务部门', 102, 2, NULL, '15888888888', 'ry@qq.com', 0, 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2021-12-15 05:01:29', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (110, '新部门', 0, 1, NULL, NULL, NULL, 0, '110', to_date('2022-02-23 20:46:30', 'SYYYY-MM-DD HH24:MI:SS'), '110', to_date('2022-02-23 20:46:30', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (111, '顶级部门', 0, 1, NULL, NULL, NULL, 0, '113', to_date('2022-03-07 21:44:50', 'SYYYY-MM-DD HH24:MI:SS'), '113', to_date('2022-03-07 21:44:50', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (112, '产品部门', 101, 100, 1, NULL, NULL, 1, '1', to_date('2023-12-02 09:45:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-12-02 09:45:31', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (113, '支持部门', 102, 3, 104, NULL, NULL, 1, '1', to_date('2023-12-02 09:47:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-03-29 15:00:56', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (116, '某个子部门', 0, 1, NULL, NULL, NULL, 0, '1', to_date('2025-12-08 14:51:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-08 14:51:12', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (117, '某个子部门 2', 0, 2, NULL, NULL, NULL, 0, '1', to_date('2025-12-08 14:51:25', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-08 14:51:25', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_dept_seq
    START WITH 118;
-- ----------------------------
-- Table structure for system_dict_data
-- ----------------------------
CREATE TABLE system_dict_data (
    id number  NOT NULL,
    sort number DEFAULT 0 NOT NULL,
    label varchar2(100 char) DEFAULT '' NULL,
    value varchar2(100 char) DEFAULT '' NULL,
    dict_type varchar2(100 char) DEFAULT '' NULL,
    status smallint DEFAULT 0 NOT NULL,
    color_type varchar2(100 char) DEFAULT '' NULL,
    css_class varchar2(100 char) DEFAULT '' NULL,
    remark varchar2(500 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_dict_data ADD CONSTRAINT pk_system_dict_data PRIMARY KEY (id);

COMMENT ON COLUMN system_dict_data.id IS '字典编码';
COMMENT ON COLUMN system_dict_data.sort IS '字典排序';
COMMENT ON COLUMN system_dict_data.label IS '字典标签';
COMMENT ON COLUMN system_dict_data.value IS '字典键值';
COMMENT ON COLUMN system_dict_data.dict_type IS '字典类型';
COMMENT ON COLUMN system_dict_data.status IS '状态（0正常 1停用）';
COMMENT ON COLUMN system_dict_data.color_type IS '颜色类型';
COMMENT ON COLUMN system_dict_data.css_class IS 'css 样式';
COMMENT ON COLUMN system_dict_data.remark IS '备注';
COMMENT ON COLUMN system_dict_data.creator IS '创建者';
COMMENT ON COLUMN system_dict_data.create_time IS '创建时间';
COMMENT ON COLUMN system_dict_data.updater IS '更新者';
COMMENT ON COLUMN system_dict_data.update_time IS '更新时间';
COMMENT ON COLUMN system_dict_data.deleted IS '是否删除';
COMMENT ON TABLE system_dict_data IS '字典数据表';

-- ----------------------------
-- Records of system_dict_data
-- ----------------------------
-- @formatter:off
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (1, 1, '男', '1', 'system_user_sex', 0, 'primary', 'A', '性别男', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (2, 2, '女', '2', 'system_user_sex', 0, 'success', '', '性别女', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (3, 1, '正常', '1', 'infra_job_status', 0, 'success', '', '正常状态', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (4, 2, '暂停', '2', 'infra_job_status', 0, 'danger', '', '停用状态', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (5, 1, '系统内置', '1', 'infra_config_type', 0, 'danger', '', '参数类型 - 系统内置', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (6, 2, '自定义', '2', 'infra_config_type', 0, 'primary', '', '参数类型 - 自定义', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (7, 1, '通知', '1', 'system_notice_type', 0, 'success', '', '通知', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (8, 2, '公告', '2', 'system_notice_type', 0, 'info', '', '公告', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (9, 0, '其它', '0', 'infra_operate_type', 0, 'default', '', '其它操作', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (10, 1, '查询', '1', 'infra_operate_type', 0, 'info', '', '查询操作', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (11, 2, '新增', '2', 'infra_operate_type', 0, 'primary', '', '新增操作', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (12, 3, '修改', '3', 'infra_operate_type', 0, 'warning', '', '修改操作', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (13, 4, '删除', '4', 'infra_operate_type', 0, 'danger', '', '删除操作', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (14, 5, '导出', '5', 'infra_operate_type', 0, 'default', '', '导出操作', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (15, 6, '导入', '6', 'infra_operate_type', 0, 'default', '', '导入操作', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (16, 1, '开启', '0', 'common_status', 0, 'primary', '', '开启状态', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (17, 2, '关闭', '1', 'common_status', 0, 'info', '', '关闭状态', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (18, 1, '目录', '1', 'system_menu_type', 0, '', '', '目录', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (19, 2, '菜单', '2', 'system_menu_type', 0, '', '', '菜单', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (20, 3, '按钮', '3', 'system_menu_type', 0, '', '', '按钮', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (21, 1, '内置', '1', 'system_role_type', 0, 'danger', '', '内置角色', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (22, 2, '自定义', '2', 'system_role_type', 0, 'primary', '', '自定义角色', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (23, 1, '全部数据权限', '1', 'system_data_scope', 0, '', '', '全部数据权限', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (24, 2, '指定部门数据权限', '2', 'system_data_scope', 0, '', '', '指定部门数据权限', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (25, 3, '本部门数据权限', '3', 'system_data_scope', 0, '', '', '本部门数据权限', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (26, 4, '本部门及以下数据权限', '4', 'system_data_scope', 0, '', '', '本部门及以下数据权限', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (27, 5, '仅本人数据权限', '5', 'system_data_scope', 0, '', '', '仅本人数据权限', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (28, 0, '成功', '0', 'system_login_result', 0, 'success', '', '登陆结果 - 成功', '', to_date('2021-01-18 06:17:36', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (29, 10, '账号或密码不正确', '10', 'system_login_result', 0, 'primary', '', '登陆结果 - 账号或密码不正确', '', to_date('2021-01-18 06:17:54', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (30, 20, '用户被禁用', '20', 'system_login_result', 0, 'warning', '', '登陆结果 - 用户被禁用', '', to_date('2021-01-18 06:17:54', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (31, 30, '验证码不存在', '30', 'system_login_result', 0, 'info', '', '登陆结果 - 验证码不存在', '', to_date('2021-01-18 06:17:54', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (32, 31, '验证码不正确', '31', 'system_login_result', 0, 'info', '', '登陆结果 - 验证码不正确', '', to_date('2021-01-18 06:17:54', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (33, 100, '未知异常', '100', 'system_login_result', 0, 'danger', '', '登陆结果 - 未知异常', '', to_date('2021-01-18 06:17:54', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (34, 1, '是', 'true', 'infra_boolean_string', 0, 'danger', '', 'Boolean 是否类型 - 是', '', to_date('2021-01-19 03:20:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (35, 1, '否', 'false', 'infra_boolean_string', 0, 'info', '', 'Boolean 是否类型 - 否', '', to_date('2021-01-19 03:20:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (36, 1, '单表（增删改查）', '1', 'infra_codegen_template_type', 0, '', '', NULL, '', to_date('2021-02-05 07:09:06', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (37, 2, '树表（增删改查）', '2', 'infra_codegen_template_type', 0, '', '', NULL, '', to_date('2021-02-05 07:14:46', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (38, 0, '初始化中', '0', 'infra_job_status', 0, 'primary', '', NULL, '', to_date('2021-02-07 07:46:49', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (39, 0, '运行中', '0', 'infra_job_log_status', 0, 'primary', '', 'RUNNING', '', to_date('2021-02-08 10:04:24', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (40, 1, '成功', '1', 'infra_job_log_status', 0, 'success', '', NULL, '', to_date('2021-02-08 10:06:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (41, 2, '失败', '2', 'infra_job_log_status', 0, 'warning', '', '失败', '', to_date('2021-02-08 10:07:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (42, 1, '会员', '1', 'user_type', 0, 'primary', '', NULL, '', to_date('2021-02-26 00:16:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (43, 2, '管理员', '2', 'user_type', 0, 'success', '', NULL, '', to_date('2021-02-26 00:16:34', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (44, 0, '未处理', '0', 'infra_api_error_log_process_status', 0, 'primary', '', NULL, '', to_date('2021-02-26 07:07:19', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (45, 1, '已处理', '1', 'infra_api_error_log_process_status', 0, 'success', '', NULL, '', to_date('2021-02-26 07:07:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (46, 2, '已忽略', '2', 'infra_api_error_log_process_status', 0, 'danger', '', NULL, '', to_date('2021-02-26 07:07:34', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (47, 1, '阿里云', 'ALIYUN', 'system_sms_channel_code', 0, 'primary', '', NULL, '1', to_date('2021-04-05 01:05:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (48, 1, '验证码', '1', 'system_sms_template_type', 0, 'warning', '', NULL, '1', to_date('2021-04-05 21:50:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (49, 2, '通知', '2', 'system_sms_template_type', 0, 'primary', '', NULL, '1', to_date('2021-04-05 21:51:08', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (50, 0, '营销', '3', 'system_sms_template_type', 0, 'danger', '', NULL, '1', to_date('2021-04-05 21:51:15', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (51, 0, '初始化', '0', 'system_sms_send_status', 0, 'primary', '', NULL, '1', to_date('2021-04-11 20:18:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (52, 1, '发送成功', '10', 'system_sms_send_status', 0, 'success', '', NULL, '1', to_date('2021-04-11 20:18:43', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (53, 2, '发送失败', '20', 'system_sms_send_status', 0, 'danger', '', NULL, '1', to_date('2021-04-11 20:18:49', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (54, 3, '不发送', '30', 'system_sms_send_status', 0, 'info', '', NULL, '1', to_date('2021-04-11 20:19:44', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (55, 0, '等待结果', '0', 'system_sms_receive_status', 0, 'primary', '', NULL, '1', to_date('2021-04-11 20:27:43', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (56, 1, '接收成功', '10', 'system_sms_receive_status', 0, 'success', '', NULL, '1', to_date('2021-04-11 20:29:25', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (57, 2, '接收失败', '20', 'system_sms_receive_status', 0, 'danger', '', NULL, '1', to_date('2021-04-11 20:29:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (58, 0, '调试(钉钉)', 'DEBUG_DING_TALK', 'system_sms_channel_code', 0, 'info', '', NULL, '1', to_date('2021-04-13 00:20:37', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (59, 100, '账号登录', '100', 'system_login_type', 0, 'primary', '', '账号登录', '1', to_date('2021-10-06 00:52:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (60, 101, '社交登录', '101', 'system_login_type', 0, 'info', '', '社交登录', '1', to_date('2021-10-06 00:52:17', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (61, 200, '主动登出', '200', 'system_login_type', 0, 'primary', '', '主动登出', '1', to_date('2021-10-06 00:52:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (62, 202, '强制登出', '202', 'system_login_type', 0, 'danger', '', '强制退出', '1', to_date('2021-10-06 00:53:41', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (103, 1, '管理后台', '1', 'infra_codegen_scene', 0, '', '', '代码生成的场景枚举 - 管理后台', '1', to_date('2022-02-02 13:15:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (104, 2, '用户 APP', '2', 'infra_codegen_scene', 0, '', '', '代码生成的场景枚举 - 用户 APP', '1', to_date('2022-02-02 13:15:19', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (105, 1, '数据库', '1', 'infra_file_storage', 0, 'default', '', NULL, '1', to_date('2022-03-15 00:25:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (106, 10, '本地磁盘', '10', 'infra_file_storage', 0, 'default', '', NULL, '1', to_date('2022-03-15 00:25:41', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (107, 11, 'FTP 服务器', '11', 'infra_file_storage', 0, 'default', '', NULL, '1', to_date('2022-03-15 00:26:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (108, 12, 'SFTP 服务器', '12', 'infra_file_storage', 0, 'default', '', NULL, '1', to_date('2022-03-15 00:26:22', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (109, 20, 'S3 对象存储', '20', 'infra_file_storage', 0, 'default', '', NULL, '1', to_date('2022-03-15 00:26:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (110, 103, '短信登录', '103', 'system_login_type', 0, 'default', '', NULL, '1', to_date('2022-05-09 23:57:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (111, 1, 'password', 'password', 'system_oauth2_grant_type', 0, 'default', '', '密码模式', '1', to_date('2022-05-12 00:22:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (112, 2, 'authorization_code', 'authorization_code', 'system_oauth2_grant_type', 0, 'primary', '', '授权码模式', '1', to_date('2022-05-12 00:22:59', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (113, 3, 'implicit', 'implicit', 'system_oauth2_grant_type', 0, 'success', '', '简化模式', '1', to_date('2022-05-12 00:23:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (114, 4, 'client_credentials', 'client_credentials', 'system_oauth2_grant_type', 0, 'default', '', '客户端模式', '1', to_date('2022-05-12 00:23:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (115, 5, 'refresh_token', 'refresh_token', 'system_oauth2_grant_type', 0, 'info', '', '刷新模式', '1', to_date('2022-05-12 00:24:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (148, 10, '微信小程序', '10', 'terminal', 0, 'default', '', '终端 - 微信小程序', '1', to_date('2022-12-10 10:51:11', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (149, 20, 'H5 网页', '20', 'terminal', 0, 'default', '', '终端 - H5 网页', '1', to_date('2022-12-10 10:51:30', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (150, 11, '微信公众号', '11', 'terminal', 0, 'default', '', '终端 - 微信公众号', '1', to_date('2022-12-10 10:54:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (151, 31, '苹果 App', '31', 'terminal', 0, 'default', '', '终端 - 苹果 App', '1', to_date('2022-12-10 10:54:42', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (152, 32, '安卓 App', '32', 'terminal', 0, 'default', '', '终端 - 安卓 App', '1', to_date('2022-12-10 10:55:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (177, 0, '初始化', '0', 'system_mail_send_status', 0, 'primary', '', '邮件发送状态 - 初始化\n', '1', to_date('2023-01-26 09:53:49', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (178, 10, '发送成功', '10', 'system_mail_send_status', 0, 'success', '', '邮件发送状态 - 发送成功', '1', to_date('2023-01-26 09:54:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (179, 20, '发送失败', '20', 'system_mail_send_status', 0, 'danger', '', '邮件发送状态 - 发送失败', '1', to_date('2023-01-26 09:54:50', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (180, 30, '不发送', '30', 'system_mail_send_status', 0, 'info', '', '邮件发送状态 -  不发送', '1', to_date('2023-01-26 09:55:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (181, 1, '通知公告', '1', 'system_notify_template_type', 0, 'primary', '', '站内信模版的类型 - 通知公告', '1', to_date('2023-01-28 10:35:59', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (182, 2, '系统消息', '2', 'system_notify_template_type', 0, 'success', '', '站内信模版的类型 - 系统消息', '1', to_date('2023-01-28 10:36:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (184, 10, 'Vue2 Element UI 标准模版', '10', 'infra_codegen_front_type', 0, '', '', '', '1', to_date('2023-04-13 00:03:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (185, 20, 'Vue3 Element Plus 标准模版', '20', 'infra_codegen_front_type', 0, '', '', '', '1', to_date('2023-04-13 00:04:08', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (186, 30, 'Vben2.0 Ant Design Schema 模版', '30', 'infra_codegen_front_type', 1, '', '', '', '1', to_date('2023-04-13 00:04:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (274, 10, 'Gitee', '10', 'system_social_type', 0, '', '', '', '1', to_date('2023-11-04 13:04:42', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (275, 20, '钉钉', '20', 'system_social_type', 0, '', '', '', '1', to_date('2023-11-04 13:04:54', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (276, 30, '企业微信', '30', 'system_social_type', 0, '', '', '', '1', to_date('2023-11-04 13:05:09', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (277, 31, '微信公众平台', '31', 'system_social_type', 0, '', '', '', '1', to_date('2023-11-04 13:05:18', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (278, 32, '微信开放平台', '32', 'system_social_type', 0, '', '', '', '1', to_date('2023-11-04 13:05:30', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (279, 34, '微信小程序', '34', 'system_social_type', 0, '', '', '', '1', to_date('2023-11-04 13:05:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (282, 15, '子表', '15', 'infra_codegen_template_type', 0, 'default', '', '', '1', to_date('2023-11-13 23:06:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (283, 10, '主表（标准模式）', '10', 'infra_codegen_template_type', 0, 'default', '', '', '1', to_date('2023-11-14 12:32:49', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (284, 11, '主表（ERP 模式）', '11', 'infra_codegen_template_type', 0, 'default', '', '', '1', to_date('2023-11-14 12:33:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (285, 12, '主表（内嵌模式）', '12', 'infra_codegen_template_type', 0, '', '', '', '1', to_date('2023-11-14 12:33:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (407, 2, '腾讯云', 'TENCENT', 'system_sms_channel_code', 0, '', '', '', '1', to_date('2024-07-22 22:23:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (408, 3, '华为云', 'HUAWEI', 'system_sms_channel_code', 0, '', '', '', '1', to_date('2024-07-22 22:23:46', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (412, 4, '七牛云', 'QINIU', 'system_sms_channel_code', 0, '', '', '', '1', to_date('2024-08-31 08:45:03', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (596, 40, 'Vben5.0 Ant Design Schema 模版', '40', 'infra_codegen_front_type', 0, '', '', NULL, '1', to_date('2025-04-23 21:47:47', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (622, 41, 'Vben5.0 Ant Design 标准模版', '41', 'infra_codegen_front_type', 0, '', '', '', '1', to_date('2025-09-04 23:26:07', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (623, 50, 'Vben5.0 Element Plus Schema 模版', '50', 'infra_codegen_front_type', 0, '', '', '', '1', to_date('2025-09-04 23:26:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (624, 51, 'Vben5.0 Element Plus 标准模版', '51', 'infra_codegen_front_type', 0, '', '', '', '1', to_date('2025-09-04 23:26:49', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (626, 40, '支付宝小程序', '40', 'system_social_type', 0, '', '', '', '1', to_date('2023-11-04 13:05:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (627, 60, 'Admin Uniapp 移动端', '60', 'infra_codegen_front_type', 0, '', '', NULL, '1', to_date('2025-12-16 19:25:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (628, 42, 'Vben5.0 Antdv Next Schema 模版', '42', 'infra_codegen_front_type', 0, '', '', '', '1', to_date('2026-05-23 13:52:25', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (629, 43, 'Vben5.0 Antdv Next 标准模版', '43', 'infra_codegen_front_type', 0, '', '', '', '1', to_date('2026-05-23 13:52:25', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_dict_data_seq
    START WITH 3028;
-- ----------------------------
-- Table structure for system_dict_type
-- ----------------------------
CREATE TABLE system_dict_type (
    id number  NOT NULL,
    name varchar2(100 char) DEFAULT '' NULL,
    type varchar2(100 char) DEFAULT '' NULL,
    status smallint DEFAULT 0 NOT NULL,
    remark varchar2(500 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    deleted_time date DEFAULT NULL NULL
);

ALTER TABLE system_dict_type ADD CONSTRAINT pk_system_dict_type PRIMARY KEY (id);

COMMENT ON COLUMN system_dict_type.id IS '字典主键';
COMMENT ON COLUMN system_dict_type.name IS '字典名称';
COMMENT ON COLUMN system_dict_type.type IS '字典类型';
COMMENT ON COLUMN system_dict_type.status IS '状态（0正常 1停用）';
COMMENT ON COLUMN system_dict_type.remark IS '备注';
COMMENT ON COLUMN system_dict_type.creator IS '创建者';
COMMENT ON COLUMN system_dict_type.create_time IS '创建时间';
COMMENT ON COLUMN system_dict_type.updater IS '更新者';
COMMENT ON COLUMN system_dict_type.update_time IS '更新时间';
COMMENT ON COLUMN system_dict_type.deleted IS '是否删除';
COMMENT ON COLUMN system_dict_type.deleted_time IS '删除时间';
COMMENT ON TABLE system_dict_type IS '字典类型表';

-- ----------------------------
-- Records of system_dict_type
-- ----------------------------
-- @formatter:off
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (1, '用户性别', 'system_user_sex', 0, NULL, 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (2, '参数类型', 'infra_config_type', 0, NULL, 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (3, '通知类型', 'system_notice_type', 0, NULL, 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (4, '操作类型', 'infra_operate_type', 0, NULL, 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (5, '系统状态', 'common_status', 0, NULL, 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (6, 'Boolean 是否类型', 'infra_boolean_string', 0, 'boolean 转是否', '', to_date('2021-01-19 03:20:08', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (7, '登陆结果', 'system_login_result', 0, '登陆结果', '', to_date('2021-01-18 06:17:11', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (8, '代码生成模板类型', 'infra_codegen_template_type', 0, NULL, '', to_date('2021-02-05 07:08:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (9, '定时任务状态', 'infra_job_status', 0, NULL, '', to_date('2021-02-07 07:44:16', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (10, '定时任务日志状态', 'infra_job_log_status', 0, NULL, '', to_date('2021-02-08 10:03:51', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (11, '用户类型', 'user_type', 0, NULL, '', to_date('2021-02-26 00:15:51', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (12, 'API 异常数据的处理状态', 'infra_api_error_log_process_status', 0, NULL, '', to_date('2021-02-26 07:07:01', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (13, '短信渠道编码', 'system_sms_channel_code', 0, NULL, '1', to_date('2021-04-05 01:04:50', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (14, '短信模板的类型', 'system_sms_template_type', 0, NULL, '1', to_date('2021-04-05 21:50:43', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (15, '短信发送状态', 'system_sms_send_status', 0, NULL, '1', to_date('2021-04-11 20:18:03', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (16, '短信接收状态', 'system_sms_receive_status', 0, NULL, '1', to_date('2021-04-11 20:27:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (17, '登陆日志的类型', 'system_login_type', 0, '登陆日志的类型', '1', to_date('2021-10-06 00:50:46', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (27, '代码生成的场景枚举', 'infra_codegen_scene', 0, '代码生成的场景枚举', '1', to_date('2022-02-02 13:14:45', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (28, '角色类型', 'system_role_type', 0, '角色类型', '1', to_date('2022-02-16 13:01:46', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (29, '文件存储器', 'infra_file_storage', 0, '文件存储器', '1', to_date('2022-03-15 00:24:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (30, 'OAuth 2.0 授权类型', 'system_oauth2_grant_type', 0, 'OAuth 2.0 授权类型（模式）', '1', to_date('2022-05-12 00:20:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (42, '终端', 'terminal', 0, '终端', '1', to_date('2022-12-10 10:50:50', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', NULL);
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (48, '邮件发送状态', 'system_mail_send_status', 0, '邮件发送状态', '1', to_date('2023-01-26 09:53:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', to_date('1970-01-01 00:00:00', 'SYYYY-MM-DD HH24:MI:SS'));
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (49, '站内信模版的类型', 'system_notify_template_type', 0, '站内信模版的类型', '1', to_date('2023-01-28 10:35:10', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', to_date('1970-01-01 00:00:00', 'SYYYY-MM-DD HH24:MI:SS'));
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (50, '代码生成的前端类型', 'infra_codegen_front_type', 0, '', '1', to_date('2023-04-12 23:57:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', to_date('1970-01-01 00:00:00', 'SYYYY-MM-DD HH24:MI:SS'));
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (70, '社交类型', 'system_social_type', 0, '', '1', to_date('2023-11-04 13:03:54', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', to_date('1970-01-01 00:00:00', 'SYYYY-MM-DD HH24:MI:SS'));
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_dict_type_seq
    START WITH 353;
-- ----------------------------
-- Table structure for system_login_log
-- ----------------------------
CREATE TABLE system_login_log (
    id number  NOT NULL,
    log_type number  NOT NULL,
    trace_id varchar2(64 char) DEFAULT '' NULL,
    user_id number DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    username varchar2(50 char) DEFAULT '' NULL,
    result smallint  NOT NULL,
    user_ip varchar2(50 char)  NULL,
    user_agent varchar2(512 char)  NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_login_log ADD CONSTRAINT pk_system_login_log PRIMARY KEY (id);

CREATE INDEX idx_system_login_log_01 ON system_login_log (username);
CREATE INDEX idx_system_login_log_02 ON system_login_log (create_time);

COMMENT ON COLUMN system_login_log.id IS '访问ID';
COMMENT ON COLUMN system_login_log.log_type IS '日志类型';
COMMENT ON COLUMN system_login_log.trace_id IS '链路追踪编号';
COMMENT ON COLUMN system_login_log.user_id IS '用户编号';
COMMENT ON COLUMN system_login_log.user_type IS '用户类型';
COMMENT ON COLUMN system_login_log.username IS '用户账号';
COMMENT ON COLUMN system_login_log.result IS '登陆结果';
COMMENT ON COLUMN system_login_log.user_ip IS '用户 IP';
COMMENT ON COLUMN system_login_log.user_agent IS '浏览器 UA';
COMMENT ON COLUMN system_login_log.creator IS '创建者';
COMMENT ON COLUMN system_login_log.create_time IS '创建时间';
COMMENT ON COLUMN system_login_log.updater IS '更新者';
COMMENT ON COLUMN system_login_log.update_time IS '更新时间';
COMMENT ON COLUMN system_login_log.deleted IS '是否删除';
COMMENT ON COLUMN system_login_log.tenant_id IS '租户编号';
COMMENT ON TABLE system_login_log IS '系统访问记录';

CREATE SEQUENCE system_login_log_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_mail_account
-- ----------------------------
CREATE TABLE system_mail_account (
    id number  NOT NULL,
    mail varchar2(255 char)  NULL,
    username varchar2(255 char)  NULL,
    password varchar2(255 char)  NULL,
    host varchar2(255 char)  NULL,
    port number  NOT NULL,
    ssl_enable number(1,0) DEFAULT '0' NOT NULL,
    starttls_enable number(1,0) DEFAULT '0' NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_mail_account ADD CONSTRAINT pk_system_mail_account PRIMARY KEY (id);

COMMENT ON COLUMN system_mail_account.id IS '主键';
COMMENT ON COLUMN system_mail_account.mail IS '邮箱';
COMMENT ON COLUMN system_mail_account.username IS '用户名';
COMMENT ON COLUMN system_mail_account.password IS '密码';
COMMENT ON COLUMN system_mail_account.host IS 'SMTP 服务器域名';
COMMENT ON COLUMN system_mail_account.port IS 'SMTP 服务器端口';
COMMENT ON COLUMN system_mail_account.ssl_enable IS '是否开启 SSL';
COMMENT ON COLUMN system_mail_account.starttls_enable IS '是否开启 STARTTLS';
COMMENT ON COLUMN system_mail_account.creator IS '创建者';
COMMENT ON COLUMN system_mail_account.create_time IS '创建时间';
COMMENT ON COLUMN system_mail_account.updater IS '更新者';
COMMENT ON COLUMN system_mail_account.update_time IS '更新时间';
COMMENT ON COLUMN system_mail_account.deleted IS '是否删除';
COMMENT ON TABLE system_mail_account IS '邮箱账号表';

-- ----------------------------
-- Records of system_mail_account
-- ----------------------------
-- @formatter:off
INSERT INTO system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, creator, create_time, updater, update_time, deleted) VALUES (1, '7684413@qq.com', '7684413@qq.com', '1234576', '127.0.0.1', 8080, '0', '0', '1', to_date('2023-01-25 17:39:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-04 16:34:40', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, creator, create_time, updater, update_time, deleted) VALUES (2, 'ydym_test@163.com', 'ydym_test@163.com', 'WBZTEINMIFVRYSOE', 'smtp.163.com', 465, '1', '0', '1', to_date('2023-01-26 01:26:03', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-20 18:09:32', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, creator, create_time, updater, update_time, deleted) VALUES (3, '76854114@qq.com', '3335', '11234', 'yunai1.cn', 466, '0', '0', '1', to_date('2023-01-27 15:06:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-01-27 07:08:36', 'SYYYY-MM-DD HH24:MI:SS'), '1');
INSERT INTO system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, creator, create_time, updater, update_time, deleted) VALUES (4, '7685413x@qq.com', '2', '3', '4', 5, '1', '0', '1', to_date('2023-04-12 23:05:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-04-12 15:05:11', 'SYYYY-MM-DD HH24:MI:SS'), '1');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_mail_account_seq
    START WITH 5;
-- ----------------------------
-- Table structure for system_mail_log
-- ----------------------------
CREATE TABLE system_mail_log (
    id number  NOT NULL,
    user_id number DEFAULT NULL NULL,
    user_type smallint DEFAULT NULL NULL,
    to_mails varchar2(1024 char)  NULL,
    cc_mails varchar2(1024 char) DEFAULT NULL NULL,
    bcc_mails varchar2(1024 char) DEFAULT NULL NULL,
    account_id number  NOT NULL,
    from_mail varchar2(255 char)  NULL,
    template_id number  NOT NULL,
    template_code varchar2(63 char)  NULL,
    template_nickname varchar2(255 char) DEFAULT NULL NULL,
    template_title varchar2(255 char)  NULL,
    template_content clob  NULL,
    template_params varchar2(255 char)  NULL,
    send_status smallint DEFAULT 0 NOT NULL,
    send_time date DEFAULT NULL NULL,
    send_message_id varchar2(255 char) DEFAULT NULL NULL,
    send_exception varchar2(4000 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_mail_log ADD CONSTRAINT pk_system_mail_log PRIMARY KEY (id);

COMMENT ON COLUMN system_mail_log.id IS '编号';
COMMENT ON COLUMN system_mail_log.user_id IS '用户编号';
COMMENT ON COLUMN system_mail_log.user_type IS '用户类型';
COMMENT ON COLUMN system_mail_log.to_mails IS '接收邮箱地址';
COMMENT ON COLUMN system_mail_log.cc_mails IS '抄送邮箱地址';
COMMENT ON COLUMN system_mail_log.bcc_mails IS '密送邮箱地址';
COMMENT ON COLUMN system_mail_log.account_id IS '邮箱账号编号';
COMMENT ON COLUMN system_mail_log.from_mail IS '发送邮箱地址';
COMMENT ON COLUMN system_mail_log.template_id IS '模板编号';
COMMENT ON COLUMN system_mail_log.template_code IS '模板编码';
COMMENT ON COLUMN system_mail_log.template_nickname IS '模版发送人名称';
COMMENT ON COLUMN system_mail_log.template_title IS '邮件标题';
COMMENT ON COLUMN system_mail_log.template_content IS '邮件内容';
COMMENT ON COLUMN system_mail_log.template_params IS '邮件参数';
COMMENT ON COLUMN system_mail_log.send_status IS '发送状态';
COMMENT ON COLUMN system_mail_log.send_time IS '发送时间';
COMMENT ON COLUMN system_mail_log.send_message_id IS '发送返回的消息 ID';
COMMENT ON COLUMN system_mail_log.send_exception IS '发送异常';
COMMENT ON COLUMN system_mail_log.creator IS '创建者';
COMMENT ON COLUMN system_mail_log.create_time IS '创建时间';
COMMENT ON COLUMN system_mail_log.updater IS '更新者';
COMMENT ON COLUMN system_mail_log.update_time IS '更新时间';
COMMENT ON COLUMN system_mail_log.deleted IS '是否删除';
COMMENT ON TABLE system_mail_log IS '邮件日志表';

CREATE SEQUENCE system_mail_log_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_mail_template
-- ----------------------------
CREATE TABLE system_mail_template (
    id number  NOT NULL,
    name varchar2(63 char)  NULL,
    code varchar2(63 char)  NULL,
    account_id number  NOT NULL,
    nickname varchar2(255 char) DEFAULT NULL NULL,
    title varchar2(255 char)  NULL,
    content varchar2(4000 char)  NULL,
    params varchar2(255 char)  NULL,
    status smallint  NOT NULL,
    remark varchar2(255 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_mail_template ADD CONSTRAINT pk_system_mail_template PRIMARY KEY (id);

COMMENT ON COLUMN system_mail_template.id IS '编号';
COMMENT ON COLUMN system_mail_template.name IS '模板名称';
COMMENT ON COLUMN system_mail_template.code IS '模板编码';
COMMENT ON COLUMN system_mail_template.account_id IS '发送的邮箱账号编号';
COMMENT ON COLUMN system_mail_template.nickname IS '发送人名称';
COMMENT ON COLUMN system_mail_template.title IS '模板标题';
COMMENT ON COLUMN system_mail_template.content IS '模板内容';
COMMENT ON COLUMN system_mail_template.params IS '参数数组';
COMMENT ON COLUMN system_mail_template.status IS '开启状态';
COMMENT ON COLUMN system_mail_template.remark IS '备注';
COMMENT ON COLUMN system_mail_template.creator IS '创建者';
COMMENT ON COLUMN system_mail_template.create_time IS '创建时间';
COMMENT ON COLUMN system_mail_template.updater IS '更新者';
COMMENT ON COLUMN system_mail_template.update_time IS '更新时间';
COMMENT ON COLUMN system_mail_template.deleted IS '是否删除';
COMMENT ON TABLE system_mail_template IS '邮件模版表';

-- ----------------------------
-- Records of system_mail_template
-- ----------------------------
-- @formatter:off
INSERT INTO system_mail_template (id, name, code, account_id, nickname, title, content, params, status, remark, creator, create_time, updater, update_time, deleted) VALUES (13, '后台用户短信登录', 'admin-sms-login', 1, '奥特曼', '你猜我猜', '<p>您的验证码是{code}，名字是{name}</p>', '["code","name"]', 0, '3', '1', to_date('2021-10-11 08:10:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-12-02 19:51:14', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_mail_template (id, name, code, account_id, nickname, title, content, params, status, remark, creator, create_time, updater, update_time, deleted) VALUES (14, '测试模版', 'test_01', 2, '芋艿', '一个标题', '<p>你是 {key01} 吗？</p><p><br></p><p>是的话，赶紧 {key02} 一下！</p>', '["key01","key02"]', 0, NULL, '1', to_date('2023-01-26 01:27:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-07-26 21:48:45', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_mail_template (id, name, code, account_id, nickname, title, content, params, status, remark, creator, create_time, updater, update_time, deleted) VALUES (15, '3', '2', 2, '7', '4', '<p>45</p>', '[]', 1, '80', '1', to_date('2023-01-27 15:50:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-07-26 21:47:49', 'SYYYY-MM-DD HH24:MI:SS'), '1');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_mail_template_seq
    START WITH 16;
-- ----------------------------
-- Table structure for system_menu
-- ----------------------------
CREATE TABLE system_menu (
    id number  NOT NULL,
    name varchar2(50 char)  NULL,
    permission varchar2(100 char) DEFAULT '' NULL,
    type smallint  NOT NULL,
    sort number DEFAULT 0 NOT NULL,
    parent_id number DEFAULT 0 NOT NULL,
    path varchar2(200 char) DEFAULT '' NULL,
    icon varchar2(100 char) DEFAULT '#' NULL,
    component varchar2(255 char) DEFAULT NULL NULL,
    component_name varchar2(255 char) DEFAULT NULL NULL,
    status smallint DEFAULT 0 NOT NULL,
    visible number(1,0) DEFAULT '1' NOT NULL,
    keep_alive number(1,0) DEFAULT '1' NOT NULL,
    always_show number(1,0) DEFAULT '1' NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_menu ADD CONSTRAINT pk_system_menu PRIMARY KEY (id);

COMMENT ON COLUMN system_menu.id IS '菜单ID';
COMMENT ON COLUMN system_menu.name IS '菜单名称';
COMMENT ON COLUMN system_menu.permission IS '权限标识';
COMMENT ON COLUMN system_menu.type IS '菜单类型';
COMMENT ON COLUMN system_menu.sort IS '显示顺序';
COMMENT ON COLUMN system_menu.parent_id IS '父菜单ID';
COMMENT ON COLUMN system_menu.path IS '路由地址';
COMMENT ON COLUMN system_menu.icon IS '菜单图标';
COMMENT ON COLUMN system_menu.component IS '组件路径';
COMMENT ON COLUMN system_menu.component_name IS '组件名';
COMMENT ON COLUMN system_menu.status IS '菜单状态';
COMMENT ON COLUMN system_menu.visible IS '是否可见';
COMMENT ON COLUMN system_menu.keep_alive IS '是否缓存';
COMMENT ON COLUMN system_menu.always_show IS '是否总是显示';
COMMENT ON COLUMN system_menu.creator IS '创建者';
COMMENT ON COLUMN system_menu.create_time IS '创建时间';
COMMENT ON COLUMN system_menu.updater IS '更新者';
COMMENT ON COLUMN system_menu.update_time IS '更新时间';
COMMENT ON COLUMN system_menu.deleted IS '是否删除';
COMMENT ON TABLE system_menu IS '菜单权限表';

-- ----------------------------
-- Records of system_menu
-- ----------------------------
-- @formatter:off
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (1, '系统管理', '', 1, 10, 0, '/system', 'ep:tools', NULL, NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-02 18:42:01', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (2, '基础设施', '', 1, 20, 0, '/infra', 'ep:monitor', NULL, NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-02 18:42:01', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (4, '用户管理', 'system:user:list', 2, 1, 1, 'user', 'ep:avatar', 'system/user/index', 'SystemUser', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (5, '角色管理', '', 2, 2, 1, 'role', 'ep:user', 'system/role/index', 'SystemRole', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (6, '菜单管理', '', 2, 3, 1, 'menu', 'ep:menu', 'system/menu/index', 'SystemMenu', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (7, '部门管理', '', 2, 4, 1, 'dept', 'fa:address-card', 'system/dept/index', 'SystemDept', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (8, '岗位管理', '', 2, 5, 1, 'post', 'fa:address-book-o', 'system/post/index', 'SystemPost', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (9, '字典管理', '', 2, 6, 1, 'dict', 'ep:collection', 'system/dict/index', 'SystemDictType', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (10, '配置管理', '', 2, 8, 2, 'config', 'fa:connectdevelop', 'infra/config/index', 'InfraConfig', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (11, '通知公告', '', 2, 4, 772, 'notice', 'ep:takeaway-box', 'system/notice/index', 'SystemNotice', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (12, '审计日志', '', 1, 9, 1, 'log', 'ep:document-copy', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (13, '令牌管理', '', 2, 2, 201, 'token', 'fa:key', 'system/oauth2/token/index', 'SystemTokenClient', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (14, '定时任务', '', 2, 7, 2, 'job', 'fa-solid:tasks', 'infra/job/index', 'InfraJob', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (15, 'MySQL 监控', '', 2, 1, 773, 'druid', 'fa-solid:box', 'infra/druid/index', 'InfraDruid', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (16, 'Java 监控', '', 2, 3, 773, 'admin-server', 'ep:coffee-cup', 'infra/server/index', 'InfraAdminServer', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (17, 'Redis 监控', '', 2, 2, 773, 'redis', 'fa:reddit-square', 'infra/redis/index', 'InfraRedis', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (18, '表单构建', 'infra:build:list', 2, 2, 2, 'build', 'fa:wpforms', 'infra/build/index', 'InfraBuild', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (19, '代码生成', 'infra:codegen:query', 2, 1, 2, 'codegen', 'ep:document-copy', 'infra/codegen/index', 'InfraCodegen', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (20, 'API 接口', 'infra:swagger:list', 2, 3, 2, 'swagger', 'fa:fighter-jet', 'infra/swagger/index', 'InfraSwagger', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (21, '操作日志', '', 2, 1, 12, 'operate-log', 'ep:position', 'system/operatelog/index', 'SystemOperateLog', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (22, '登录日志', '', 2, 2, 12, 'login-log', 'ep:promotion', 'system/loginlog/index', 'SystemLoginLog', 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (23, '用户查询', 'system:user:query', 3, 1, 4, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (24, '用户新增', 'system:user:create', 3, 2, 4, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (25, '用户修改', 'system:user:update', 3, 3, 4, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (26, '用户删除', 'system:user:delete', 3, 4, 4, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (27, '用户导出', 'system:user:export', 3, 5, 4, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (28, '用户导入', 'system:user:import', 3, 6, 4, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (29, '重置密码', 'system:user:update-password', 3, 7, 4, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (30, '角色查询', 'system:role:query', 3, 1, 5, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (31, '角色新增', 'system:role:create', 3, 2, 5, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (32, '角色修改', 'system:role:update', 3, 3, 5, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (33, '角色删除', 'system:role:delete', 3, 4, 5, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (34, '角色导出', 'system:role:export', 3, 5, 5, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (35, '菜单查询', 'system:menu:query', 3, 1, 6, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (36, '菜单新增', 'system:menu:create', 3, 2, 6, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (37, '菜单修改', 'system:menu:update', 3, 3, 6, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (38, '菜单删除', 'system:menu:delete', 3, 4, 6, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (39, '部门查询', 'system:dept:query', 3, 1, 7, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (40, '部门新增', 'system:dept:create', 3, 2, 7, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (41, '部门修改', 'system:dept:update', 3, 3, 7, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (42, '部门删除', 'system:dept:delete', 3, 4, 7, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (43, '岗位查询', 'system:post:query', 3, 1, 8, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (44, '岗位新增', 'system:post:create', 3, 2, 8, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (45, '岗位修改', 'system:post:update', 3, 3, 8, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (46, '岗位删除', 'system:post:delete', 3, 4, 8, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (47, '岗位导出', 'system:post:export', 3, 5, 8, '', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (48, '字典查询', 'system:dict:query', 3, 1, 9, '#', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (49, '字典新增', 'system:dict:create', 3, 2, 9, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (50, '字典修改', 'system:dict:update', 3, 3, 9, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (51, '字典删除', 'system:dict:delete', 3, 4, 9, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (52, '字典导出', 'system:dict:export', 3, 5, 9, '#', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (53, '配置查询', 'infra:config:query', 3, 1, 10, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (54, '配置新增', 'infra:config:create', 3, 2, 10, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (55, '配置修改', 'infra:config:update', 3, 3, 10, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (56, '配置删除', 'infra:config:delete', 3, 4, 10, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (57, '配置导出', 'infra:config:export', 3, 5, 10, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (58, '公告查询', 'system:notice:query', 3, 1, 11, '#', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (59, '公告新增', 'system:notice:create', 3, 2, 11, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (60, '公告修改', 'system:notice:update', 3, 3, 11, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (61, '公告删除', 'system:notice:delete', 3, 4, 11, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (62, '操作查询', 'system:operate-log:query', 3, 1, 21, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (63, '日志导出', 'system:operate-log:export', 3, 2, 21, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (64, '登录查询', 'system:login-log:query', 3, 1, 22, '#', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (65, '日志导出', 'system:login-log:export', 3, 3, 22, '#', '#', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (66, '令牌列表', 'system:oauth2-token:page', 3, 1, 13, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (67, '令牌删除', 'system:oauth2-token:delete', 3, 2, 13, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (68, '任务新增', 'infra:job:create', 3, 2, 14, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (69, '任务修改', 'infra:job:update', 3, 3, 14, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (70, '任务删除', 'infra:job:delete', 3, 4, 14, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (71, '状态修改', 'infra:job:update', 3, 5, 14, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (72, '任务导出', 'infra:job:export', 3, 7, 14, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (73, '生成修改', 'infra:codegen:update', 3, 2, 19, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (74, '生成删除', 'infra:codegen:delete', 3, 3, 19, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (75, '导入代码', 'infra:codegen:create', 3, 2, 19, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (76, '预览代码', 'infra:codegen:preview', 3, 4, 19, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (77, '生成代码', 'infra:codegen:download', 3, 5, 19, '', '', '', NULL, 0, '1', '1', '1', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (78, '设置角色菜单权限', 'system:permission:assign-role-menu', 3, 6, 5, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-01-06 17:53:44', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (79, '设置角色数据权限', 'system:permission:assign-role-data-scope', 3, 7, 5, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-01-06 17:56:31', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (80, '设置用户角色', 'system:permission:assign-user-role', 3, 8, 5, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-01-07 10:23:28', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (81, '获得 Redis 监控信息', 'infra:redis:get-monitor-info', 3, 1, 17, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-01-26 01:02:31', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (82, '获得 Redis Key 列表', 'infra:redis:get-key-list', 3, 2, 17, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-01-26 01:02:52', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (84, '任务触发', 'infra:job:trigger', 3, 8, 14, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-02-07 13:03:10', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (85, '链路追踪', '', 2, 4, 773, 'skywalking', 'fa:eye', 'infra/skywalking/index', 'InfraSkyWalking', 0, '1', '1', '1', '', to_date('2021-02-08 20:41:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (86, '访问日志', '', 2, 1, 88, 'api-access-log', 'ep:place', 'infra/apiAccessLog/index', 'InfraApiAccessLog', 0, '1', '1', '1', '', to_date('2021-02-26 01:32:59', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (87, '日志导出', 'infra:api-access-log:export', 3, 2, 86, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-02-26 01:32:59', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (88, 'API 日志', '', 2, 4, 2, 'log', 'fa:tasks', NULL, NULL, 0, '1', '1', '1', '', to_date('2021-02-26 02:18:24', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (89, '错误日志', 'infra:api-error-log:query', 2, 2, 88, 'api-error-log', 'ep:warning-filled', 'infra/apiErrorLog/index', 'InfraApiErrorLog', 0, '1', '1', '1', '', to_date('2021-02-26 07:53:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (90, '日志处理', 'infra:api-error-log:update-status', 3, 2, 89, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-02-26 07:53:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (91, '日志导出', 'infra:api-error-log:export', 3, 3, 89, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-02-26 07:53:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (92, '任务查询', 'infra:job:query', 3, 1, 14, '', '', '', NULL, 0, '1', '1', '1', '1', to_date('2021-03-10 01:26:19', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (93, '日志查询', 'infra:api-access-log:query', 3, 1, 86, '', '', '', NULL, 0, '1', '1', '1', '1', to_date('2021-03-10 01:28:04', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (94, '日志查询', 'infra:api-error-log:query', 3, 1, 89, '', '', '', NULL, 0, '1', '1', '1', '1', to_date('2021-03-10 01:29:09', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (95, '文件列表', '', 2, 5, 193, 'file', 'ep:upload-filled', 'infra/file/index', 'InfraFile', 0, '1', '1', '1', '', to_date('2021-03-12 20:16:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (96, '文件查询', 'infra:file:query', 3, 1, 95, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-03-12 20:16:20', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (97, '文件删除', 'infra:file:delete', 3, 4, 95, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-03-12 20:16:20', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (98, '短信管理', '', 1, 1, 772, 'sms', 'ep:message', NULL, NULL, 0, '1', '1', '1', '1', to_date('2021-04-05 01:10:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (99, '短信渠道', '', 2, 0, 98, 'sms-channel', 'fa:stack-exchange', 'system/sms/channel/index', 'SystemSmsChannel', 0, '1', '1', '1', '', to_date('2021-04-01 11:07:15', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (100, '短信渠道查询', 'system:sms-channel:query', 3, 1, 99, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 11:07:15', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (101, '短信渠道创建', 'system:sms-channel:create', 3, 2, 99, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 11:07:15', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (102, '短信渠道更新', 'system:sms-channel:update', 3, 3, 99, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 11:07:15', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (103, '短信渠道删除', 'system:sms-channel:delete', 3, 4, 99, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 11:07:15', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (104, '短信模板', '', 2, 1, 98, 'sms-template', 'ep:connection', 'system/sms/template/index', 'SystemSmsTemplate', 0, '1', '1', '1', '', to_date('2021-04-01 17:35:17', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (105, '短信模板查询', 'system:sms-template:query', 3, 1, 104, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 17:35:17', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (106, '短信模板创建', 'system:sms-template:create', 3, 2, 104, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 17:35:17', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (107, '短信模板更新', 'system:sms-template:update', 3, 3, 104, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 17:35:17', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (108, '短信模板删除', 'system:sms-template:delete', 3, 4, 104, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 17:35:17', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (109, '短信模板导出', 'system:sms-template:export', 3, 5, 104, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-01 17:35:17', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (110, '发送测试短信', 'system:sms-template:send-sms', 3, 6, 104, '', '', '', NULL, 0, '1', '1', '1', '1', to_date('2021-04-11 00:26:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (111, '短信日志', '', 2, 2, 98, 'sms-log', 'fa:edit', 'system/sms/log/index', 'SystemSmsLog', 0, '1', '1', '1', '', to_date('2021-04-11 08:37:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (112, '短信日志查询', 'system:sms-log:query', 3, 1, 111, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-11 08:37:05', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (113, '短信日志导出', 'system:sms-log:export', 3, 5, 111, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-04-11 08:37:05', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (129, '租户列表', '', 2, 0, 181, 'list', 'ep:house', 'system/tenant/index', 'SystemTenant', 0, '1', '1', '1', '', to_date('2021-12-14 12:31:43', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (130, '租户查询', 'system:tenant:query', 3, 1, 129, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-12-14 12:31:44', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (131, '租户创建', 'system:tenant:create', 3, 2, 129, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-12-14 12:31:44', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (132, '租户更新', 'system:tenant:update', 3, 3, 129, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-12-14 12:31:44', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (133, '租户删除', 'system:tenant:delete', 3, 4, 129, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-12-14 12:31:44', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (134, '租户导出', 'system:tenant:export', 3, 5, 129, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2021-12-14 12:31:44', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (181, '租户管理', '', 2, 0, 1, 'tenant', 'fa-solid:house-user', NULL, NULL, 0, '1', '1', '1', '1', to_date('2022-02-20 01:41:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (182, '租户套餐', '', 2, 0, 181, 'package', 'fa:bars', 'system/tenantPackage/index', 'SystemTenantPackage', 0, '1', '1', '1', '', to_date('2022-02-19 17:44:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (183, '租户套餐查询', 'system:tenant-package:query', 3, 1, 182, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-02-19 17:44:06', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (184, '租户套餐创建', 'system:tenant-package:create', 3, 2, 182, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-02-19 17:44:06', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (185, '租户套餐更新', 'system:tenant-package:update', 3, 3, 182, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-02-19 17:44:06', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (186, '租户套餐删除', 'system:tenant-package:delete', 3, 4, 182, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-02-19 17:44:06', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (187, '文件配置', '', 2, 0, 193, 'file-config', 'fa-solid:file-signature', 'infra/fileConfig/index', 'InfraFileConfig', 0, '1', '1', '1', '', to_date('2022-03-15 14:35:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (188, '文件配置查询', 'infra:file-config:query', 3, 1, 187, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-03-15 14:35:28', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (189, '文件配置创建', 'infra:file-config:create', 3, 2, 187, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-03-15 14:35:28', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (190, '文件配置更新', 'infra:file-config:update', 3, 3, 187, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-03-15 14:35:28', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (191, '文件配置删除', 'infra:file-config:delete', 3, 4, 187, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-03-15 14:35:28', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (192, '文件配置导出', 'infra:file-config:export', 3, 5, 187, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-03-15 14:35:28', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (193, '文件管理', '', 2, 6, 2, 'file', 'ep:files', NULL, '', 0, '1', '1', '1', '1', to_date('2022-03-16 23:47:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (195, '数据源配置', '', 2, 1, 2, 'data-source-config', 'ep:data-analysis', 'infra/dataSourceConfig/index', 'InfraDataSourceConfig', 0, '1', '1', '1', '', to_date('2022-04-27 14:37:32', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (196, '数据源配置查询', 'infra:data-source-config:query', 3, 1, 195, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-04-27 14:37:32', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (197, '数据源配置创建', 'infra:data-source-config:create', 3, 2, 195, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-04-27 14:37:32', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (198, '数据源配置更新', 'infra:data-source-config:update', 3, 3, 195, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-04-27 14:37:32', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (199, '数据源配置删除', 'infra:data-source-config:delete', 3, 4, 195, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-04-27 14:37:32', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (200, '数据源配置导出', 'infra:data-source-config:export', 3, 5, 195, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-04-27 14:37:32', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (201, 'OAuth 2.0', '', 2, 10, 1, 'oauth2', 'fa:dashcube', NULL, NULL, 0, '1', '1', '1', '1', to_date('2022-05-09 23:38:17', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (202, '应用管理', '', 2, 0, 201, 'oauth2/application', 'fa:hdd-o', 'system/oauth2/client/index', 'SystemOAuth2Client', 0, '1', '1', '1', '', to_date('2022-05-10 16:26:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (203, '客户端查询', 'system:oauth2-client:query', 3, 1, 202, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-05-10 16:26:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (204, '客户端创建', 'system:oauth2-client:create', 3, 2, 202, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-05-10 16:26:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (205, '客户端更新', 'system:oauth2-client:update', 3, 3, 202, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-05-10 16:26:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (206, '客户端删除', 'system:oauth2-client:delete', 3, 4, 202, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2022-05-10 16:26:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (271, '地区管理', '', 2, 14, 1, 'area', 'fa:map-marker', 'system/area/index', 'SystemArea', 0, '1', '1', '1', '1', to_date('2022-12-23 17:35:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (318, '邮箱管理', '', 2, 2, 772, 'mail', 'fa-solid:mail-bulk', NULL, NULL, 0, '1', '1', '1', '1', to_date('2023-01-25 17:27:44', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (319, '邮箱账号', '', 2, 0, 318, 'mail-account', 'fa:universal-access', 'system/mail/account/index', 'SystemMailAccount', 0, '1', '1', '1', '', to_date('2023-01-25 09:33:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (320, '账号查询', 'system:mail-account:query', 3, 1, 319, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-25 09:33:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (321, '账号创建', 'system:mail-account:create', 3, 2, 319, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-25 09:33:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (322, '账号更新', 'system:mail-account:update', 3, 3, 319, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-25 09:33:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (323, '账号删除', 'system:mail-account:delete', 3, 4, 319, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-25 09:33:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (324, '邮件模版', '', 2, 0, 318, 'mail-template', 'fa:tag', 'system/mail/template/index', 'SystemMailTemplate', 0, '1', '1', '1', '', to_date('2023-01-25 12:05:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (325, '模版查询', 'system:mail-template:query', 3, 1, 324, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-25 12:05:31', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (326, '模版创建', 'system:mail-template:create', 3, 2, 324, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-25 12:05:31', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (327, '模版更新', 'system:mail-template:update', 3, 3, 324, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-25 12:05:31', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (328, '模版删除', 'system:mail-template:delete', 3, 4, 324, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-25 12:05:31', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (329, '邮件记录', '', 2, 0, 318, 'mail-log', 'fa:edit', 'system/mail/log/index', 'SystemMailLog', 0, '1', '1', '1', '', to_date('2023-01-26 02:16:50', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (330, '日志查询', 'system:mail-log:query', 3, 1, 329, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-26 02:16:50', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (331, '发送测试邮件', 'system:mail-template:send-mail', 3, 5, 324, '', '', '', NULL, 0, '1', '1', '1', '1', to_date('2023-01-26 23:29:15', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (332, '站内信管理', '', 1, 3, 772, 'notify', 'ep:message-box', NULL, NULL, 0, '1', '1', '1', '1', to_date('2023-01-28 10:25:18', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (333, '模板管理', '', 2, 0, 332, 'notify-template', 'fa:archive', 'system/notify/template/index', 'SystemNotifyTemplate', 0, '1', '1', '1', '', to_date('2023-01-28 02:26:42', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (334, '站内信模板查询', 'system:notify-template:query', 3, 1, 333, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-28 02:26:42', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (335, '站内信模板创建', 'system:notify-template:create', 3, 2, 333, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-28 02:26:42', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (336, '站内信模板更新', 'system:notify-template:update', 3, 3, 333, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-28 02:26:42', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (337, '站内信模板删除', 'system:notify-template:delete', 3, 4, 333, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-28 02:26:42', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (338, '发送测试站内信', 'system:notify-template:send-notify', 3, 5, 333, '', '', '', NULL, 0, '1', '1', '1', '1', to_date('2023-01-28 10:54:43', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (339, '消息记录', '', 2, 0, 332, 'notify-message', 'fa:edit', 'system/notify/message/index', 'SystemNotifyMessage', 0, '1', '1', '1', '', to_date('2023-01-28 04:28:22', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (340, '站内信消息查询', 'system:notify-message:query', 3, 1, 339, '', '', '', NULL, 0, '1', '1', '1', '', to_date('2023-01-28 04:28:22', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (529, '三方登录', '', 1, 10, 1, 'social', 'fa:rocket', '', '', 0, '1', '1', '1', '1', to_date('2023-11-04 12:12:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (530, '三方应用', '', 2, 1, 529, 'client', 'ep:set-up', 'system/social/client/index.vue', 'SocialClient', 0, '1', '1', '1', '1', to_date('2023-11-04 12:17:19', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (531, '三方应用查询', 'system:social-client:query', 3, 1, 530, '', '', '', '', 0, '1', '1', '1', '1', to_date('2023-11-04 12:43:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (532, '三方应用创建', 'system:social-client:create', 3, 2, 530, '', '', '', '', 0, '1', '1', '1', '1', to_date('2023-11-04 12:43:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (533, '三方应用更新', 'system:social-client:update', 3, 3, 530, '', '', '', '', 0, '1', '1', '1', '1', to_date('2023-11-04 12:44:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (534, '三方应用删除', 'system:social-client:delete', 3, 4, 530, '', '', '', '', 0, '1', '1', '1', '1', to_date('2023-11-04 12:44:43', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (535, '三方用户', 'system:social-user:query', 2, 2, 529, 'user', 'ep:avatar', 'system/social/user/index.vue', 'SocialUser', 0, '1', '1', '1', '1', to_date('2023-11-04 14:01:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (565, 'WebSocket', '', 2, 5, 2, 'websocket', 'ep:connection', 'infra/webSocket/index', 'InfraWebSocket', 0, '1', '1', '1', '1', to_date('2023-11-23 19:41:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (772, '消息中心', '', 1, 7, 1, 'messages', 'ep:chat-dot-round', '', '', 0, '1', '1', '1', '1', to_date('2024-04-22 23:54:30', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (773, '监控中心', '', 1, 10, 2, 'monitors', 'ep:monitor', '', '', 0, '1', '1', '1', '1', to_date('2024-04-23 00:04:44', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (920, '租户切换', 'system:tenant:visit', 3, 999, 129, '', '', '', '', 0, '1', '1', '1', '1', to_date('2025-05-05 15:25:32', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_menu_seq
    START WITH 12940;
-- ----------------------------
-- Table structure for system_notice
-- ----------------------------
CREATE TABLE system_notice (
    id number  NOT NULL,
    title varchar2(50 char)  NULL,
    content clob  NULL,
    type smallint  NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_notice ADD CONSTRAINT pk_system_notice PRIMARY KEY (id);

COMMENT ON COLUMN system_notice.id IS '公告ID';
COMMENT ON COLUMN system_notice.title IS '公告标题';
COMMENT ON COLUMN system_notice.content IS '公告内容';
COMMENT ON COLUMN system_notice.type IS '公告类型（1通知 2公告）';
COMMENT ON COLUMN system_notice.status IS '公告状态（0正常 1关闭）';
COMMENT ON COLUMN system_notice.creator IS '创建者';
COMMENT ON COLUMN system_notice.create_time IS '创建时间';
COMMENT ON COLUMN system_notice.updater IS '更新者';
COMMENT ON COLUMN system_notice.update_time IS '更新时间';
COMMENT ON COLUMN system_notice.deleted IS '是否删除';
COMMENT ON COLUMN system_notice.tenant_id IS '租户编号';
COMMENT ON TABLE system_notice IS '通知公告表';

-- ----------------------------
-- Records of system_notice
-- ----------------------------
-- @formatter:off
INSERT INTO system_notice (id, title, content, type, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, '芋道的公众', '<p>新版本内容133222</p>', 1, 0, 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '"1"', to_date('2025-08-31 09:38:22', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notice (id, title, content, type, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, '维护通知：2018-07-01 系统凌晨维护', '<p><img src="http://test.yudao.iocoder.cn/b7cb3cf49b4b3258bf7309a09dd2f4e5.jpg" alt="" data-href="">11112222<img src="http://test.yudao.iocoder.cn/fe44fc7bdb82ca421184b2eebbaee9e2148d4a1827479a4eb4521e11d2a062ba.png" alt="image" data-href="http://test.yudao.iocoder.cn/fe44fc7bdb82ca421184b2eebbaee9e2148d4a1827479a4eb4521e11d2a062ba.png">3333</p>\n<p><img src="http://test.yudao.iocoder.cn/20260503/备份.jpg" alt="" width="258" height="258"><img src="http://test.yudao.iocoder.cn/20260503/萌萌的皮卡丘.png"></p>', 2, 1, 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-05-03 23:07:48', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notice (id, title, content, type, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (4, '我是测试标题', '<p>哈哈哈哈123</p>', 1, 0, '110', to_date('2022-02-22 01:01:25', 'SYYYY-MM-DD HH24:MI:SS'), '110', to_date('2022-02-22 01:01:46', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_notice_seq
    START WITH 5;
-- ----------------------------
-- Table structure for system_notify_message
-- ----------------------------
CREATE TABLE system_notify_message (
    id number  NOT NULL,
    user_id number  NOT NULL,
    user_type smallint  NOT NULL,
    template_id number  NOT NULL,
    template_code varchar2(64 char)  NULL,
    template_nickname varchar2(63 char)  NULL,
    template_content varchar2(1024 char)  NULL,
    template_type number  NOT NULL,
    template_params varchar2(255 char)  NULL,
    read_status number(1,0)  NOT NULL,
    read_time date DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_notify_message ADD CONSTRAINT pk_system_notify_message PRIMARY KEY (id);

CREATE INDEX idx_system_notify_message_01 ON system_notify_message (user_id, user_type, read_status);

COMMENT ON COLUMN system_notify_message.id IS '用户ID';
COMMENT ON COLUMN system_notify_message.user_id IS '用户id';
COMMENT ON COLUMN system_notify_message.user_type IS '用户类型';
COMMENT ON COLUMN system_notify_message.template_id IS '模版编号';
COMMENT ON COLUMN system_notify_message.template_code IS '模板编码';
COMMENT ON COLUMN system_notify_message.template_nickname IS '模版发送人名称';
COMMENT ON COLUMN system_notify_message.template_content IS '模版内容';
COMMENT ON COLUMN system_notify_message.template_type IS '模版类型';
COMMENT ON COLUMN system_notify_message.template_params IS '模版参数';
COMMENT ON COLUMN system_notify_message.read_status IS '是否已读';
COMMENT ON COLUMN system_notify_message.read_time IS '阅读时间';
COMMENT ON COLUMN system_notify_message.creator IS '创建者';
COMMENT ON COLUMN system_notify_message.create_time IS '创建时间';
COMMENT ON COLUMN system_notify_message.updater IS '更新者';
COMMENT ON COLUMN system_notify_message.update_time IS '更新时间';
COMMENT ON COLUMN system_notify_message.deleted IS '是否删除';
COMMENT ON COLUMN system_notify_message.tenant_id IS '租户编号';
COMMENT ON TABLE system_notify_message IS '站内信消息表';

-- ----------------------------
-- Records of system_notify_message
-- ----------------------------
-- @formatter:off
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, 1, 2, 1, 'test', '123', '我是 1，我开始 2 了', 1, '{"name":"1","what":"2"}', '1', to_date('2025-12-15 21:24:36', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-01-28 11:44:08', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-15 21:24:36', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3, 1, 2, 1, 'test', '123', '我是 1，我开始 2 了', 1, '{"name":"1","what":"2"}', '1', to_date('2025-12-15 21:24:36', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-01-28 11:45:04', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-15 21:24:36', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (4, 103, 2, 2, 'register', '系统消息', '你好，欢迎 哈哈 加入大家庭！', 2, '{"name":"哈哈"}', '0', NULL, '1', to_date('2023-01-28 21:02:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-01-28 21:02:20', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, 1, 2, 1, 'test', '123', '我是 芋艿，我开始 写代码 了', 1, '{"name":"芋艿","what":"写代码"}', '1', to_date('2025-12-08 17:25:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-01-28 22:21:42', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-08 17:25:28', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6, 1, 2, 1, 'test', '123', '我是 芋艿，我开始 写代码 了', 1, '{"name":"芋艿","what":"写代码"}', '1', to_date('2025-12-08 17:25:30', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-01-28 22:22:07', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-08 17:25:30', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (7, 1, 2, 1, 'test', '123', '我是 2，我开始 3 了', 1, '{"name":"2","what":"3"}', '1', to_date('2025-12-08 17:25:22', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-01-28 23:45:21', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-08 17:25:22', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (8, 1, 2, 2, 'register', '系统消息', '你好，欢迎 123 加入大家庭！', 2, '{"name":"123"}', '1', to_date('2025-12-08 16:46:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-01-28 23:50:21', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-08 16:46:01', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (9, 247, 1, 4, 'brokerage_withdraw_audit_approve', 'system', '您在2023-09-28 08:35:46提现￥0.09元的申请已通过审核', 2, '{"reason":null,"createTime":"2023-09-28 08:35:46","price":"0.09"}', '0', NULL, '1', to_date('2023-09-28 16:36:22', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-09-28 16:36:22', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (10, 247, 1, 4, 'brokerage_withdraw_audit_approve', 'system', '您在2023-09-30 20:59:40提现￥1.00元的申请已通过审核', 2, '{"reason":null,"createTime":"2023-09-30 20:59:40","price":"1.00"}', '0', NULL, '1', to_date('2023-10-03 12:11:34', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-10-03 12:11:34', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (11, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340024314】有一项【员工填写】任务待处理，请及时处理。', 2, '{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340024314","assessmentId":82}', '0', NULL, '1', to_date('2026-07-29 23:47:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:47:05', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (12, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340024314】有一项【目标确认】任务待处理，请及时处理。', 2, '{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340024314","assessmentId":82}', '0', NULL, '1', to_date('2026-07-29 23:47:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:47:05', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (13, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340024314】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340024314","assessmentId":82}', '0', NULL, '1', to_date('2026-07-29 23:47:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:47:05', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (14, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340074418】有一项【员工填写】任务待处理，请及时处理。', 2, '{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340074418","assessmentId":83}', '0', NULL, '1', to_date('2026-07-29 23:47:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:47:55', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (15, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340074418】有一项【目标确认】任务待处理，请及时处理。', 2, '{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340074418","assessmentId":83}', '0', NULL, '1', to_date('2026-07-29 23:47:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:47:55', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (16, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340074418】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340074418","assessmentId":83}', '0', NULL, '1', to_date('2026-07-29 23:47:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:47:55', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (17, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340074418】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340074418","assessmentId":83}', '0', NULL, '1', to_date('2026-07-29 23:47:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:47:55', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (18, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【DEBUG-1785340117237】有一项【自评】任务待处理，请及时处理。', 2, '{"stageName":"自评","route":"/hrm/portal/performance","planName":"DEBUG-1785340117237","assessmentId":84}', '0', NULL, '1', to_date('2026-07-29 23:48:37', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:48:37', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (19, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【DEBUG-1785340117237】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"DEBUG-1785340117237","assessmentId":84}', '0', NULL, '1', to_date('2026-07-29 23:48:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:48:38', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (20, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340320525】有一项【员工填写】任务待处理，请及时处理。', 2, '{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340320525","assessmentId":85}', '0', NULL, '1', to_date('2026-07-29 23:52:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:52:01', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (21, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340320525】有一项【目标确认】任务待处理，请及时处理。', 2, '{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340320525","assessmentId":85}', '0', NULL, '1', to_date('2026-07-29 23:52:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:52:01', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (22, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340320525】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340320525","assessmentId":85}', '0', NULL, '1', to_date('2026-07-29 23:52:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:52:01', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (23, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340320525】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340320525","assessmentId":85}', '0', NULL, '1', to_date('2026-07-29 23:52:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:52:02', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (24, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【员工填写】任务待处理，请及时处理。', 2, '{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '1', to_date('2026-07-29 23:53:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:53:06', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (25, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【目标确认】任务待处理，请及时处理。', 2, '{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '1', to_date('2026-07-29 23:53:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:53:06', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (26, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '1', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (27, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '1', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (28, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '100', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (29, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【API自测-申诉-1785340385940】的【考核评分】处理结果：已被驳回，请重新评分。', 2, '{"result":"已被驳回，请重新评分","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86,"actionName":"考核评分"}', '0', NULL, '100', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (30, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '1', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (31, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '100', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (32, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【结果确认】任务待处理，请及时处理。', 2, '{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '1', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:53:07', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (33, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-申诉-1785340385940】有一项【申诉确认】任务待处理，请及时处理。', 2, '{"stageName":"申诉确认","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86}', '0', NULL, '1', to_date('2026-07-29 23:53:08', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:53:08', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (34, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【API自测-申诉-1785340385940】的【绩效申诉】处理结果：已驳回，考核流程已结束。', 2, '{"result":"已驳回，考核流程已结束","route":"/hrm/portal/performance","planName":"API自测-申诉-1785340385940","assessmentId":86,"actionName":"绩效申诉"}', '0', NULL, '100', to_date('2026-07-29 23:53:08', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-29 23:53:08', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (35, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-收尾-1785340445057-正常确认】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-正常确认","assessmentId":87}', '0', NULL, '1', to_date('2026-07-29 23:54:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:54:05', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (36, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-收尾-1785340445057-正常确认】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-正常确认","assessmentId":87}', '0', NULL, '1', to_date('2026-07-29 23:54:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:54:05', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (37, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-收尾-1785340445057-正常确认】有一项【结果确认】任务待处理，请及时处理。', 2, '{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-正常确认","assessmentId":87}', '0', NULL, '1', to_date('2026-07-29 23:54:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:54:06', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (38, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-收尾-1785340445057-员工归档删除】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-员工归档删除","assessmentId":88}', '0', NULL, '1', to_date('2026-07-29 23:54:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:54:06', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (39, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【API自测-收尾-1785340445057-员工归档删除】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"API自测-收尾-1785340445057-员工归档删除","assessmentId":88}', '0', NULL, '1', to_date('2026-07-29 23:54:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-29 23:54:06', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (40, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【员工填写】任务待处理，请及时处理。', 2, '{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '1', to_date('2026-07-30 00:27:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:26', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (41, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【目标确认】任务待处理，请及时处理。', 2, '{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '1', to_date('2026-07-30 00:27:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:26', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (42, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '1', to_date('2026-07-30 00:27:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:26', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (43, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '1', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (44, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '100', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (45, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】的【考核评分】处理结果：已被驳回，请重新评分。', 2, '{"result":"已被驳回，请重新评分","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92,"actionName":"考核评分"}', '0', NULL, '100', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (46, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '1', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (47, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '100', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (48, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【结果确认】任务待处理，请及时处理。', 2, '{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '1', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (49, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】有一项【申诉确认】任务待处理，请及时处理。', 2, '{"stageName":"申诉确认","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92}', '0', NULL, '1', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (50, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【VERIFIER-1785342445099-申诉全流程】的【绩效申诉】处理结果：已驳回，考核流程已结束。', 2, '{"result":"已驳回，考核流程已结束","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-申诉全流程","assessmentId":92,"actionName":"绩效申诉"}', '0', NULL, '100', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-30 00:27:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (51, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-正常确认】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-正常确认","assessmentId":94}', '0', NULL, '1', to_date('2026-07-30 00:27:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:28', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (52, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-正常确认】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-正常确认","assessmentId":94}', '0', NULL, '100', to_date('2026-07-30 00:27:28', 'SYYYY-MM-DD HH24:MI:SS'), '100', to_date('2026-07-30 00:27:28', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (53, 100, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【VERIFIER-1785342445099-正常确认】有一项【结果确认】任务待处理，请及时处理。', 2, '{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"VERIFIER-1785342445099-正常确认","assessmentId":94}', '0', NULL, '1', to_date('2026-07-30 00:27:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 00:27:28', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (54, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【浏览器KPI计划-1785391365814】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"浏览器KPI计划-1785391365814","assessmentId":96}', '0', NULL, '1', to_date('2026-07-30 14:16:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 14:16:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (55, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效结果待确认】有一项【申诉确认】任务待处理，请及时处理。', 2, '{"stageName":"申诉确认","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}', '0', NULL, '1', to_date('2026-07-30 14:20:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 14:20:05', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (56, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效结果待确认】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}', '0', NULL, '1', to_date('2026-07-30 14:21:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 14:21:01', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (57, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【2026年7月绩效结果待确认】的【绩效申诉】处理结果：已通过，相关评分将重新处理。', 2, '{"result":"已通过，相关评分将重新处理","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2,"actionName":"绩效申诉"}', '0', NULL, '1', to_date('2026-07-30 14:21:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 14:21:01', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (58, 1, 2, 1062140, 'hrm_salary_slip_sent', 'HRM', '您的 2026 年 8 月工资条已发放，实发工资为 -523.20 元，请前往“我的工资条”查看。', 2, '{"employeeName":"芋道源码","realSalary":"-523.20","month":8,"year":2026}', '0', NULL, '1', to_date('2026-07-30 15:20:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 15:20:06', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (59, 1, 2, 1062140, 'hrm_salary_slip_sent', 'HRM', '您的 2026 年 8 月工资条已发放，实发工资为 -523.20 元，请前往“我的工资条”查看。', 2, '{"employeeName":"芋道源码","realSalary":"-523.20","month":8,"year":2026}', '0', NULL, '1', to_date('2026-07-30 15:22:05', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 15:22:05', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (60, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【浏览器全量回归 KPI 20260730（已修改）】有一项【员工自评】任务待处理，请及时处理。', 2, '{"stageName":"员工自评","route":"/hrm/portal/performance","planName":"浏览器全量回归 KPI 20260730（已修改）","assessmentId":101}', '0', NULL, '1', to_date('2026-07-30 19:50:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 19:50:28', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (61, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效评分待处理】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"2026年7月绩效评分待处理","assessmentId":7}', '0', NULL, '1', to_date('2026-07-30 19:56:56', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 19:56:56', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (62, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效评分待处理】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"2026年7月绩效评分待处理","assessmentId":7}', '0', NULL, '1', to_date('2026-07-30 19:58:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 19:58:28', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (63, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【2026年7月绩效评分待处理】的【结果审核】处理结果：已驳回，请重新评分。', 2, '{"result":"已驳回，请重新评分","route":"/hrm/portal/performance","planName":"2026年7月绩效评分待处理","assessmentId":7,"actionName":"结果审核"}', '0', NULL, '1', to_date('2026-07-30 19:58:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 19:58:28', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (64, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效评分待处理】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"2026年7月绩效评分待处理","assessmentId":7}', '0', NULL, '1', to_date('2026-07-30 19:59:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 19:59:13', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (65, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效结果待确认】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}', '0', NULL, '1', to_date('2026-07-30 20:00:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:00:33', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (66, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效结果待确认】有一项【结果确认】任务待处理，请及时处理。', 2, '{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}', '0', NULL, '1', to_date('2026-07-30 20:01:03', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:01:03', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (67, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效结果待确认】有一项【申诉确认】任务待处理，请及时处理。', 2, '{"stageName":"申诉确认","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}', '0', NULL, '1', to_date('2026-07-30 20:03:17', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:03:17', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (68, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【2026年7月绩效申诉待处理】的【绩效申诉】处理结果：已驳回，考核流程已结束。', 2, '{"result":"已驳回，考核流程已结束","route":"/hrm/portal/performance","planName":"2026年7月绩效申诉待处理","assessmentId":4,"actionName":"绩效申诉"}', '0', NULL, '1', to_date('2026-07-30 20:04:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:04:31', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (69, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效结果待确认】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}', '0', NULL, '1', to_date('2026-07-30 20:04:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:04:52', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (70, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【2026年7月绩效结果待确认】的【绩效申诉】处理结果：已通过，相关评分将重新处理。', 2, '{"result":"已通过，相关评分将重新处理","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2,"actionName":"绩效申诉"}', '0', NULL, '1', to_date('2026-07-30 20:04:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:04:52', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (71, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效结果待确认】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}', '0', NULL, '1', to_date('2026-07-30 20:05:29', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:05:29', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (72, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年7月绩效结果待确认】有一项【结果确认】任务待处理，请及时处理。', 2, '{"stageName":"结果确认","route":"/hrm/portal/performance","planName":"2026年7月绩效结果待确认","assessmentId":2}', '0', NULL, '1', to_date('2026-07-30 20:05:54', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:05:54', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (73, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【浏览器目标确认回归 20260730】有一项【员工填写】任务待处理，请及时处理。', 2, '{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102}', '0', NULL, '1', to_date('2026-07-30 20:42:15', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:42:15', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (74, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【浏览器目标确认回归 20260730】有一项【目标确认】任务待处理，请及时处理。', 2, '{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102}', '0', NULL, '1', to_date('2026-07-30 20:43:24', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:43:24', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (75, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【浏览器目标确认回归 20260730】有一项【员工填写】任务待处理，请及时处理。', 2, '{"stageName":"员工填写","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102}', '0', NULL, '1', to_date('2026-07-30 20:45:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:45:55', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (76, 1, 2, 1062142, 'hrm_performance_process_result', 'HRM', '绩效计划【浏览器目标确认回归 20260730】的【目标确认】处理结果：已驳回，请重新填写指标。', 2, '{"result":"已驳回，请重新填写指标","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102,"actionName":"目标确认"}', '0', NULL, '1', to_date('2026-07-30 20:45:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:45:55', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (77, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【浏览器目标确认回归 20260730】有一项【目标确认】任务待处理，请及时处理。', 2, '{"stageName":"目标确认","route":"/hrm/portal/performance","planName":"浏览器目标确认回归 20260730","assessmentId":102}', '0', NULL, '1', to_date('2026-07-30 20:47:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-30 20:47:14', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (78, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年8月绩效指标待填写】有一项【指定员工评分】任务待处理，请及时处理。', 2, '{"stageName":"指定员工评分","route":"/hrm/portal/performance/assessment","planName":"2026年8月绩效指标待填写","assessmentId":108}', '0', NULL, '1', to_date('2026-08-04 22:08:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-04 22:08:13', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (79, 1, 2, 1062141, 'hrm_performance_task_pending', 'HRM', '绩效计划【2026年8月绩效指标待填写】有一项【结果审核】任务待处理，请及时处理。', 2, '{"stageName":"结果审核","route":"/hrm/portal/performance/assessment","planName":"2026年8月绩效指标待填写","assessmentId":108}', '0', NULL, '1', to_date('2026-08-04 22:09:34', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-04 22:09:34', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (80, 104, 2, 1062144, 'pms_knowledge_document_shared', 'PMS 知识中心', '知识文档“产品需求文档模板”已分享给您，查看地址：/pms/knowledge/detail/2?documentId=2', 2, '{"route":"/pms/knowledge/detail/2?documentId=2","documentTitle":"产品需求文档模板"}', '0', NULL, '1', to_date('2026-08-19 17:47:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-19 17:47:02', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (81, 1, 2, 1062145, 'oa_schedule_reminder', 'OA 办公系统', '日程“OA 迁移验收会议（已验证）”将于 2026-08-24 12:00 开始，查看地址：/oa/schedule', 2, '{"scheduleTitle":"OA 迁移验收会议（已验证）","startTime":"2026-08-24 12:00","route":"/oa/schedule"}', '0', NULL, '1', to_date('2026-08-24 01:48:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-24 01:48:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (82, 142, 2, 1062144, 'pms_knowledge_document_shared', 'PMS 知识中心', '知识文档“品牌视觉使用规范”已分享给您，查看地址：/pms/kb/detail/5?documentId=22', 2, '{"documentTitle":"品牌视觉使用规范","route":"/pms/kb/detail/5?documentId=22"}', '0', NULL, '1', to_date('2026-08-25 16:15:49', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-25 16:15:49', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (83, 141, 2, 1062144, 'pms_knowledge_document_shared', 'PMS 知识中心', '知识文档“品牌视觉使用规范”已分享给您，查看地址：/pms/kb/detail/5?documentId=22', 2, '{"documentTitle":"品牌视觉使用规范","route":"/pms/kb/detail/5?documentId=22"}', '0', NULL, '1', to_date('2026-08-25 16:31:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-25 16:31:38', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (84, 100, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (85, 103, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (86, 104, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (87, 112, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (88, 115, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (89, 117, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (90, 118, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (91, 139, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (92, 143, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (93, 144, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (94, 240, 2, 1062146, 'oa_announcement_published', 'OA 办公系统', '您收到公告【OA 迁移验收公告】，请及时查看。查看地址：/oa/announcement/list', 2, '{"announcementTitle":"OA 迁移验收公告","route":"/oa/announcement/list"}', '0', NULL, '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-09-05 01:08:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (95, 1, 2, 1062145, 'oa_schedule_reminder', 'OA 办公系统', '日程“OA验收-0916-定时提醒”将于 2026-09-17 00:12 开始，查看地址：/oa/schedule/calendar', 2, '{"scheduleTitle":"OA验收-0916-定时提醒","startTime":"2026-09-17 00:12","route":"/oa/schedule/calendar"}', '0', NULL, NULL, to_date('2026-09-16 23:13:00', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-09-16 23:13:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (96, 104, 2, 1062145, 'oa_schedule_reminder', 'OA 办公系统', '日程“OA验收-0916-定时提醒”将于 2026-09-17 00:12 开始，查看地址：/oa/schedule/calendar', 2, '{"scheduleTitle":"OA验收-0916-定时提醒","startTime":"2026-09-17 00:12","route":"/oa/schedule/calendar"}', '0', NULL, NULL, to_date('2026-09-16 23:13:00', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-09-16 23:13:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_notify_message_seq
    START WITH 97;
-- ----------------------------
-- Table structure for system_notify_template
-- ----------------------------
CREATE TABLE system_notify_template (
    id number  NOT NULL,
    name varchar2(63 char)  NULL,
    code varchar2(64 char)  NULL,
    nickname varchar2(255 char)  NULL,
    content varchar2(1024 char)  NULL,
    type smallint  NOT NULL,
    params varchar2(255 char) DEFAULT NULL NULL,
    status smallint  NOT NULL,
    remark varchar2(255 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_notify_template ADD CONSTRAINT pk_system_notify_template PRIMARY KEY (id);

COMMENT ON COLUMN system_notify_template.id IS '主键';
COMMENT ON COLUMN system_notify_template.name IS '模板名称';
COMMENT ON COLUMN system_notify_template.code IS '模版编码';
COMMENT ON COLUMN system_notify_template.nickname IS '发送人名称';
COMMENT ON COLUMN system_notify_template.content IS '模版内容';
COMMENT ON COLUMN system_notify_template.type IS '类型';
COMMENT ON COLUMN system_notify_template.params IS '参数数组';
COMMENT ON COLUMN system_notify_template.status IS '状态';
COMMENT ON COLUMN system_notify_template.remark IS '备注';
COMMENT ON COLUMN system_notify_template.creator IS '创建者';
COMMENT ON COLUMN system_notify_template.create_time IS '创建时间';
COMMENT ON COLUMN system_notify_template.updater IS '更新者';
COMMENT ON COLUMN system_notify_template.update_time IS '更新时间';
COMMENT ON COLUMN system_notify_template.deleted IS '是否删除';
COMMENT ON TABLE system_notify_template IS '站内信模板表';

CREATE SEQUENCE system_notify_template_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_oauth2_access_token
-- ----------------------------
CREATE TABLE system_oauth2_access_token (
    id number  NOT NULL,
    user_id number  NOT NULL,
    user_type smallint  NOT NULL,
    user_info varchar2(512 char)  NULL,
    access_token varchar2(255 char)  NULL,
    refresh_token varchar2(32 char)  NULL,
    client_id varchar2(255 char)  NULL,
    scopes varchar2(255 char) DEFAULT NULL NULL,
    expires_time date  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_oauth2_access_token ADD CONSTRAINT pk_system_oauth2_access_token PRIMARY KEY (id);

CREATE INDEX idx_system_oauth2_acces_02b420 ON system_oauth2_access_token (access_token);
CREATE INDEX idx_system_oauth2_acces_d66daa ON system_oauth2_access_token (refresh_token);

COMMENT ON COLUMN system_oauth2_access_token.id IS '编号';
COMMENT ON COLUMN system_oauth2_access_token.user_id IS '用户编号';
COMMENT ON COLUMN system_oauth2_access_token.user_type IS '用户类型';
COMMENT ON COLUMN system_oauth2_access_token.user_info IS '用户信息';
COMMENT ON COLUMN system_oauth2_access_token.access_token IS '访问令牌';
COMMENT ON COLUMN system_oauth2_access_token.refresh_token IS '刷新令牌';
COMMENT ON COLUMN system_oauth2_access_token.client_id IS '客户端编号';
COMMENT ON COLUMN system_oauth2_access_token.scopes IS '授权范围';
COMMENT ON COLUMN system_oauth2_access_token.expires_time IS '过期时间';
COMMENT ON COLUMN system_oauth2_access_token.creator IS '创建者';
COMMENT ON COLUMN system_oauth2_access_token.create_time IS '创建时间';
COMMENT ON COLUMN system_oauth2_access_token.updater IS '更新者';
COMMENT ON COLUMN system_oauth2_access_token.update_time IS '更新时间';
COMMENT ON COLUMN system_oauth2_access_token.deleted IS '是否删除';
COMMENT ON COLUMN system_oauth2_access_token.tenant_id IS '租户编号';
COMMENT ON TABLE system_oauth2_access_token IS 'OAuth2 访问令牌';

CREATE SEQUENCE system_oauth2_access_token_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_oauth2_approve
-- ----------------------------
CREATE TABLE system_oauth2_approve (
    id number  NOT NULL,
    user_id number  NOT NULL,
    user_type smallint  NOT NULL,
    client_id varchar2(255 char)  NULL,
    scope varchar2(255 char) DEFAULT '' NULL,
    approved number(1,0) DEFAULT '0' NOT NULL,
    expires_time date  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_oauth2_approve ADD CONSTRAINT pk_system_oauth2_approve PRIMARY KEY (id);

CREATE INDEX idx_system_oauth2_approve_01 ON system_oauth2_approve (user_id, user_type, client_id);

COMMENT ON COLUMN system_oauth2_approve.id IS '编号';
COMMENT ON COLUMN system_oauth2_approve.user_id IS '用户编号';
COMMENT ON COLUMN system_oauth2_approve.user_type IS '用户类型';
COMMENT ON COLUMN system_oauth2_approve.client_id IS '客户端编号';
COMMENT ON COLUMN system_oauth2_approve.scope IS '授权范围';
COMMENT ON COLUMN system_oauth2_approve.approved IS '是否接受';
COMMENT ON COLUMN system_oauth2_approve.expires_time IS '过期时间';
COMMENT ON COLUMN system_oauth2_approve.creator IS '创建者';
COMMENT ON COLUMN system_oauth2_approve.create_time IS '创建时间';
COMMENT ON COLUMN system_oauth2_approve.updater IS '更新者';
COMMENT ON COLUMN system_oauth2_approve.update_time IS '更新时间';
COMMENT ON COLUMN system_oauth2_approve.deleted IS '是否删除';
COMMENT ON COLUMN system_oauth2_approve.tenant_id IS '租户编号';
COMMENT ON TABLE system_oauth2_approve IS 'OAuth2 批准表';

CREATE SEQUENCE system_oauth2_approve_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_oauth2_client
-- ----------------------------
CREATE TABLE system_oauth2_client (
    id number  NOT NULL,
    client_id varchar2(255 char)  NULL,
    secret varchar2(255 char)  NULL,
    name varchar2(255 char)  NULL,
    logo varchar2(255 char)  NULL,
    description varchar2(255 char) DEFAULT NULL NULL,
    status smallint  NOT NULL,
    access_token_validity_seconds number  NOT NULL,
    refresh_token_validity_seconds number  NOT NULL,
    redirect_uris varchar2(255 char)  NULL,
    authorized_grant_types varchar2(255 char)  NULL,
    scopes varchar2(255 char) DEFAULT NULL NULL,
    auto_approve_scopes varchar2(255 char) DEFAULT NULL NULL,
    authorities varchar2(255 char) DEFAULT NULL NULL,
    resource_ids varchar2(255 char) DEFAULT NULL NULL,
    additional_information varchar2(4000 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_oauth2_client ADD CONSTRAINT pk_system_oauth2_client PRIMARY KEY (id);

CREATE INDEX idx_system_oauth2_client_01 ON system_oauth2_client (client_id);

COMMENT ON COLUMN system_oauth2_client.id IS '编号';
COMMENT ON COLUMN system_oauth2_client.client_id IS '客户端编号';
COMMENT ON COLUMN system_oauth2_client.secret IS '客户端密钥';
COMMENT ON COLUMN system_oauth2_client.name IS '应用名';
COMMENT ON COLUMN system_oauth2_client.logo IS '应用图标';
COMMENT ON COLUMN system_oauth2_client.description IS '应用描述';
COMMENT ON COLUMN system_oauth2_client.status IS '状态';
COMMENT ON COLUMN system_oauth2_client.access_token_validity_seconds IS '访问令牌的有效期';
COMMENT ON COLUMN system_oauth2_client.refresh_token_validity_seconds IS '刷新令牌的有效期';
COMMENT ON COLUMN system_oauth2_client.redirect_uris IS '可重定向的 URI 地址';
COMMENT ON COLUMN system_oauth2_client.authorized_grant_types IS '授权类型';
COMMENT ON COLUMN system_oauth2_client.scopes IS '授权范围';
COMMENT ON COLUMN system_oauth2_client.auto_approve_scopes IS '自动通过的授权范围';
COMMENT ON COLUMN system_oauth2_client.authorities IS '权限';
COMMENT ON COLUMN system_oauth2_client.resource_ids IS '资源';
COMMENT ON COLUMN system_oauth2_client.additional_information IS '附加信息';
COMMENT ON COLUMN system_oauth2_client.creator IS '创建者';
COMMENT ON COLUMN system_oauth2_client.create_time IS '创建时间';
COMMENT ON COLUMN system_oauth2_client.updater IS '更新者';
COMMENT ON COLUMN system_oauth2_client.update_time IS '更新时间';
COMMENT ON COLUMN system_oauth2_client.deleted IS '是否删除';
COMMENT ON TABLE system_oauth2_client IS 'OAuth2 客户端表';

-- ----------------------------
-- Records of system_oauth2_client
-- ----------------------------
-- @formatter:off
INSERT INTO system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) VALUES (1, 'default', 'admin123', '芋道源码', 'http://test.yudao.iocoder.cn/20250502/sort2_1746189740718.png', '我是描述', 0, 1800, 2592000, '["https://www.iocoder.cn","https://doc.iocoder.cn"]', '["password","authorization_code","implicit","refresh_token","client_credentials"]', '["user.read","user.write"]', '[]', '["user.read","user.write"]', '[]', '{}', '1', to_date('2022-05-11 21:47:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-07 20:07:09', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) VALUES (40, 'test', 'test2', 'biubiu', 'http://test.yudao.iocoder.cn/20251227/javayuanma_1766829882970.jpg', '啦啦啦啦', 0, 1800, 43200, '["https://www.iocoder.cn"]', '["password","authorization_code","implicit"]', '["user_info","projects"]', '["user_info"]', '[]', '[]', '{}', '1', to_date('2022-05-12 00:28:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-27 18:04:44', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) VALUES (41, 'yudao-sso-demo-by-code', 'test', '基于授权码模式，如何实现 SSO 单点登录？', 'http://test.yudao.iocoder.cn/it/20250502/sign_1746181948685.png', NULL, 0, 1800, 43200, '["http://127.0.0.1:18080/callback.html"]', '["authorization_code","refresh_token"]', '["user.read","user.write"]', '[]', '[]', '[]', NULL, '1', to_date('2022-09-29 13:28:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-05-02 18:32:30', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) VALUES (42, 'yudao-sso-demo-by-password', 'test', '基于密码模式，如何实现 SSO 单点登录？', 'http://test.yudao.iocoder.cn/oauth2/20260615/iShot_2026-05-31_23.18.10.png', NULL, 0, 1800, 43200, '["http://127.0.0.1:18080"]', '["password","refresh_token"]', '["user.read","user.write"]', '[]', '[]', '[]', NULL, '1', to_date('2022-10-04 17:40:16', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-06-15 18:58:30', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_oauth2_client_seq
    START WITH 43;
-- ----------------------------
-- Table structure for system_oauth2_code
-- ----------------------------
CREATE TABLE system_oauth2_code (
    id number  NOT NULL,
    user_id number  NOT NULL,
    user_type smallint  NOT NULL,
    code varchar2(32 char)  NULL,
    client_id varchar2(255 char)  NULL,
    scopes varchar2(255 char) DEFAULT '' NULL,
    expires_time date  NOT NULL,
    redirect_uri varchar2(255 char) DEFAULT NULL NULL,
    state varchar2(255 char) DEFAULT '' NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_oauth2_code ADD CONSTRAINT pk_system_oauth2_code PRIMARY KEY (id);

CREATE INDEX idx_system_oauth2_code_01 ON system_oauth2_code (code);

COMMENT ON COLUMN system_oauth2_code.id IS '编号';
COMMENT ON COLUMN system_oauth2_code.user_id IS '用户编号';
COMMENT ON COLUMN system_oauth2_code.user_type IS '用户类型';
COMMENT ON COLUMN system_oauth2_code.code IS '授权码';
COMMENT ON COLUMN system_oauth2_code.client_id IS '客户端编号';
COMMENT ON COLUMN system_oauth2_code.scopes IS '授权范围';
COMMENT ON COLUMN system_oauth2_code.expires_time IS '过期时间';
COMMENT ON COLUMN system_oauth2_code.redirect_uri IS '可重定向的 URI 地址';
COMMENT ON COLUMN system_oauth2_code.state IS '状态';
COMMENT ON COLUMN system_oauth2_code.creator IS '创建者';
COMMENT ON COLUMN system_oauth2_code.create_time IS '创建时间';
COMMENT ON COLUMN system_oauth2_code.updater IS '更新者';
COMMENT ON COLUMN system_oauth2_code.update_time IS '更新时间';
COMMENT ON COLUMN system_oauth2_code.deleted IS '是否删除';
COMMENT ON COLUMN system_oauth2_code.tenant_id IS '租户编号';
COMMENT ON TABLE system_oauth2_code IS 'OAuth2 授权码表';

CREATE SEQUENCE system_oauth2_code_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_oauth2_refresh_token
-- ----------------------------
CREATE TABLE system_oauth2_refresh_token (
    id number  NOT NULL,
    user_id number  NOT NULL,
    refresh_token varchar2(32 char)  NULL,
    user_type smallint  NOT NULL,
    client_id varchar2(255 char)  NULL,
    scopes varchar2(255 char) DEFAULT NULL NULL,
    expires_time date  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_oauth2_refresh_token ADD CONSTRAINT pk_system_oauth2_refresh_token PRIMARY KEY (id);

CREATE INDEX idx_system_oauth2_refre_8f9088 ON system_oauth2_refresh_token (refresh_token);

COMMENT ON COLUMN system_oauth2_refresh_token.id IS '编号';
COMMENT ON COLUMN system_oauth2_refresh_token.user_id IS '用户编号';
COMMENT ON COLUMN system_oauth2_refresh_token.refresh_token IS '刷新令牌';
COMMENT ON COLUMN system_oauth2_refresh_token.user_type IS '用户类型';
COMMENT ON COLUMN system_oauth2_refresh_token.client_id IS '客户端编号';
COMMENT ON COLUMN system_oauth2_refresh_token.scopes IS '授权范围';
COMMENT ON COLUMN system_oauth2_refresh_token.expires_time IS '过期时间';
COMMENT ON COLUMN system_oauth2_refresh_token.creator IS '创建者';
COMMENT ON COLUMN system_oauth2_refresh_token.create_time IS '创建时间';
COMMENT ON COLUMN system_oauth2_refresh_token.updater IS '更新者';
COMMENT ON COLUMN system_oauth2_refresh_token.update_time IS '更新时间';
COMMENT ON COLUMN system_oauth2_refresh_token.deleted IS '是否删除';
COMMENT ON COLUMN system_oauth2_refresh_token.tenant_id IS '租户编号';
COMMENT ON TABLE system_oauth2_refresh_token IS 'OAuth2 刷新令牌';

CREATE SEQUENCE system_oauth2_refresh_t_d1db7c
    START WITH 1;
-- ----------------------------
-- Table structure for system_operate_log
-- ----------------------------
CREATE TABLE system_operate_log (
    id number  NOT NULL,
    trace_id varchar2(64 char) DEFAULT '' NULL,
    user_id number  NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    type varchar2(50 char)  NULL,
    sub_type varchar2(50 char)  NULL,
    biz_id number  NOT NULL,
    action varchar2(2000 char) DEFAULT '' NULL,
    success number(1,0) DEFAULT '1' NOT NULL,
    extra varchar2(2000 char) DEFAULT '' NULL,
    request_method varchar2(16 char) DEFAULT '' NULL,
    request_url varchar2(255 char) DEFAULT '' NULL,
    user_ip varchar2(50 char) DEFAULT NULL NULL,
    user_agent varchar2(512 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_operate_log ADD CONSTRAINT pk_system_operate_log PRIMARY KEY (id);

CREATE INDEX idx_system_operate_log_01 ON system_operate_log (user_id);
CREATE INDEX idx_system_operate_log_02 ON system_operate_log (create_time);

COMMENT ON COLUMN system_operate_log.id IS '日志主键';
COMMENT ON COLUMN system_operate_log.trace_id IS '链路追踪编号';
COMMENT ON COLUMN system_operate_log.user_id IS '用户编号';
COMMENT ON COLUMN system_operate_log.user_type IS '用户类型';
COMMENT ON COLUMN system_operate_log.type IS '操作模块类型';
COMMENT ON COLUMN system_operate_log.sub_type IS '操作名';
COMMENT ON COLUMN system_operate_log.biz_id IS '操作数据模块编号';
COMMENT ON COLUMN system_operate_log.action IS '操作内容';
COMMENT ON COLUMN system_operate_log.success IS '操作结果';
COMMENT ON COLUMN system_operate_log.extra IS '拓展字段';
COMMENT ON COLUMN system_operate_log.request_method IS '请求方法名';
COMMENT ON COLUMN system_operate_log.request_url IS '请求地址';
COMMENT ON COLUMN system_operate_log.user_ip IS '用户 IP';
COMMENT ON COLUMN system_operate_log.user_agent IS '浏览器 UA';
COMMENT ON COLUMN system_operate_log.creator IS '创建者';
COMMENT ON COLUMN system_operate_log.create_time IS '创建时间';
COMMENT ON COLUMN system_operate_log.updater IS '更新者';
COMMENT ON COLUMN system_operate_log.update_time IS '更新时间';
COMMENT ON COLUMN system_operate_log.deleted IS '是否删除';
COMMENT ON COLUMN system_operate_log.tenant_id IS '租户编号';
COMMENT ON TABLE system_operate_log IS '操作日志记录 V2 版本';

CREATE SEQUENCE system_operate_log_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_post
-- ----------------------------
CREATE TABLE system_post (
    id number  NOT NULL,
    code varchar2(64 char)  NULL,
    name varchar2(50 char)  NULL,
    sort number  NOT NULL,
    status smallint  NOT NULL,
    remark varchar2(500 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_post ADD CONSTRAINT pk_system_post PRIMARY KEY (id);

COMMENT ON COLUMN system_post.id IS '岗位ID';
COMMENT ON COLUMN system_post.code IS '岗位编码';
COMMENT ON COLUMN system_post.name IS '岗位名称';
COMMENT ON COLUMN system_post.sort IS '显示顺序';
COMMENT ON COLUMN system_post.status IS '状态（0正常 1停用）';
COMMENT ON COLUMN system_post.remark IS '备注';
COMMENT ON COLUMN system_post.creator IS '创建者';
COMMENT ON COLUMN system_post.create_time IS '创建时间';
COMMENT ON COLUMN system_post.updater IS '更新者';
COMMENT ON COLUMN system_post.update_time IS '更新时间';
COMMENT ON COLUMN system_post.deleted IS '是否删除';
COMMENT ON COLUMN system_post.tenant_id IS '租户编号';
COMMENT ON TABLE system_post IS '岗位信息表';

-- ----------------------------
-- Records of system_post
-- ----------------------------
-- @formatter:off
INSERT INTO system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, 'se', '项目经理', 2, 0, '', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-15 22:38:43', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (4, 'user', '普通员工', 4, 0, '111222', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-03-24 21:32:40', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, 'HR', '人力资源', 5, 0, '`', '1', to_date('2024-03-24 20:45:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-03-29 19:08:10', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (7, 'test', '测试', 10, 0, NULL, '1', to_date('2025-09-02 08:45:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-09-02 08:45:57', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_post_seq
    START WITH 8;
-- ----------------------------
-- Table structure for system_role
-- ----------------------------
CREATE TABLE system_role (
    id number  NOT NULL,
    name varchar2(30 char)  NULL,
    code varchar2(100 char)  NULL,
    sort number  NOT NULL,
    data_scope smallint DEFAULT 1 NOT NULL,
    data_scope_dept_ids varchar2(500 char) DEFAULT '' NULL,
    status smallint  NOT NULL,
    type smallint  NOT NULL,
    remark varchar2(500 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_role ADD CONSTRAINT pk_system_role PRIMARY KEY (id);

COMMENT ON COLUMN system_role.id IS '角色ID';
COMMENT ON COLUMN system_role.name IS '角色名称';
COMMENT ON COLUMN system_role.code IS '角色权限字符串';
COMMENT ON COLUMN system_role.sort IS '显示顺序';
COMMENT ON COLUMN system_role.data_scope IS '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）';
COMMENT ON COLUMN system_role.data_scope_dept_ids IS '数据范围(指定部门数组)';
COMMENT ON COLUMN system_role.status IS '角色状态（0正常 1停用）';
COMMENT ON COLUMN system_role.type IS '角色类型';
COMMENT ON COLUMN system_role.remark IS '备注';
COMMENT ON COLUMN system_role.creator IS '创建者';
COMMENT ON COLUMN system_role.create_time IS '创建时间';
COMMENT ON COLUMN system_role.updater IS '更新者';
COMMENT ON COLUMN system_role.update_time IS '更新时间';
COMMENT ON COLUMN system_role.deleted IS '是否删除';
COMMENT ON COLUMN system_role.tenant_id IS '租户编号';
COMMENT ON TABLE system_role IS '角色信息表';

-- ----------------------------
-- Records of system_role
-- ----------------------------
-- @formatter:off
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, '超级管理员', 'super_admin', 1, 1, '', 0, 1, '超级管理员', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2022-02-22 05:08:21', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, '普通角色', 'common', 2, 2, '', 0, 1, '普通角色', 'admin', to_date('2021-01-05 17:03:48', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2022-02-22 05:08:20', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3, 'CRM 管理员', 'crm_admin', 2, 1, '', 0, 1, 'CRM 专属角色', '1', to_date('2024-02-24 10:51:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-02-24 02:51:32', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (109, '租户管理员', 'tenant_admin', 0, 1, '', 0, 1, '系统自动生成', '1', to_date('2022-02-22 00:56:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-02-22 00:56:14', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (111, '租户管理员', 'tenant_admin', 0, 1, '', 0, 1, '系统自动生成', '1', to_date('2022-03-07 21:37:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-03-07 21:37:58', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (155, '测试数据权限12', 'test-dp', 4, 2, '[112,100,102,103,104,105,107,108]', 0, 2, '1111', '1', to_date('2025-03-31 14:58:06', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-06-26 10:42:44', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (162, 'HRM团队负责人', 'hrm_team_leader', 50, 2, '', 0, 2, '本地团队工作台演示角色', 'admin', to_date('2026-08-01 03:52:53', 'SYYYY-MM-DD HH24:MI:SS'), 'admin', to_date('2026-08-01 03:52:53', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_role_seq
    START WITH 163;
-- ----------------------------
-- Table structure for system_role_menu
-- ----------------------------
CREATE TABLE system_role_menu (
    id number  NOT NULL,
    role_id number  NOT NULL,
    menu_id number  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_role_menu ADD CONSTRAINT pk_system_role_menu PRIMARY KEY (id);

CREATE INDEX idx_system_role_menu_01 ON system_role_menu (role_id);

COMMENT ON COLUMN system_role_menu.id IS '自增编号';
COMMENT ON COLUMN system_role_menu.role_id IS '角色ID';
COMMENT ON COLUMN system_role_menu.menu_id IS '菜单ID';
COMMENT ON COLUMN system_role_menu.creator IS '创建者';
COMMENT ON COLUMN system_role_menu.create_time IS '创建时间';
COMMENT ON COLUMN system_role_menu.updater IS '更新者';
COMMENT ON COLUMN system_role_menu.update_time IS '更新时间';
COMMENT ON COLUMN system_role_menu.deleted IS '是否删除';
COMMENT ON COLUMN system_role_menu.tenant_id IS '租户编号';
COMMENT ON TABLE system_role_menu IS '角色和菜单关联表';

-- ----------------------------
-- Records of system_role_menu
-- ----------------------------
-- @formatter:off
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (263, 109, 1, '1', to_date('2022-02-22 00:56:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (434, 2, 1, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (454, 2, 98, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (455, 2, 99, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (460, 2, 104, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (467, 2, 111, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (477, 2, 4, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (478, 2, 5, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (479, 2, 6, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (481, 2, 7, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (483, 2, 8, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (485, 2, 9, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (488, 2, 11, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (490, 2, 12, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (492, 2, 13, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (498, 2, 129, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (523, 2, 181, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (524, 2, 182, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (541, 2, 21, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (543, 2, 22, '1', to_date('2022-02-22 13:09:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (675, 2, 2, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (689, 2, 85, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (690, 2, 86, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (692, 2, 88, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (693, 2, 89, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (699, 2, 95, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (703, 2, 10, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (704, 2, 14, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (705, 2, 15, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (706, 2, 16, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (707, 2, 17, '1', to_date('2022-02-22 13:16:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1296, 110, 1, '110', to_date('2022-02-23 00:23:55', 'SYYYY-MM-DD HH24:MI:SS'), '110', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1729, 109, 4, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1730, 109, 5, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1731, 109, 78, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1732, 109, 79, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1733, 109, 23, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1734, 109, 80, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1735, 109, 24, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1736, 109, 25, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1737, 109, 26, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1738, 109, 27, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1739, 109, 28, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1740, 109, 29, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1741, 109, 30, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1742, 109, 31, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1743, 109, 32, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1744, 109, 33, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1745, 109, 34, '1', to_date('2022-09-21 22:08:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1763, 109, 4, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1764, 109, 5, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1765, 109, 78, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1766, 109, 79, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1767, 109, 23, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1768, 109, 80, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1769, 109, 24, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1770, 109, 25, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1771, 109, 26, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1772, 109, 27, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1773, 109, 28, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1774, 109, 29, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1775, 109, 30, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1776, 109, 31, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1777, 109, 32, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1778, 109, 33, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1779, 109, 34, '1', to_date('2022-09-21 22:08:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1797, 109, 4, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1798, 109, 5, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1799, 109, 78, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1800, 109, 79, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1801, 109, 23, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1802, 109, 80, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1803, 109, 24, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1804, 109, 25, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1805, 109, 26, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1806, 109, 27, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1807, 109, 28, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1808, 109, 29, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1809, 109, 30, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1810, 109, 31, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1811, 109, 32, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1812, 109, 33, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1813, 109, 34, '1', to_date('2022-09-21 22:08:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1831, 109, 7, '1', to_date('2022-09-21 22:43:23', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1832, 109, 39, '1', to_date('2022-09-21 22:43:23', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1833, 109, 40, '1', to_date('2022-09-21 22:43:23', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1834, 109, 41, '1', to_date('2022-09-21 22:43:23', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1835, 109, 42, '1', to_date('2022-09-21 22:43:23', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1841, 109, 58, '1', to_date('2022-09-21 22:48:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1842, 109, 59, '1', to_date('2022-09-21 22:48:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1843, 109, 60, '1', to_date('2022-09-21 22:48:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1844, 109, 61, '1', to_date('2022-09-21 22:48:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1845, 109, 11, '1', to_date('2022-09-21 22:48:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1991, 2, 46, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1992, 2, 47, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1993, 2, 48, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1994, 2, 49, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1995, 2, 50, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1996, 2, 51, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1997, 2, 52, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1998, 2, 53, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1999, 2, 54, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2000, 2, 55, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2001, 2, 56, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2002, 2, 57, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2003, 2, 58, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2004, 2, 59, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2005, 2, 60, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2006, 2, 61, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2007, 2, 62, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2008, 2, 63, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2009, 2, 64, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2010, 2, 65, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2011, 2, 66, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2012, 2, 67, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2013, 2, 68, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2014, 2, 69, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2015, 2, 70, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2016, 2, 71, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2017, 2, 72, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2018, 2, 73, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2019, 2, 74, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2020, 2, 75, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2021, 2, 271, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2022, 2, 76, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2023, 2, 77, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2024, 2, 78, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2025, 2, 79, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2026, 2, 80, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2027, 2, 81, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2028, 2, 82, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2034, 2, 84, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2036, 2, 87, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2037, 2, 90, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2038, 2, 91, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2039, 2, 92, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2040, 2, 93, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2041, 2, 94, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2042, 2, 96, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2043, 2, 97, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2044, 2, 100, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2045, 2, 101, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2046, 2, 102, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2047, 2, 103, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2048, 2, 105, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2049, 2, 106, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2050, 2, 107, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2051, 2, 108, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2052, 2, 109, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2053, 2, 110, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2054, 2, 112, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2055, 2, 113, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2072, 2, 18, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2073, 2, 130, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2074, 2, 19, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2075, 2, 131, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2076, 2, 20, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2077, 2, 132, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2078, 2, 133, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2079, 2, 134, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2099, 2, 183, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2100, 2, 184, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2101, 2, 185, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2102, 2, 186, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2103, 2, 187, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2104, 2, 188, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2105, 2, 189, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2106, 2, 190, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2107, 2, 191, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2108, 2, 192, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2109, 2, 193, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2117, 2, 195, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2118, 2, 196, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2119, 2, 197, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2120, 2, 198, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2121, 2, 199, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2122, 2, 200, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2123, 2, 201, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2124, 2, 202, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2125, 2, 203, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2126, 2, 204, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2127, 2, 205, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2128, 2, 206, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2129, 2, 23, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2130, 2, 24, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2131, 2, 25, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2132, 2, 26, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2133, 2, 27, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2134, 2, 28, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2135, 2, 29, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2136, 2, 30, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2137, 2, 31, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2138, 2, 32, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2139, 2, 33, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2140, 2, 34, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2141, 2, 35, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2143, 2, 37, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2145, 2, 39, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2146, 2, 40, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2147, 2, 41, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2148, 2, 42, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2149, 2, 43, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2150, 2, 44, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2151, 2, 45, '1', to_date('2023-01-25 08:42:52', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2929, 109, 181, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2930, 109, 182, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2931, 109, 183, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2932, 109, 184, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2933, 109, 185, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2934, 109, 186, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2935, 109, 129, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2936, 109, 130, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2937, 109, 131, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2938, 109, 132, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2939, 109, 133, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2940, 109, 134, '1', to_date('2023-12-02 23:19:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2993, 109, 2, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2994, 109, 53, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2995, 109, 54, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2996, 109, 55, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2997, 109, 56, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2998, 109, 57, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2999, 109, 68, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3000, 109, 69, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3001, 109, 70, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3002, 109, 71, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3003, 109, 72, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3004, 109, 73, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3005, 109, 74, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3006, 109, 75, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3007, 109, 76, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3008, 109, 77, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3009, 109, 81, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3010, 109, 82, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3012, 109, 84, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3014, 109, 85, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3015, 109, 86, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3016, 109, 87, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3017, 109, 88, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3018, 109, 89, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3019, 109, 90, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3020, 109, 91, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3021, 109, 92, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3022, 109, 93, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3023, 109, 94, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3024, 109, 95, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3025, 109, 96, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3026, 109, 97, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3027, 109, 10, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3028, 109, 14, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3029, 109, 15, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3030, 109, 16, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3031, 109, 17, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3032, 109, 18, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3033, 109, 19, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3034, 109, 20, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3055, 109, 187, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3056, 109, 188, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3057, 109, 189, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3058, 109, 190, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3059, 109, 191, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3060, 109, 192, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3061, 109, 193, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3062, 109, 565, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3063, 109, 195, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3064, 109, 196, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3065, 109, 197, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3066, 109, 198, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3067, 109, 199, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3068, 109, 200, '1', to_date('2023-12-02 23:41:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3221, 109, 6, '1', to_date('2023-12-30 11:42:36', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3222, 109, 35, '1', to_date('2023-12-30 11:42:36', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3223, 109, 36, '1', to_date('2023-12-30 11:42:36', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3224, 109, 37, '1', to_date('2023-12-30 11:42:36', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3225, 109, 38, '1', to_date('2023-12-30 11:42:36', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5779, 2, 772, '1', to_date('2024-07-07 20:39:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5780, 2, 773, '1', to_date('2024-07-07 20:39:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5789, 109, 772, '1', to_date('2024-07-13 22:37:24', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5790, 109, 773, '1', to_date('2024-07-13 22:37:24', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6381, 111, 1, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6382, 111, 2, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6384, 111, 53, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6385, 111, 54, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6386, 111, 55, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6387, 111, 56, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6388, 111, 57, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6389, 111, 58, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6390, 111, 59, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6391, 111, 60, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6392, 111, 61, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6393, 111, 68, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6394, 111, 69, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6395, 111, 70, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6396, 111, 71, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6397, 111, 72, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6398, 111, 73, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6399, 111, 74, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6400, 111, 75, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6401, 111, 76, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6402, 111, 77, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6403, 111, 78, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6404, 111, 79, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6405, 111, 80, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6406, 111, 81, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6407, 111, 82, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6409, 111, 84, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6410, 111, 85, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6411, 111, 86, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6412, 111, 87, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6413, 111, 88, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6414, 111, 89, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6415, 111, 90, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6416, 111, 91, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6417, 111, 92, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6418, 111, 93, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6419, 111, 94, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6420, 111, 95, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6421, 111, 96, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6422, 111, 97, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6427, 111, 4, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6428, 111, 5, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6429, 111, 6, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6431, 111, 7, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6435, 111, 10, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6437, 111, 11, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6440, 111, 14, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6442, 111, 15, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6444, 111, 16, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6446, 111, 17, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6449, 111, 18, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6450, 111, 129, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6451, 111, 130, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6452, 111, 19, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6453, 111, 131, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6454, 111, 20, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6455, 111, 132, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6456, 111, 133, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6457, 111, 134, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6504, 111, 772, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6505, 111, 773, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6527, 111, 181, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6528, 111, 182, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6529, 111, 183, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6530, 111, 184, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6531, 111, 185, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6532, 111, 186, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6533, 111, 187, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6534, 111, 188, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6536, 111, 189, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6537, 111, 190, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6538, 111, 191, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6539, 111, 192, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6540, 111, 193, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6544, 111, 195, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6545, 111, 196, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6546, 111, 197, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6548, 111, 198, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6550, 111, 199, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6552, 111, 200, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6606, 111, 565, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6607, 111, 23, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6608, 111, 24, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6609, 111, 25, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6610, 111, 26, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6611, 111, 27, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6612, 111, 28, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6613, 111, 29, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6614, 111, 30, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6615, 111, 31, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6616, 111, 32, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6617, 111, 33, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6618, 111, 34, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6619, 111, 35, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6621, 111, 36, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6623, 111, 37, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6625, 111, 38, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6627, 111, 39, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6629, 111, 40, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6631, 111, 41, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6633, 111, 42, '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_role_menu_seq
    START WITH 9100;
-- ----------------------------
-- Table structure for system_sms_channel
-- ----------------------------
CREATE TABLE system_sms_channel (
    id number  NOT NULL,
    signature varchar2(12 char)  NULL,
    code varchar2(63 char)  NULL,
    status smallint  NOT NULL,
    remark varchar2(255 char) DEFAULT NULL NULL,
    api_key varchar2(128 char)  NULL,
    api_secret varchar2(128 char) DEFAULT NULL NULL,
    callback_url varchar2(255 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_sms_channel ADD CONSTRAINT pk_system_sms_channel PRIMARY KEY (id);

COMMENT ON COLUMN system_sms_channel.id IS '编号';
COMMENT ON COLUMN system_sms_channel.signature IS '短信签名';
COMMENT ON COLUMN system_sms_channel.code IS '渠道编码';
COMMENT ON COLUMN system_sms_channel.status IS '开启状态';
COMMENT ON COLUMN system_sms_channel.remark IS '备注';
COMMENT ON COLUMN system_sms_channel.api_key IS '短信 API 的账号';
COMMENT ON COLUMN system_sms_channel.api_secret IS '短信 API 的秘钥';
COMMENT ON COLUMN system_sms_channel.callback_url IS '短信发送回调 URL';
COMMENT ON COLUMN system_sms_channel.creator IS '创建者';
COMMENT ON COLUMN system_sms_channel.create_time IS '创建时间';
COMMENT ON COLUMN system_sms_channel.updater IS '更新者';
COMMENT ON COLUMN system_sms_channel.update_time IS '更新时间';
COMMENT ON COLUMN system_sms_channel.deleted IS '是否删除';
COMMENT ON TABLE system_sms_channel IS '短信渠道';

-- ----------------------------
-- Records of system_sms_channel
-- ----------------------------
-- @formatter:off
INSERT INTO system_sms_channel (id, signature, code, status, remark, api_key, api_secret, callback_url, creator, create_time, updater, update_time, deleted) VALUES (2, 'Ballcat', 'ALIYUN', 0, '你要改哦，只有我可以用！！！！', 'LTAI5tCnKso2uG3kJ5gRav88', 'fGJ5SNXL7P1NHNRmJ7DJaMJGPyE55C', NULL, '', to_date('2021-03-31 11:53:10', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-08-04 08:53:26', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_channel (id, signature, code, status, remark, api_key, api_secret, callback_url, creator, create_time, updater, update_time, deleted) VALUES (4, '测试渠道', 'DEBUG_DING_TALK', 0, '123', '696b5d8ead48071237e4aa5861ff08dbadb2b4ded1c688a7b7c9afc615579859', 'SEC5c4e5ff888bc8a9923ae47f59e7ccd30af1f14d93c55b4e2c9cb094e35aeed67', NULL, '1', to_date('2021-04-13 00:23:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-03-27 20:29:49', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_channel (id, signature, code, status, remark, api_key, api_secret, callback_url, creator, create_time, updater, update_time, deleted) VALUES (7, 'mock腾讯云', 'TENCENT', 0, '123', '1 2', '2 3', '', '1', to_date('2024-09-30 08:53:45', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-20 11:30:18', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_sms_channel_seq
    START WITH 8;
-- ----------------------------
-- Table structure for system_sms_code
-- ----------------------------
CREATE TABLE system_sms_code (
    id number  NOT NULL,
    mobile varchar2(11 char)  NULL,
    code varchar2(6 char)  NULL,
    create_ip varchar2(15 char)  NULL,
    scene smallint  NOT NULL,
    today_index smallint  NOT NULL,
    used smallint  NOT NULL,
    used_time date DEFAULT NULL NULL,
    used_ip varchar2(255 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_sms_code ADD CONSTRAINT pk_system_sms_code PRIMARY KEY (id);

CREATE INDEX idx_system_sms_code_01 ON system_sms_code (mobile);

COMMENT ON COLUMN system_sms_code.id IS '编号';
COMMENT ON COLUMN system_sms_code.mobile IS '手机号';
COMMENT ON COLUMN system_sms_code.code IS '验证码';
COMMENT ON COLUMN system_sms_code.create_ip IS '创建 IP';
COMMENT ON COLUMN system_sms_code.scene IS '发送场景';
COMMENT ON COLUMN system_sms_code.today_index IS '今日发送的第几条';
COMMENT ON COLUMN system_sms_code.used IS '是否使用';
COMMENT ON COLUMN system_sms_code.used_time IS '使用时间';
COMMENT ON COLUMN system_sms_code.used_ip IS '使用 IP';
COMMENT ON COLUMN system_sms_code.creator IS '创建者';
COMMENT ON COLUMN system_sms_code.create_time IS '创建时间';
COMMENT ON COLUMN system_sms_code.updater IS '更新者';
COMMENT ON COLUMN system_sms_code.update_time IS '更新时间';
COMMENT ON COLUMN system_sms_code.deleted IS '是否删除';
COMMENT ON COLUMN system_sms_code.tenant_id IS '租户编号';
COMMENT ON TABLE system_sms_code IS '手机验证码';

CREATE SEQUENCE system_sms_code_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_sms_log
-- ----------------------------
CREATE TABLE system_sms_log (
    id number  NOT NULL,
    channel_id number  NOT NULL,
    channel_code varchar2(63 char)  NULL,
    template_id number  NOT NULL,
    template_code varchar2(63 char)  NULL,
    template_type smallint  NOT NULL,
    template_content varchar2(255 char)  NULL,
    template_params varchar2(255 char)  NULL,
    api_template_id varchar2(63 char)  NULL,
    mobile varchar2(11 char)  NULL,
    user_id number DEFAULT NULL NULL,
    user_type smallint DEFAULT NULL NULL,
    send_status smallint DEFAULT 0 NOT NULL,
    send_time date DEFAULT NULL NULL,
    api_send_code varchar2(63 char) DEFAULT NULL NULL,
    api_send_msg varchar2(255 char) DEFAULT NULL NULL,
    api_request_id varchar2(255 char) DEFAULT NULL NULL,
    api_serial_no varchar2(255 char) DEFAULT NULL NULL,
    receive_status smallint DEFAULT 0 NOT NULL,
    receive_time date DEFAULT NULL NULL,
    api_receive_code varchar2(63 char) DEFAULT NULL NULL,
    api_receive_msg varchar2(255 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_sms_log ADD CONSTRAINT pk_system_sms_log PRIMARY KEY (id);

COMMENT ON COLUMN system_sms_log.id IS '编号';
COMMENT ON COLUMN system_sms_log.channel_id IS '短信渠道编号';
COMMENT ON COLUMN system_sms_log.channel_code IS '短信渠道编码';
COMMENT ON COLUMN system_sms_log.template_id IS '模板编号';
COMMENT ON COLUMN system_sms_log.template_code IS '模板编码';
COMMENT ON COLUMN system_sms_log.template_type IS '短信类型';
COMMENT ON COLUMN system_sms_log.template_content IS '短信内容';
COMMENT ON COLUMN system_sms_log.template_params IS '短信参数';
COMMENT ON COLUMN system_sms_log.api_template_id IS '短信 API 的模板编号';
COMMENT ON COLUMN system_sms_log.mobile IS '手机号';
COMMENT ON COLUMN system_sms_log.user_id IS '用户编号';
COMMENT ON COLUMN system_sms_log.user_type IS '用户类型';
COMMENT ON COLUMN system_sms_log.send_status IS '发送状态';
COMMENT ON COLUMN system_sms_log.send_time IS '发送时间';
COMMENT ON COLUMN system_sms_log.api_send_code IS '短信 API 发送结果的编码';
COMMENT ON COLUMN system_sms_log.api_send_msg IS '短信 API 发送失败的提示';
COMMENT ON COLUMN system_sms_log.api_request_id IS '短信 API 发送返回的唯一请求 ID';
COMMENT ON COLUMN system_sms_log.api_serial_no IS '短信 API 发送返回的序号';
COMMENT ON COLUMN system_sms_log.receive_status IS '接收状态';
COMMENT ON COLUMN system_sms_log.receive_time IS '接收时间';
COMMENT ON COLUMN system_sms_log.api_receive_code IS 'API 接收结果的编码';
COMMENT ON COLUMN system_sms_log.api_receive_msg IS 'API 接收结果的说明';
COMMENT ON COLUMN system_sms_log.creator IS '创建者';
COMMENT ON COLUMN system_sms_log.create_time IS '创建时间';
COMMENT ON COLUMN system_sms_log.updater IS '更新者';
COMMENT ON COLUMN system_sms_log.update_time IS '更新时间';
COMMENT ON COLUMN system_sms_log.deleted IS '是否删除';
COMMENT ON TABLE system_sms_log IS '短信日志';

CREATE SEQUENCE system_sms_log_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_sms_template
-- ----------------------------
CREATE TABLE system_sms_template (
    id number  NOT NULL,
    type smallint  NOT NULL,
    status smallint  NOT NULL,
    code varchar2(63 char)  NULL,
    name varchar2(63 char)  NULL,
    content varchar2(255 char)  NULL,
    params varchar2(255 char)  NULL,
    remark varchar2(255 char) DEFAULT NULL NULL,
    api_template_id varchar2(63 char)  NULL,
    channel_id number  NOT NULL,
    channel_code varchar2(63 char)  NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_sms_template ADD CONSTRAINT pk_system_sms_template PRIMARY KEY (id);

COMMENT ON COLUMN system_sms_template.id IS '编号';
COMMENT ON COLUMN system_sms_template.type IS '模板类型';
COMMENT ON COLUMN system_sms_template.status IS '开启状态';
COMMENT ON COLUMN system_sms_template.code IS '模板编码';
COMMENT ON COLUMN system_sms_template.name IS '模板名称';
COMMENT ON COLUMN system_sms_template.content IS '模板内容';
COMMENT ON COLUMN system_sms_template.params IS '参数数组';
COMMENT ON COLUMN system_sms_template.remark IS '备注';
COMMENT ON COLUMN system_sms_template.api_template_id IS '短信 API 的模板编号';
COMMENT ON COLUMN system_sms_template.channel_id IS '短信渠道编号';
COMMENT ON COLUMN system_sms_template.channel_code IS '短信渠道编码';
COMMENT ON COLUMN system_sms_template.creator IS '创建者';
COMMENT ON COLUMN system_sms_template.create_time IS '创建时间';
COMMENT ON COLUMN system_sms_template.updater IS '更新者';
COMMENT ON COLUMN system_sms_template.update_time IS '更新时间';
COMMENT ON COLUMN system_sms_template.deleted IS '是否删除';
COMMENT ON TABLE system_sms_template IS '短信模板';

-- ----------------------------
-- Records of system_sms_template
-- ----------------------------
-- @formatter:off
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (2, 1, 0, 'test_01', '测试验证码短信', '正在进行登录操作{operation}，您的验证码是{code}', '["operation","code"]', '测试备注', '4383920', 4, 'DEBUG_DING_TALK', '', to_date('2021-03-31 10:49:38', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-08-18 11:57:18', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (3, 1, 0, 'test_02', '公告通知', '您的验证码{code}，该验证码5分钟内有效，请勿泄漏于他人！', '["code"]', NULL, 'SMS_207945135', 2, 'ALIYUN', '', to_date('2021-03-31 11:56:30', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2021-04-10 01:22:02', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (6, 3, 0, 'test-01', '测试模板', '哈哈哈 {name}', '["name"]', 'f哈哈哈', '4383920', 4, 'DEBUG_DING_TALK', '1', to_date('2021-04-10 01:07:21', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-08-18 11:57:07', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (7, 3, 0, 'test-04', '测试下', '老鸡{name}，牛逼{code}', '["name","code"]', '哈哈哈哈', 'suibian', 7, 'DEBUG_DING_TALK', '1', to_date('2021-04-13 00:29:53', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-09-30 00:56:24', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (8, 1, 0, 'user-sms-login', '前台用户短信登录', '您的验证码是{code}', '["code"]', NULL, '4372216', 4, 'DEBUG_DING_TALK', '1', to_date('2021-10-11 08:10:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-08-18 11:57:06', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (9, 2, 0, 'bpm_task_assigned', '【工作流】任务被分配', '您收到了一条新的待办任务：{processInstanceName}-{taskName}，申请人：{startUserNickname}，处理链接：{detailUrl}', '["processInstanceName","taskName","startUserNickname","detailUrl"]', NULL, 'suibian', 4, 'DEBUG_DING_TALK', '1', to_date('2022-01-21 22:31:19', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-01-22 00:03:36', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (10, 2, 0, 'bpm_process_instance_reject', '【工作流】流程被不通过', '您的流程被审批不通过：{processInstanceName}，原因：{reason}，查看链接：{detailUrl}', '["processInstanceName","reason","detailUrl"]', NULL, 'suibian', 4, 'DEBUG_DING_TALK', '1', to_date('2022-01-22 00:03:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-05-01 12:33:14', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (11, 2, 0, 'bpm_process_instance_approve', '【工作流】流程被通过', '您的流程被审批通过：{processInstanceName}，查看链接：{detailUrl}', '["processInstanceName","detailUrl"]', NULL, 'suibian', 4, 'DEBUG_DING_TALK', '1', to_date('2022-01-22 00:04:31', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-03-27 20:32:21', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (12, 2, 0, 'demo', '演示模板', '我就是测试一下下', '[]', NULL, 'biubiubiu', 4, 'DEBUG_DING_TALK', '1', to_date('2022-04-10 23:22:49', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-08-18 11:57:04', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (14, 1, 0, 'user-update-mobile', '会员用户 - 修改手机', '您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！', '["code"]', '', 'null', 4, 'DEBUG_DING_TALK', '1', to_date('2023-08-19 18:58:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-08-19 11:34:04', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (15, 1, 0, 'user-update-password', '会员用户 - 修改密码', '您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！', '["code"]', '', 'null', 4, 'DEBUG_DING_TALK', '1', to_date('2023-08-19 18:58:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-08-19 11:34:18', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (16, 1, 0, 'user-reset-password', '会员用户 - 重置密码', '您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！', '["code"]', '', 'null', 4, 'DEBUG_DING_TALK', '1', to_date('2023-08-19 18:58:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-12-02 22:35:27', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (17, 2, 0, 'bpm_task_timeout', '【工作流】任务审批超时', '您收到了一条超时的待办任务：{processInstanceName}-{taskName}，处理链接：{detailUrl}', '["processInstanceName","taskName","detailUrl"]', '', 'X', 4, 'DEBUG_DING_TALK', '1', to_date('2024-08-16 21:59:15', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-08-16 21:59:34', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (18, 1, 0, 'admin-reset-password', '后台用户 - 忘记密码', '您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！', '["code"]', '', 'null', 4, 'DEBUG_DING_TALK', '1', to_date('2025-03-16 14:19:34', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-03-16 14:19:45', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (19, 1, 0, 'admin-sms-login', '后台用户短信登录', '您的验证码是{code}', '["code"]', '', '4372216', 4, 'DEBUG_DING_TALK', '1', to_date('2025-04-08 09:36:03', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-08 09:36:17', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_sms_template_seq
    START WITH 20;
-- ----------------------------
-- Table structure for system_social_client
-- ----------------------------
CREATE TABLE system_social_client (
    id number  NOT NULL,
    name varchar2(255 char)  NULL,
    social_type smallint  NOT NULL,
    user_type smallint  NOT NULL,
    client_id varchar2(255 char)  NULL,
    client_secret varchar2(255 char)  NULL,
    agent_id varchar2(255 char) DEFAULT NULL NULL,
    public_key varchar2(2048 char) DEFAULT NULL NULL,
    status smallint  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_social_client ADD CONSTRAINT pk_system_social_client PRIMARY KEY (id);

COMMENT ON COLUMN system_social_client.id IS '编号';
COMMENT ON COLUMN system_social_client.name IS '应用名';
COMMENT ON COLUMN system_social_client.social_type IS '社交平台的类型';
COMMENT ON COLUMN system_social_client.user_type IS '用户类型';
COMMENT ON COLUMN system_social_client.client_id IS '客户端编号';
COMMENT ON COLUMN system_social_client.client_secret IS '客户端密钥';
COMMENT ON COLUMN system_social_client.agent_id IS '代理编号';
COMMENT ON COLUMN system_social_client.public_key IS 'publicKey 公钥';
COMMENT ON COLUMN system_social_client.status IS '状态';
COMMENT ON COLUMN system_social_client.creator IS '创建者';
COMMENT ON COLUMN system_social_client.create_time IS '创建时间';
COMMENT ON COLUMN system_social_client.updater IS '更新者';
COMMENT ON COLUMN system_social_client.update_time IS '更新时间';
COMMENT ON COLUMN system_social_client.deleted IS '是否删除';
COMMENT ON COLUMN system_social_client.tenant_id IS '租户编号';
COMMENT ON TABLE system_social_client IS '社交客户端表';

-- ----------------------------
-- Records of system_social_client
-- ----------------------------
-- @formatter:off
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, '钉钉', 20, 2, 'dingvrnreaje3yqvzhxg', 'i8E6iZyDvZj51JIb0tYsYfVQYOks9Cq1lgryEjFRqC79P3iJcrxEwT6Qk2QvLrLI', NULL, NULL, 0, '', to_date('2023-10-18 11:21:18', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-12-20 21:28:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', 1);
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, '钉钉（王土豆）', 20, 2, 'dingtsu9hpepjkbmthhw', 'FP_bnSq_HAHKCSncmJjw5hxhnzs6vaVDSZZn3egj6rdqTQ_hu5tQVJyLMpgCakdP', NULL, NULL, 0, '', to_date('2023-10-18 11:21:18', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2023-12-20 21:28:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', 121);
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3, '微信公众号', 31, 1, 'wx5b23ba7a5589ecbb', '2a7b3b20c537e52e74afd395eb85f61f', NULL, NULL, 0, '', to_date('2023-10-18 16:07:46', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-12-20 21:28:23', 'SYYYY-MM-DD HH24:MI:SS'), '1', 1);
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (43, '微信小程序', 34, 1, 'wx63c280fe3248a3e7', '6f270509224a7ae1296bbf1c8cb97aed', NULL, NULL, 0, '', to_date('2023-10-19 13:37:41', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2023-12-20 21:28:25', 'SYYYY-MM-DD HH24:MI:SS'), '1', 1);
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (44, '1', 10, 1, '2', '3', NULL, NULL, 0, '1', to_date('2025-04-06 20:36:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-06 20:43:12', 'SYYYY-MM-DD HH24:MI:SS'), '1', 1);
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (45, '1', 10, 1, '2', '3', NULL, NULL, 1, '1', to_date('2025-09-06 20:26:15', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-09-06 20:27:55', 'SYYYY-MM-DD HH24:MI:SS'), '1', 1);
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (46, '1', 10, 1, '2', '3', NULL, NULL, 0, '1', to_date('2025-11-29 16:04:23', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-11-29 16:04:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', 1);
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (47, '123', 10, 1, '1', '2', '3', NULL, 0, '1', to_date('2025-12-21 10:27:02', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-21 10:27:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', 1);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_social_client_seq
    START WITH 48;
-- ----------------------------
-- Table structure for system_social_user
-- ----------------------------
CREATE TABLE system_social_user (
    id number  NOT NULL,
    type smallint  NOT NULL,
    openid varchar2(32 char)  NULL,
    token varchar2(256 char) DEFAULT NULL NULL,
    raw_token_info varchar2(1024 char)  NULL,
    nickname varchar2(32 char)  NULL,
    avatar varchar2(255 char) DEFAULT NULL NULL,
    raw_user_info varchar2(1024 char)  NULL,
    code varchar2(256 char)  NULL,
    state varchar2(256 char) DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_social_user ADD CONSTRAINT pk_system_social_user PRIMARY KEY (id);

CREATE INDEX idx_system_social_user_01 ON system_social_user (type, openid);
CREATE INDEX idx_system_social_user_02 ON system_social_user (type, code, state);

COMMENT ON COLUMN system_social_user.id IS '主键(自增策略)';
COMMENT ON COLUMN system_social_user.type IS '社交平台的类型';
COMMENT ON COLUMN system_social_user.openid IS '社交 openid';
COMMENT ON COLUMN system_social_user.token IS '社交 token';
COMMENT ON COLUMN system_social_user.raw_token_info IS '原始 Token 数据，一般是 JSON 格式';
COMMENT ON COLUMN system_social_user.nickname IS '用户昵称';
COMMENT ON COLUMN system_social_user.avatar IS '用户头像';
COMMENT ON COLUMN system_social_user.raw_user_info IS '原始用户数据，一般是 JSON 格式';
COMMENT ON COLUMN system_social_user.code IS '最后一次的认证 code';
COMMENT ON COLUMN system_social_user.state IS '最后一次的认证 state';
COMMENT ON COLUMN system_social_user.creator IS '创建者';
COMMENT ON COLUMN system_social_user.create_time IS '创建时间';
COMMENT ON COLUMN system_social_user.updater IS '更新者';
COMMENT ON COLUMN system_social_user.update_time IS '更新时间';
COMMENT ON COLUMN system_social_user.deleted IS '是否删除';
COMMENT ON COLUMN system_social_user.tenant_id IS '租户编号';
COMMENT ON TABLE system_social_user IS '社交用户表';

CREATE SEQUENCE system_social_user_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_social_user_bind
-- ----------------------------
CREATE TABLE system_social_user_bind (
    id number  NOT NULL,
    user_id number  NOT NULL,
    user_type smallint  NOT NULL,
    social_type smallint  NOT NULL,
    social_user_id number  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_social_user_bind ADD CONSTRAINT pk_system_social_user_bind PRIMARY KEY (id);

CREATE INDEX idx_system_social_user_bind_01 ON system_social_user_bind (user_type, social_user_id);

COMMENT ON COLUMN system_social_user_bind.id IS '主键(自增策略)';
COMMENT ON COLUMN system_social_user_bind.user_id IS '用户编号';
COMMENT ON COLUMN system_social_user_bind.user_type IS '用户类型';
COMMENT ON COLUMN system_social_user_bind.social_type IS '社交平台的类型';
COMMENT ON COLUMN system_social_user_bind.social_user_id IS '社交用户的编号';
COMMENT ON COLUMN system_social_user_bind.creator IS '创建者';
COMMENT ON COLUMN system_social_user_bind.create_time IS '创建时间';
COMMENT ON COLUMN system_social_user_bind.updater IS '更新者';
COMMENT ON COLUMN system_social_user_bind.update_time IS '更新时间';
COMMENT ON COLUMN system_social_user_bind.deleted IS '是否删除';
COMMENT ON COLUMN system_social_user_bind.tenant_id IS '租户编号';
COMMENT ON TABLE system_social_user_bind IS '社交绑定表';

CREATE SEQUENCE system_social_user_bind_seq
    START WITH 1;
-- ----------------------------
-- Table structure for system_tenant
-- ----------------------------
CREATE TABLE system_tenant (
    id number  NOT NULL,
    name varchar2(30 char)  NULL,
    contact_user_id number DEFAULT NULL NULL,
    contact_name varchar2(30 char)  NULL,
    contact_mobile varchar2(500 char) DEFAULT NULL NULL,
    status smallint DEFAULT 0 NOT NULL,
    websites varchar2(1024 char) DEFAULT '' NULL,
    package_id number  NOT NULL,
    expire_time date  NOT NULL,
    account_count number  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_tenant ADD CONSTRAINT pk_system_tenant PRIMARY KEY (id);

COMMENT ON COLUMN system_tenant.id IS '租户编号';
COMMENT ON COLUMN system_tenant.name IS '租户名';
COMMENT ON COLUMN system_tenant.contact_user_id IS '联系人的用户编号';
COMMENT ON COLUMN system_tenant.contact_name IS '联系人';
COMMENT ON COLUMN system_tenant.contact_mobile IS '联系手机';
COMMENT ON COLUMN system_tenant.status IS '租户状态';
COMMENT ON COLUMN system_tenant.websites IS '绑定域名数组';
COMMENT ON COLUMN system_tenant.package_id IS '租户套餐编号';
COMMENT ON COLUMN system_tenant.expire_time IS '过期时间';
COMMENT ON COLUMN system_tenant.account_count IS '账号数量';
COMMENT ON COLUMN system_tenant.creator IS '创建者';
COMMENT ON COLUMN system_tenant.create_time IS '创建时间';
COMMENT ON COLUMN system_tenant.updater IS '更新者';
COMMENT ON COLUMN system_tenant.update_time IS '更新时间';
COMMENT ON COLUMN system_tenant.deleted IS '是否删除';
COMMENT ON TABLE system_tenant IS '租户表';

-- ----------------------------
-- Records of system_tenant
-- ----------------------------
-- @formatter:off
INSERT INTO system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) VALUES (1, '芋道源码', NULL, '芋艿', '17321315478', 0, 'www.iocoder.cn,127.0.0.1:3000,wxc4598c446f8a9cb3', 0, to_date('2099-02-19 17:14:16', 'SYYYY-MM-DD HH24:MI:SS'), 9999, '1', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-08-19 05:18:41', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) VALUES (121, '小租户', 110, '小王2', '15601691300', 0, 'zsxq.iocoder.cn,123321', 111, to_date('2026-07-10 00:00:00', 'SYYYY-MM-DD HH24:MI:SS'), 30, '1', to_date('2022-02-22 00:56:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-07-11 15:17:23', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) VALUES (122, '测试租户', 113, '芋道', '15601691300', 0, 'test.iocoder.cn,222,333', 111, to_date('2023-04-29 00:00:00', 'SYYYY-MM-DD HH24:MI:SS'), 50, '1', to_date('2022-03-07 21:37:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-06-01 23:29:35', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_tenant_seq
    START WITH 123;
-- ----------------------------
-- Table structure for system_tenant_package
-- ----------------------------
CREATE TABLE system_tenant_package (
    id number  NOT NULL,
    name varchar2(30 char)  NULL,
    status smallint DEFAULT 0 NOT NULL,
    remark varchar2(256 char) DEFAULT '' NULL,
    menu_ids varchar2(4000 char)  NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL
);

ALTER TABLE system_tenant_package ADD CONSTRAINT pk_system_tenant_package PRIMARY KEY (id);

COMMENT ON COLUMN system_tenant_package.id IS '套餐编号';
COMMENT ON COLUMN system_tenant_package.name IS '套餐名';
COMMENT ON COLUMN system_tenant_package.status IS '租户状态（0正常 1停用）';
COMMENT ON COLUMN system_tenant_package.remark IS '备注';
COMMENT ON COLUMN system_tenant_package.menu_ids IS '关联的菜单编号';
COMMENT ON COLUMN system_tenant_package.creator IS '创建者';
COMMENT ON COLUMN system_tenant_package.create_time IS '创建时间';
COMMENT ON COLUMN system_tenant_package.updater IS '更新者';
COMMENT ON COLUMN system_tenant_package.update_time IS '更新时间';
COMMENT ON COLUMN system_tenant_package.deleted IS '是否删除';
COMMENT ON TABLE system_tenant_package IS '租户套餐表';

-- ----------------------------
-- Records of system_tenant_package
-- ----------------------------
-- @formatter:off
INSERT INTO system_tenant_package (id, name, status, remark, menu_ids, creator, create_time, updater, update_time, deleted) VALUES (111, '普通套餐', 0, '小功能', '[1, 2, 53, 54, 55, 56, 57, 58, 59, 60, 61, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 4, 5, 6, 7, 10, 11, 14, 15, 16, 17, 18, 129, 130, 19, 131, 20, 132, 133, 134, 772, 773, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 195, 196, 197, 198, 199, 200, 565, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42]', '1', to_date('2022-02-22 00:54:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
INSERT INTO system_tenant_package (id, name, status, remark, menu_ids, creator, create_time, updater, update_time, deleted) VALUES (113, '测试套餐（啥都没有）', 0, '', '[]', '1', to_date('2026-06-01 23:22:39', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-14 01:49:42', 'SYYYY-MM-DD HH24:MI:SS'), '0');
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_tenant_package_seq
    START WITH 114;
-- ----------------------------
-- Table structure for system_user_post
-- ----------------------------
CREATE TABLE system_user_post (
    id number  NOT NULL,
    user_id number DEFAULT 0 NOT NULL,
    post_id number DEFAULT 0 NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_user_post ADD CONSTRAINT pk_system_user_post PRIMARY KEY (id);

COMMENT ON COLUMN system_user_post.id IS 'id';
COMMENT ON COLUMN system_user_post.user_id IS '用户ID';
COMMENT ON COLUMN system_user_post.post_id IS '岗位ID';
COMMENT ON COLUMN system_user_post.creator IS '创建者';
COMMENT ON COLUMN system_user_post.create_time IS '创建时间';
COMMENT ON COLUMN system_user_post.updater IS '更新者';
COMMENT ON COLUMN system_user_post.update_time IS '更新时间';
COMMENT ON COLUMN system_user_post.deleted IS '是否删除';
COMMENT ON COLUMN system_user_post.tenant_id IS '租户编号';
COMMENT ON TABLE system_user_post IS '用户岗位表';

-- ----------------------------
-- Records of system_user_post
-- ----------------------------
-- @formatter:off
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (112, 1, 1, 'admin', to_date('2022-05-02 07:25:24', 'SYYYY-MM-DD HH24:MI:SS'), 'admin', to_date('2022-05-02 07:25:24', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (113, 100, 1, 'admin', to_date('2022-05-02 07:25:24', 'SYYYY-MM-DD HH24:MI:SS'), 'admin', to_date('2022-05-02 07:25:24', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (115, 104, 1, '1', to_date('2022-05-16 19:36:28', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-05-16 19:36:28', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (116, 117, 2, '1', to_date('2022-07-09 17:40:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-07-09 17:40:26', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (117, 118, 1, '1', to_date('2022-07-09 17:44:44', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-07-09 17:44:44', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (119, 114, 5, '1', to_date('2024-03-24 20:45:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-03-24 20:45:51', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (123, 115, 1, '1', to_date('2024-04-04 09:37:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-04-04 09:37:14', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (124, 115, 2, '1', to_date('2024-04-04 09:37:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-04-04 09:37:14', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (125, 1, 2, '1', to_date('2024-07-13 22:31:39', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-07-13 22:31:39', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (128, 139, 2, '1', to_date('2025-12-05 21:43:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-05 21:43:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (129, 139, 4, '1', to_date('2025-12-05 21:43:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-05 21:43:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_user_post_seq
    START WITH 130;
-- ----------------------------
-- Table structure for system_user_role
-- ----------------------------
CREATE TABLE system_user_role (
    id number  NOT NULL,
    user_id number  NOT NULL,
    role_id number  NOT NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_user_role ADD CONSTRAINT pk_system_user_role PRIMARY KEY (id);

CREATE INDEX idx_system_user_role_01 ON system_user_role (user_id);

COMMENT ON COLUMN system_user_role.id IS '自增编号';
COMMENT ON COLUMN system_user_role.user_id IS '用户ID';
COMMENT ON COLUMN system_user_role.role_id IS '角色ID';
COMMENT ON COLUMN system_user_role.creator IS '创建者';
COMMENT ON COLUMN system_user_role.create_time IS '创建时间';
COMMENT ON COLUMN system_user_role.updater IS '更新者';
COMMENT ON COLUMN system_user_role.update_time IS '更新时间';
COMMENT ON COLUMN system_user_role.deleted IS '是否删除';
COMMENT ON COLUMN system_user_role.tenant_id IS '租户编号';
COMMENT ON TABLE system_user_role IS '用户和角色关联表';

-- ----------------------------
-- Records of system_user_role
-- ----------------------------
-- @formatter:off
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, 1, 1, '', to_date('2022-01-11 13:19:45', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2022-05-12 12:35:17', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, 2, 2, '', to_date('2022-01-11 13:19:45', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2022-05-12 12:35:13', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, 100, 1, '', to_date('2022-01-11 13:19:45', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2022-05-12 12:35:12', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6, 100, 2, '', to_date('2022-01-11 13:19:45', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2022-05-12 12:35:11', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (10, 103, 1, '1', to_date('2022-01-11 13:19:45', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-01-11 13:19:45', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (14, 110, 109, '1', to_date('2022-02-22 00:56:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-02-22 00:56:14', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (15, 111, 110, '110', to_date('2022-02-23 13:14:38', 'SYYYY-MM-DD HH24:MI:SS'), '110', to_date('2022-02-23 13:14:38', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (16, 113, 111, '1', to_date('2022-03-07 21:37:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-03-07 21:37:58', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (18, 1, 2, '1', to_date('2022-05-12 20:39:29', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-05-12 20:39:29', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (22, 115, 2, '1', to_date('2022-07-21 22:08:30', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-07-21 22:08:30', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (35, 112, 1, '1', to_date('2024-03-15 20:00:24', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-03-15 20:00:24', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (36, 118, 1, '1', to_date('2024-03-17 09:12:08', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-03-17 09:12:08', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (46, 117, 1, '1', to_date('2024-10-02 10:16:11', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2024-10-02 10:16:11', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (47, 104, 2, '1', to_date('2025-01-04 10:40:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-01-04 10:40:33', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (48, 100, 155, '1', to_date('2025-04-04 10:41:14', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-04 10:41:14', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (49, 142, 1, '1', to_date('2025-07-23 09:11:42', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-07-23 09:11:42', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (50, 142, 2, '1', to_date('2025-10-07 20:50:37', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-10-07 20:50:37', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (51, 139, 1, '1', to_date('2025-12-05 22:36:57', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-05 22:36:57', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (52, 139, 2, '1', to_date('2025-12-05 22:37:00', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-05 22:37:00', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (53, 114, 2, '1', to_date('2026-01-04 18:15:40', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-01-04 18:15:40', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (54, 114, 3, '1', to_date('2026-01-04 18:16:19', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-01-04 18:16:19', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (82, 104, 162, 'admin', to_date('2026-08-01 03:52:53', 'SYYYY-MM-DD HH24:MI:SS'), 'admin', to_date('2026-08-01 03:52:53', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (83, 240, 162, '1', to_date('2026-08-01 11:56:35', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-01 11:56:35', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_user_role_seq
    START WITH 84;
-- ----------------------------
-- Table structure for system_users
-- ----------------------------
CREATE TABLE system_users (
    id number  NOT NULL,
    username varchar2(30 char)  NULL,
    password varchar2(100 char) DEFAULT '' NULL,
    nickname varchar2(30 char)  NULL,
    remark varchar2(500 char) DEFAULT NULL NULL,
    dept_id number DEFAULT NULL NULL,
    post_ids varchar2(255 char) DEFAULT NULL NULL,
    email varchar2(50 char) DEFAULT '' NULL,
    mobile varchar2(11 char) DEFAULT '' NULL,
    sex smallint DEFAULT 0 NULL,
    avatar varchar2(512 char) DEFAULT '' NULL,
    status smallint DEFAULT 0 NOT NULL,
    login_ip varchar2(50 char) DEFAULT '' NULL,
    login_date date DEFAULT NULL NULL,
    creator varchar2(64 char) DEFAULT '' NULL,
    create_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater varchar2(64 char) DEFAULT '' NULL,
    update_time date DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted number(1,0) DEFAULT 0 NOT NULL,
    tenant_id number DEFAULT 0 NOT NULL
);

ALTER TABLE system_users ADD CONSTRAINT pk_system_users PRIMARY KEY (id);

CREATE INDEX idx_system_users_01 ON system_users (username);
CREATE INDEX idx_system_users_02 ON system_users (mobile);
CREATE INDEX idx_system_users_03 ON system_users (email);
CREATE INDEX idx_system_users_04 ON system_users (dept_id);

COMMENT ON COLUMN system_users.id IS '用户ID';
COMMENT ON COLUMN system_users.username IS '用户账号';
COMMENT ON COLUMN system_users.password IS '密码';
COMMENT ON COLUMN system_users.nickname IS '用户昵称';
COMMENT ON COLUMN system_users.remark IS '备注';
COMMENT ON COLUMN system_users.dept_id IS '部门ID';
COMMENT ON COLUMN system_users.post_ids IS '岗位编号数组';
COMMENT ON COLUMN system_users.email IS '用户邮箱';
COMMENT ON COLUMN system_users.mobile IS '手机号码';
COMMENT ON COLUMN system_users.sex IS '用户性别';
COMMENT ON COLUMN system_users.avatar IS '头像地址';
COMMENT ON COLUMN system_users.status IS '帐号状态（0正常 1停用）';
COMMENT ON COLUMN system_users.login_ip IS '最后登录IP';
COMMENT ON COLUMN system_users.login_date IS '最后登录时间';
COMMENT ON COLUMN system_users.creator IS '创建者';
COMMENT ON COLUMN system_users.create_time IS '创建时间';
COMMENT ON COLUMN system_users.updater IS '更新者';
COMMENT ON COLUMN system_users.update_time IS '更新时间';
COMMENT ON COLUMN system_users.deleted IS '是否删除';
COMMENT ON COLUMN system_users.tenant_id IS '租户编号';
COMMENT ON TABLE system_users IS '用户信息表';

-- ----------------------------
-- Records of system_users
-- ----------------------------
-- @formatter:off
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, 'admin', '$2a$04$.vd8nPeLwxt6hnSzmAoAyul8BOLX7Cib6QhcxRe30rfvrIPQHH1OG', '芋道源码', '管理员', 103, '[1,2]', '13aoteman@126.com', '18818260272', 1, 'http://test.yudao.iocoder.cn/20260517/blob_1778998103688.png', 0, '0:0:0:0:0:0:0:1', to_date('2026-09-19 15:27:56', 'SYYYY-MM-DD HH24:MI:SS'), 'admin', to_date('2021-01-05 17:03:47', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-09-19 15:27:56', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (100, 'yudao', '$2a$04$.vd8nPeLwxt6hnSzmAoAyul8BOLX7Cib6QhcxRe30rfvrIPQHH1OG', '芋道', '不要吓我', 104, '[1]', 'yudao@iocoder.cn', '15601691300', 1, NULL, 0, '127.0.0.1', to_date('2026-08-19 17:47:34', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2021-01-07 09:07:17', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-08-19 17:47:34', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (103, 'yuanma', '$2a$04$k/d6mc0nySN0i2udwcI8Ee8V5aM5OHixBRbQfXmPuFTUl3Zf/DBs.', '源码', NULL, 106, NULL, 'yuanma@iocoder.cn', '15601701300', 0, NULL, 0, '0:0:0:0:0:0:0:1', to_date('2026-04-27 13:19:27', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2021-01-13 23:50:35', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-04-27 13:19:27', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (104, 'test', '$2a$04$DQ.n8D3cWRJDhZefFG6ZCOedzpfaLxeFmDrjFXhY.qlgb3Wvbhofm', '测试号', NULL, 107, '[1,2]', '111@qq.com', '15601691200', 1, NULL, 0, '127.0.0.1', to_date('2026-08-01 11:54:49', 'SYYYY-MM-DD HH24:MI:SS'), '', to_date('2021-01-21 02:13:53', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-08-01 11:54:49', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (107, 'admin107', '$2a$10$dYOOBKMO93v/.ReCqzyFg.o67Tqk.bbc2bhrpyBGkIw9aypCtr2pm', '芋艿', NULL, NULL, NULL, '', '15601691300', 0, NULL, 0, '', NULL, '1', to_date('2022-02-20 22:59:33', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-21 14:23:08', 'SYYYY-MM-DD HH24:MI:SS'), '0', 118);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (108, 'admin108', '$2a$10$y6mfvKoNYL1GXWak8nYwVOH.kCWqjactkzdoIDgiKl93WN3Ejg.Lu', '芋艿', NULL, NULL, NULL, '', '15601691300', 0, NULL, 0, '', NULL, '1', to_date('2022-02-20 23:00:50', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-21 14:23:08', 'SYYYY-MM-DD HH24:MI:SS'), '0', 119);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (109, 'admin109', '$2a$10$JAqvH0tEc0I7dfDVBI7zyuB4E3j.uH6daIjV53.vUS6PknFkDJkuK', '芋艿', NULL, NULL, NULL, '', '15601691300', 0, NULL, 0, '', NULL, '1', to_date('2022-02-20 23:11:50', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-21 14:23:08', 'SYYYY-MM-DD HH24:MI:SS'), '0', 120);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (110, 'admin110', '$2a$10$mRMIYLDtRHlf6.9ipiqH1.Z.bh/R9dO9d5iHiGYPigi6r5KOoR2Wm', '小王', NULL, NULL, NULL, '', '15601691300', 0, NULL, 0, '127.0.0.1', to_date('2026-07-11 15:16:04', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-02-22 00:56:14', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-07-11 15:16:04', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (111, 'test', '$2a$10$mRMIYLDtRHlf6.9ipiqH1.Z.bh/R9dO9d5iHiGYPigi6r5KOoR2Wm', '测试用户', NULL, NULL, '[]', '', '', 0, NULL, 0, '0:0:0:0:0:0:0:1', to_date('2023-12-30 11:42:17', 'SYYYY-MM-DD HH24:MI:SS'), '110', to_date('2022-02-23 13:14:33', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2025-04-21 14:23:08', 'SYYYY-MM-DD HH24:MI:SS'), '0', 121);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (112, 'newobject', '$2a$04$dB0z8Q819fJWz0hbaLe6B.VfHCjYgWx6LFfET5lyz3JwcqlyCkQ4C', '新对象', NULL, 100, '[]', '', '15601691235', 1, NULL, 0, '127.0.0.1', to_date('2026-06-17 09:07:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-02-23 19:08:03', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-06-17 09:07:20', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (113, 'aoteman', '$2a$10$0acJOIk2D25/oC87nyclE..0lzeu9DtQ/n3geP4fkun/zIVRhHJIO', '芋道1', NULL, NULL, NULL, '', '15601691300', 0, NULL, 0, '127.0.0.1', to_date('2022-03-19 18:38:51', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-03-07 21:37:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-05-05 15:30:53', 'SYYYY-MM-DD HH24:MI:SS'), '0', 122);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (114, 'hrmgr', '$2a$10$TR4eybBioGRhBmDBWkqWLO6NIh3mzYa8KBKDDB5woiGYFVlRAi.fu', 'hr 小姐姐', NULL, NULL, '[5]', '', '15601691236', 1, NULL, 0, '0:0:0:0:0:0:0:1', to_date('2026-01-04 18:16:01', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-03-19 21:50:58', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-01-04 18:16:01', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (115, 'aotemane', '$2a$04$GcyP0Vyzb2F2Yni5PuIK9ueGxM0tkZGMtDwVRwrNbtMvorzbpNsV2', '阿呆', '11222', 102, '[1,2]', '7648@qq.com', '15601691229', 2, NULL, 0, '', NULL, '1', to_date('2022-04-30 02:55:43', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-21 14:23:08', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (117, 'admin123', '$2a$04$sEtimsHu9YCkYY4/oqElHem2Ijc9ld20eYO6lN.g/21NfLUTDLB9W', '测试号02', '1111', 100, '[2]', '', '15601691234', 1, NULL, 0, '0:0:0:0:0:0:0:1', to_date('2024-10-02 10:16:20', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-07-09 17:40:26', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-05-14 09:56:04', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (118, 'goudan', '$2a$04$3suGZjnA6rM5bErf38u1felbgqbsPHGdRG3l9NkxPCEt2ah9Y6aJi', '狗蛋', NULL, 103, '[1]', '', '15601691239', 1, NULL, 0, '0:0:0:0:0:0:0:1', to_date('2025-11-23 15:28:25', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2022-07-09 17:44:43', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2025-11-23 15:28:25', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (139, 'wwbwwb', '$2a$04$FJLIyg8lbPytP29pbZaiU.LesJvCsYfEaHqQfB0pGQhK3e9BeZmLy', '小秃头', '123', 108, '[2,4]', '', '', 1, NULL, 0, '0:0:0:0:0:0:0:1', to_date('2024-09-10 21:03:58', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2024-09-10 21:03:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-15 22:38:15', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (141, 'admin1', '$2a$04$oj6F6d7HrZ70kYVD3TNzEu.m3TPUzajOVuC66zdKna8KRerK1FmVa', '新用户', NULL, NULL, NULL, '', '', 0, '', 0, '127.0.0.1', to_date('2026-06-17 09:37:18', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-04-08 13:09:07', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-06-17 09:37:18', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (142, 'test01', '$2a$04$4bCYWZkjxxOC4QE0LY2M9uEEKWeJbLfs489NFtQoyidL5I0FndRaO', 'test01', '', NULL, '[]', '', '19021719925', 1, '', 0, '0:0:0:0:0:0:0:1', to_date('2026-06-17 10:44:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-07-09 21:07:10', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-06-17 10:44:58', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (143, 'a00001', '$2a$04$GhVHFviOw/SsTmiQtifHJesDYFlHMeGK7OWh7aGCCjGGVCmbHVAwa', 'a00001', NULL, 104, NULL, '', '', 0, '', 0, '0:0:0:0:0:0:0:1', to_date('2025-12-01 16:10:13', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2025-12-01 16:10:13', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-05 21:34:05', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (144, 'aoteman001', '$2a$04$omQOmhz8OyUFBKw77nr8KOtMp6xdvoQ1gWStjk9r8.OYT3Bv6oEYe', 'aoteman00112', NULL, 104, NULL, '', '', 0, '', 1, '0:0:0:0:0:0:0:1', to_date('2025-12-01 17:05:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2025-12-01 17:05:27', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-06-15 18:58:56', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (240, 'hrmteam', '$2a$04$JedFPcbQWaOf1OM4IrVbgeNnefdSuz4F.ktffitOu5ZGIA01fdZmm', 'HRM团队负责人', '本地团队工作台演示账号', 103, '[]', '', '', 1, '', 0, '0:0:0:0:0:0:0:1', to_date('2026-08-01 13:28:58', 'SYYYY-MM-DD HH24:MI:SS'), '1', to_date('2026-08-01 11:56:19', 'SYYYY-MM-DD HH24:MI:SS'), NULL, to_date('2026-08-01 13:28:58', 'SYYYY-MM-DD HH24:MI:SS'), '0', 1);
COMMIT;
-- @formatter:on

CREATE SEQUENCE system_users_seq
    START WITH 241;

-- @formatter:on

CREATE TABLE member_user (
  id NUMBER(19) NOT NULL PRIMARY KEY,
  tenant_id NUMBER(19) DEFAULT 0 NOT NULL,
  mobile VARCHAR2(32),
  email VARCHAR2(100),
  password VARCHAR2(100) NOT NULL,
  status NUMBER(10) DEFAULT 0 NOT NULL,
  register_ip VARCHAR2(50),
  register_terminal NUMBER(10),
  login_ip VARCHAR2(50),
  login_date TIMESTAMP,
  nickname VARCHAR2(64) NOT NULL,
  introduction VARCHAR2(255),
  avatar VARCHAR2(512),
  name VARCHAR2(64),
  sex NUMBER(10),
  birthday TIMESTAMP,
  area_id NUMBER(10),
  mark VARCHAR2(255),
  creator VARCHAR2(64),
  create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updater VARCHAR2(64),
  update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  deleted NUMBER(1) DEFAULT 0 NOT NULL
);
CREATE SEQUENCE member_user_seq START WITH 1;
CREATE UNIQUE INDEX uk_member_user_mobile ON member_user (CASE WHEN mobile IS NOT NULL THEN tenant_id END, mobile);
CREATE UNIQUE INDEX uk_member_user_email ON member_user (CASE WHEN email IS NOT NULL THEN tenant_id END, email);
