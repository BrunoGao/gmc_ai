-- GMC Platform PostgreSQL Schema Definition
-- 光明科学城科技成果转化平台数据库表结构

SET search_path = gmc, public;

-- =============================================================================
-- 1. 系统基础表
-- =============================================================================

-- 系统用户表
CREATE TABLE sys_user (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255),
    real_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20) UNIQUE,
    avatar TEXT,
    gender SMALLINT DEFAULT 0, -- 0:未知,1:男,2:女
    birthday DATE,
    status SMALLINT DEFAULT 1, -- 0:禁用,1:启用
    user_type SMALLINT NOT NULL, -- 1:管理员,2:机构用户,3:企业用户,4:个人用户
    sso_user_id VARCHAR(100),
    last_login_time TIMESTAMPTZ,
    last_login_ip INET,
    login_count INTEGER DEFAULT 0,
    remark TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted SMALLINT DEFAULT 0
);

-- 系统角色表
CREATE TABLE sys_role (
    id BIGSERIAL PRIMARY KEY,
    role_code VARCHAR(50) UNIQUE NOT NULL,
    role_name VARCHAR(100) NOT NULL,
    description TEXT,
    status SMALLINT DEFAULT 1,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted SMALLINT DEFAULT 0
);

-- 用户角色关联表
CREATE TABLE sys_user_role (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES sys_user(id),
    role_id BIGINT NOT NULL REFERENCES sys_role(id),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, role_id)
);

-- 系统权限表
CREATE TABLE sys_permission (
    id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT DEFAULT 0,
    permission_code VARCHAR(100) UNIQUE NOT NULL,
    permission_name VARCHAR(100) NOT NULL,
    permission_type SMALLINT NOT NULL, -- 1:菜单,2:按钮,3:接口
    menu_url VARCHAR(200),
    menu_icon VARCHAR(100),
    api_url VARCHAR(200),
    api_method VARCHAR(10),
    status SMALLINT DEFAULT 1,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted SMALLINT DEFAULT 0
);

-- 角色权限关联表
CREATE TABLE sys_role_permission (
    id BIGSERIAL PRIMARY KEY,
    role_id BIGINT NOT NULL REFERENCES sys_role(id),
    permission_id BIGINT NOT NULL REFERENCES sys_permission(id),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(role_id, permission_id)
);

-- 系统字典表
CREATE TABLE sys_dict (
    id BIGSERIAL PRIMARY KEY,
    dict_type VARCHAR(100) NOT NULL,
    dict_key VARCHAR(100) NOT NULL,
    dict_value TEXT NOT NULL,
    dict_label VARCHAR(100) NOT NULL,
    description TEXT,
    sort_order INTEGER DEFAULT 0,
    status SMALLINT DEFAULT 1,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted SMALLINT DEFAULT 0,
    UNIQUE(dict_type, dict_key)
);

-- =============================================================================
-- 2. 机构相关表
-- =============================================================================

-- 系统机构表
CREATE TABLE sys_institution (
    id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT DEFAULT 0,
    institution_code VARCHAR(50) UNIQUE NOT NULL,
    institution_name VARCHAR(200) NOT NULL,
    institution_type SMALLINT NOT NULL, -- 1:科研院所,2:高等院校,3:企业,4:服务机构
    legal_representative VARCHAR(100),
    contact_person VARCHAR(100),
    contact_phone VARCHAR(20),
    contact_email VARCHAR(100),
    address TEXT,
    postal_code VARCHAR(10),
    website VARCHAR(200),
    logo TEXT,
    introduction TEXT,
    business_scope TEXT,
    registered_capital DECIMAL(15,2),
    established_date DATE,
    certification_status SMALLINT DEFAULT 0, -- 0:未认证,1:认证中,2:已认证,3:认证失败
    certification_time TIMESTAMPTZ,
    status SMALLINT DEFAULT 1,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted SMALLINT DEFAULT 0
);

-- =============================================================================
-- 3. 分类相关表
-- =============================================================================

-- 系统分类表
CREATE TABLE sys_category (
    id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT DEFAULT 0,
    category_code VARCHAR(50) UNIQUE NOT NULL,
    category_name VARCHAR(100) NOT NULL,
    category_type VARCHAR(50) NOT NULL,
    level INTEGER DEFAULT 1,
    icon VARCHAR(100),
    description TEXT,
    sort_order INTEGER DEFAULT 0,
    status SMALLINT DEFAULT 1,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted SMALLINT DEFAULT 0
);

-- =============================================================================
-- 4. 科技成果相关表
-- =============================================================================

-- 科技成果表
CREATE TABLE tech_achievement (
    id BIGSERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    subtitle TEXT,
    abstract TEXT,
    description TEXT,
    category_id BIGINT REFERENCES sys_category(id),
    sub_category_id BIGINT REFERENCES sys_category(id),
    tech_fields JSONB DEFAULT '[]',
    industry_fields JSONB DEFAULT '[]',
    keywords TEXT,
    maturity_level SMALLINT CHECK (maturity_level BETWEEN 1 AND 9),
    innovation_level SMALLINT CHECK (innovation_level BETWEEN 1 AND 5),
    application_scope VARCHAR(200),
    patent_count INTEGER DEFAULT 0,
    paper_count INTEGER DEFAULT 0,
    institution_id BIGINT NOT NULL REFERENCES sys_institution(id),
    principal_name VARCHAR(100),
    principal_title VARCHAR(100),
    contact_person VARCHAR(100),
    contact_phone VARCHAR(20),
    contact_email VARCHAR(100),
    investment_need DECIMAL(15,2),
    cooperation_mode VARCHAR(200),
    market_prospect TEXT,
    expected_revenue DECIMAL(15,2),
    cover_image TEXT,
    images JSONB DEFAULT '[]',
    videos JSONB DEFAULT '[]',
    attachments JSONB DEFAULT '[]',
    status SMALLINT DEFAULT 0, -- 0:草稿,1:待审核,2:已发布,3:已下架
    audit_status SMALLINT DEFAULT 0, -- 0:未审核,1:审核中,2:审核通过,3:审核拒绝
    audit_comment TEXT,
    auditor_id BIGINT REFERENCES sys_user(id),
    audit_time TIMESTAMPTZ,
    view_count INTEGER DEFAULT 0,
    favorite_count INTEGER DEFAULT 0,
    match_count INTEGER DEFAULT 0,
    cooperation_count INTEGER DEFAULT 0,
    ai_score DECIMAL(5,3),
    ai_analysis JSONB,
    creator_id BIGINT NOT NULL REFERENCES sys_user(id),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    published_at TIMESTAMPTZ,
    deleted SMALLINT DEFAULT 0
);

-- =============================================================================
-- 5. 技术需求相关表
-- =============================================================================

-- 技术需求表
CREATE TABLE tech_requirement (
    id BIGSERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    technical_requirement TEXT,
    expected_effect TEXT,
    category_id BIGINT REFERENCES sys_category(id),
    sub_category_id BIGINT REFERENCES sys_category(id),
    tech_fields JSONB DEFAULT '[]',
    industry VARCHAR(100),
    application_scenario TEXT,
    keywords TEXT,
    urgency_level SMALLINT NOT NULL CHECK (urgency_level BETWEEN 1 AND 5),
    difficulty_level SMALLINT CHECK (difficulty_level BETWEEN 1 AND 5),
    expected_maturity SMALLINT CHECK (expected_maturity BETWEEN 1 AND 9),
    cooperation_mode VARCHAR(200),
    budget_min DECIMAL(15,2),
    budget_max DECIMAL(15,2),
    budget_description TEXT,
    expected_duration INTEGER, -- 期望完成周期(天)
    deadline DATE,
    milestone_requirements TEXT,
    company_id BIGINT NOT NULL REFERENCES sys_institution(id),
    contact_person VARCHAR(100) NOT NULL,
    contact_title VARCHAR(100),
    contact_phone VARCHAR(20) NOT NULL,
    contact_email VARCHAR(100),
    region_preference VARCHAR(200),
    location_requirement TEXT,
    status SMALLINT DEFAULT 1, -- 0:草稿,1:发布中,2:匹配中,3:进行中,4:已完成,5:已关闭
    audit_status SMALLINT DEFAULT 0,
    close_reason TEXT,
    view_count INTEGER DEFAULT 0,
    apply_count INTEGER DEFAULT 0,
    match_count INTEGER DEFAULT 0,
    ai_analysis JSONB,
    creator_id BIGINT NOT NULL REFERENCES sys_user(id),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    published_at TIMESTAMPTZ,
    deleted SMALLINT DEFAULT 0
);

-- =============================================================================
-- 6. 匹配相关表
-- =============================================================================

-- 匹配记录表
CREATE TABLE matching_record (
    id BIGSERIAL PRIMARY KEY,
    requirement_id BIGINT NOT NULL REFERENCES tech_requirement(id),
    achievement_id BIGINT NOT NULL REFERENCES tech_achievement(id),
    match_type SMALLINT NOT NULL, -- 1:AI推荐,2:用户搜索,3:人工匹配
    match_algorithm VARCHAR(50),
    semantic_score DECIMAL(5,3),
    technical_score DECIMAL(5,3),
    business_score DECIMAL(5,3),
    final_score DECIMAL(5,3) NOT NULL,
    match_reason TEXT,
    match_details JSONB,
    confidence_level DECIMAL(5,3),
    cooperation_stage SMALLINT DEFAULT 1, -- 1:推荐,2:关注,3:接触,4:洽谈,5:签约,6:合作,7:完成,8:终止
    stage_update_time TIMESTAMPTZ,
    broker_id BIGINT REFERENCES sys_user(id),
    requirement_user_id BIGINT REFERENCES sys_user(id),
    achievement_user_id BIGINT REFERENCES sys_user(id),
    first_contact_time TIMESTAMPTZ,
    last_contact_time TIMESTAMPTZ,
    contact_count INTEGER DEFAULT 0,
    communication_notes TEXT,
    requirement_feedback TEXT,
    achievement_feedback TEXT,
    satisfaction_score SMALLINT CHECK (satisfaction_score BETWEEN 1 AND 5),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted SMALLINT DEFAULT 0,
    UNIQUE(requirement_id, achievement_id)
);

-- =============================================================================
-- 7. 向量相关表 (pgvector)
-- =============================================================================

-- 向量嵌入表
CREATE TABLE embedding (
    biz_type SMALLINT NOT NULL, -- 1:成果, 2:需求
    biz_id BIGINT NOT NULL,
    model VARCHAR(50) NOT NULL, -- 模型名称: qwen3-32b-embed, bge-m3等
    dim INTEGER NOT NULL, -- 向量维度
    vec VECTOR NOT NULL, -- 向量数据
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    PRIMARY KEY (biz_type, biz_id, model)
);

-- =============================================================================
-- 8. 行为分析表
-- =============================================================================

-- 用户行为分析表
CREATE TABLE user_behavior (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES sys_user(id),
    behavior_type VARCHAR(50) NOT NULL,
    target_type VARCHAR(50),
    target_id BIGINT,
    behavior_data JSONB,
    session_id VARCHAR(100),
    ip_address INET,
    user_agent TEXT,
    referrer TEXT,
    duration INTEGER, -- 持续时间(秒)
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- =============================================================================
-- 9. 系统日志表
-- =============================================================================

-- 系统操作日志表
CREATE TABLE sys_operation_log (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES sys_user(id),
    username VARCHAR(50),
    operation_type VARCHAR(50) NOT NULL,
    operation_name VARCHAR(100) NOT NULL,
    method VARCHAR(200),
    request_uri TEXT,
    request_method VARCHAR(10),
    request_params TEXT,
    response_result TEXT,
    error_message TEXT,
    execution_time INTEGER, -- 执行时间(毫秒)
    ip_address INET,
    user_agent TEXT,
    status SMALLINT DEFAULT 1, -- 0:失败,1:成功
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- =============================================================================
-- 10. 附件管理表
-- =============================================================================

-- 文件元数据表
CREATE TABLE file_meta (
    id BIGSERIAL PRIMARY KEY,
    biz_type SMALLINT NOT NULL, -- 1:成果, 2:需求, 3:其他
    biz_id BIGINT NOT NULL,
    filename VARCHAR(255) NOT NULL,
    original_name VARCHAR(255) NOT NULL,
    content_type VARCHAR(100),
    file_size BIGINT,
    object_key VARCHAR(500) NOT NULL, -- MinIO对象键
    bucket_name VARCHAR(100) DEFAULT 'gmc-platform',
    file_url TEXT,
    md5_hash VARCHAR(32),
    upload_user_id BIGINT REFERENCES sys_user(id),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- =============================================================================
-- 创建索引
-- =============================================================================

-- 基础索引
CREATE INDEX idx_sys_user_status ON sys_user(status, user_type);
CREATE INDEX idx_sys_user_sso ON sys_user(sso_user_id) WHERE sso_user_id IS NOT NULL;
CREATE INDEX idx_sys_user_login ON sys_user(last_login_time DESC);

-- 机构索引
CREATE INDEX idx_institution_type_status ON sys_institution(institution_type, status);
CREATE INDEX idx_institution_cert ON sys_institution(certification_status, created_at DESC);

-- 成果索引
CREATE INDEX idx_achievement_org_status ON tech_achievement(institution_id, status, audit_status);
CREATE INDEX idx_achievement_category ON tech_achievement(category_id, sub_category_id);
CREATE INDEX idx_achievement_published ON tech_achievement(published_at DESC) WHERE published_at IS NOT NULL;
CREATE INDEX idx_achievement_stats ON tech_achievement(view_count DESC, favorite_count DESC);
CREATE INDEX idx_achievement_maturity ON tech_achievement(maturity_level, innovation_level);

-- 需求索引
CREATE INDEX idx_requirement_company_status ON tech_requirement(company_id, status, audit_status);
CREATE INDEX idx_requirement_category ON tech_requirement(category_id, sub_category_id);
CREATE INDEX idx_requirement_urgency ON tech_requirement(urgency_level, deadline);
CREATE INDEX idx_requirement_budget ON tech_requirement(budget_min, budget_max);
CREATE INDEX idx_requirement_published ON tech_requirement(published_at DESC) WHERE published_at IS NOT NULL;

-- 匹配记录索引
CREATE INDEX idx_matching_requirement ON matching_record(requirement_id, final_score DESC);
CREATE INDEX idx_matching_achievement ON matching_record(achievement_id, final_score DESC);
CREATE INDEX idx_matching_stage ON matching_record(cooperation_stage, stage_update_time);
CREATE INDEX idx_matching_broker ON matching_record(broker_id, created_at DESC);

-- 向量索引 (需要数据后创建)
-- CREATE INDEX embedding_ivf_cos ON embedding USING ivfflat (vec vector_cosine_ops) WITH (lists=200);
-- CREATE INDEX embedding_hnsw_cos ON embedding USING hnsw (vec vector_cosine_ops) WITH (m=16, ef_construction=64);

-- 全文检索索引 (trigram)
CREATE INDEX achievement_title_trgm ON tech_achievement USING gin (title gin_trgm_ops);
CREATE INDEX achievement_keywords_trgm ON tech_achievement USING gin (keywords gin_trgm_ops);
CREATE INDEX requirement_title_trgm ON tech_requirement USING gin (title gin_trgm_ops);
CREATE INDEX requirement_keywords_trgm ON tech_requirement USING gin (keywords gin_trgm_ops);

-- 全文检索索引 (tsvector) - 添加生成列
ALTER TABLE tech_achievement ADD COLUMN doc_tsvector TSVECTOR 
    GENERATED ALWAYS AS (
        setweight(to_tsvector('simple', coalesce(title, '')), 'A') ||
        setweight(to_tsvector('simple', coalesce(abstract, '')), 'B') ||
        setweight(to_tsvector('simple', coalesce(keywords, '')), 'C')
    ) STORED;

ALTER TABLE tech_requirement ADD COLUMN doc_tsvector TSVECTOR 
    GENERATED ALWAYS AS (
        setweight(to_tsvector('simple', coalesce(title, '')), 'A') ||
        setweight(to_tsvector('simple', coalesce(description, '')), 'B') ||
        setweight(to_tsvector('simple', coalesce(keywords, '')), 'C')
    ) STORED;

CREATE INDEX achievement_doc_idx ON tech_achievement USING gin (doc_tsvector);
CREATE INDEX requirement_doc_idx ON tech_requirement USING gin (doc_tsvector);

-- 行为分析索引
CREATE INDEX idx_user_behavior_user ON user_behavior(user_id, behavior_type, created_at DESC);
CREATE INDEX idx_user_behavior_target ON user_behavior(target_type, target_id, created_at DESC);
CREATE INDEX idx_user_behavior_session ON user_behavior(session_id, created_at);

-- 操作日志索引
CREATE INDEX idx_operation_log_user ON sys_operation_log(user_id, created_at DESC);
CREATE INDEX idx_operation_log_type ON sys_operation_log(operation_type, created_at DESC);
CREATE INDEX idx_operation_log_status ON sys_operation_log(status, created_at DESC);

-- 文件元数据索引
CREATE INDEX idx_file_meta_biz ON file_meta(biz_type, biz_id);
CREATE INDEX idx_file_meta_user ON file_meta(upload_user_id, created_at DESC);

-- =============================================================================
-- 创建触发器 (自动更新时间)
-- =============================================================================

-- 创建更新时间触发器函数
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- 为需要的表添加触发器
CREATE TRIGGER update_sys_user_updated_at BEFORE UPDATE ON sys_user FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_sys_role_updated_at BEFORE UPDATE ON sys_role FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_sys_permission_updated_at BEFORE UPDATE ON sys_permission FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_sys_dict_updated_at BEFORE UPDATE ON sys_dict FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_sys_institution_updated_at BEFORE UPDATE ON sys_institution FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_sys_category_updated_at BEFORE UPDATE ON sys_category FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_tech_achievement_updated_at BEFORE UPDATE ON tech_achievement FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_tech_requirement_updated_at BEFORE UPDATE ON tech_requirement FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_matching_record_updated_at BEFORE UPDATE ON matching_record FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- =============================================================================
-- 分区表 (日志表按月分区)
-- =============================================================================

-- 将操作日志表改为分区表
ALTER TABLE sys_operation_log RENAME TO sys_operation_log_template;

CREATE TABLE sys_operation_log (
    LIKE sys_operation_log_template INCLUDING ALL
) PARTITION BY RANGE (created_at);

-- 创建当前月份分区
CREATE TABLE sys_operation_log_y2024m01 PARTITION OF sys_operation_log
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');

CREATE TABLE sys_operation_log_y2024m02 PARTITION OF sys_operation_log
    FOR VALUES FROM ('2024-02-01') TO ('2024-03-01');

CREATE TABLE sys_operation_log_y2024m03 PARTITION OF sys_operation_log
    FOR VALUES FROM ('2024-03-01') TO ('2024-04-01');

-- 可以使用pg_partman扩展自动管理分区