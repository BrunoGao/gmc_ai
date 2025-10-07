-- PostgreSQL 优化查询示例
-- 向量检索 + 结构化混排查询

SET search_path = gmc, public;

-- =============================================================================
-- 向量相似检索函数
-- =============================================================================

-- Top-K语义检索与结构化混排
CREATE OR REPLACE FUNCTION vector_search_with_filters(
    p_requirement_id BIGINT,
    p_model VARCHAR(50) DEFAULT 'qwen3-32b-embed',
    p_limit INTEGER DEFAULT 20,
    p_semantic_weight DECIMAL(3,2) DEFAULT 0.6,
    p_field_weight DECIMAL(3,2) DEFAULT 0.2,
    p_maturity_weight DECIMAL(3,2) DEFAULT 0.15,
    p_time_weight DECIMAL(3,2) DEFAULT 0.05
)
RETURNS TABLE (
    achievement_id BIGINT,
    title TEXT,
    semantic_score DECIMAL(5,3),
    field_match_score DECIMAL(3,2),
    maturity_score DECIMAL(3,2),
    time_score DECIMAL(3,2),
    final_score DECIMAL(5,3)
) AS $$
BEGIN
    RETURN QUERY
    WITH requirement_info AS (
        SELECT r.category_id, r.expected_maturity, r.tech_fields
        FROM tech_requirement r 
        WHERE r.id = p_requirement_id
    ),
    query_vector AS (
        SELECT vec 
        FROM embedding 
        WHERE biz_type = 2 AND biz_id = p_requirement_id AND model = p_model
    ),
    candidates AS (
        SELECT 
            a.id,
            a.title,
            a.category_id,
            a.maturity_level,
            a.tech_fields,
            a.created_at,
            1 - (e.vec <=> (SELECT vec FROM query_vector)) as sem_score
        FROM embedding e
        JOIN tech_achievement a ON a.id = e.biz_id
        CROSS JOIN requirement_info ri
        WHERE e.biz_type = 1 
          AND e.model = p_model
          AND a.status = 2 
          AND a.audit_status = 2
        ORDER BY e.vec <=> (SELECT vec FROM query_vector)
        LIMIT 200
    )
    SELECT 
        c.id::BIGINT,
        c.title,
        c.sem_score::DECIMAL(5,3),
        CASE WHEN c.category_id = ri.category_id THEN 1.0 ELSE 0.0 END::DECIMAL(3,2) as field_match,
        (c.maturity_level / 9.0)::DECIMAL(3,2) as maturity,
        CASE WHEN EXTRACT(EPOCH FROM (NOW() - c.created_at)) < 90*86400 THEN 1.0 ELSE 0.0 END::DECIMAL(3,2) as time_bonus,
        (
            c.sem_score * p_semantic_weight +
            CASE WHEN c.category_id = ri.category_id THEN 1.0 ELSE 0.0 END * p_field_weight +
            (c.maturity_level / 9.0) * p_maturity_weight +
            CASE WHEN EXTRACT(EPOCH FROM (NOW() - c.created_at)) < 90*86400 THEN 1.0 ELSE 0.0 END * p_time_weight
        )::DECIMAL(5,3) as final
    FROM candidates c
    CROSS JOIN requirement_info ri
    ORDER BY final DESC
    LIMIT p_limit;
END;
$$ LANGUAGE plpgsql;

-- =============================================================================
-- 全文检索函数
-- =============================================================================

-- 成果全文检索
CREATE OR REPLACE FUNCTION search_achievements_fulltext(
    p_keyword TEXT,
    p_category_id BIGINT DEFAULT NULL,
    p_maturity_min INTEGER DEFAULT NULL,
    p_maturity_max INTEGER DEFAULT NULL,
    p_limit INTEGER DEFAULT 20,
    p_offset INTEGER DEFAULT 0
)
RETURNS TABLE (
    id BIGINT,
    title TEXT,
    abstract TEXT,
    keywords TEXT,
    maturity_level SMALLINT,
    institution_name VARCHAR(200),
    rank_score REAL
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        a.id,
        a.title,
        a.abstract,
        a.keywords,
        a.maturity_level,
        i.institution_name,
        ts_rank(a.doc_tsvector, plainto_tsquery('simple', p_keyword)) as rank_score
    FROM tech_achievement a
    JOIN sys_institution i ON i.id = a.institution_id
    WHERE a.doc_tsvector @@ plainto_tsquery('simple', p_keyword)
      AND a.status = 2 
      AND a.audit_status = 2
      AND (p_category_id IS NULL OR a.category_id = p_category_id)
      AND (p_maturity_min IS NULL OR a.maturity_level >= p_maturity_min)
      AND (p_maturity_max IS NULL OR a.maturity_level <= p_maturity_max)
    ORDER BY rank_score DESC, a.updated_at DESC
    LIMIT p_limit OFFSET p_offset;
END;
$$ LANGUAGE plpgsql;

-- 模糊搜索函数 (trigram)
CREATE OR REPLACE FUNCTION search_achievements_fuzzy(
    p_keyword TEXT,
    p_threshold REAL DEFAULT 0.3,
    p_limit INTEGER DEFAULT 20
)
RETURNS TABLE (
    id BIGINT,
    title TEXT,
    similarity_score REAL
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        a.id,
        a.title,
        similarity(a.title, p_keyword) as sim_score
    FROM tech_achievement a
    WHERE similarity(a.title, p_keyword) > p_threshold
      AND a.status = 2 
      AND a.audit_status = 2
    ORDER BY sim_score DESC
    LIMIT p_limit;
END;
$$ LANGUAGE plpgsql;

-- =============================================================================
-- 统计分析函数
-- =============================================================================

-- 成果统计分析
CREATE OR REPLACE FUNCTION get_achievement_statistics(
    p_start_date DATE DEFAULT NULL,
    p_end_date DATE DEFAULT NULL
)
RETURNS TABLE (
    total_count BIGINT,
    published_count BIGINT,
    pending_audit_count BIGINT,
    avg_maturity_level DECIMAL(3,2),
    top_categories JSONB,
    monthly_trend JSONB
) AS $$
DECLARE
    start_dt DATE := COALESCE(p_start_date, CURRENT_DATE - INTERVAL '1 year');
    end_dt DATE := COALESCE(p_end_date, CURRENT_DATE);
BEGIN
    RETURN QUERY
    WITH stats AS (
        SELECT 
            COUNT(*) as total,
            COUNT(*) FILTER (WHERE status = 2 AND audit_status = 2) as published,
            COUNT(*) FILTER (WHERE audit_status = 1) as pending,
            AVG(maturity_level) as avg_maturity
        FROM tech_achievement 
        WHERE created_at::DATE BETWEEN start_dt AND end_dt
    ),
    top_cats AS (
        SELECT jsonb_agg(
            jsonb_build_object(
                'category_name', c.category_name,
                'count', cat_stats.cnt
            ) ORDER BY cat_stats.cnt DESC
        ) as categories
        FROM (
            SELECT category_id, COUNT(*) as cnt
            FROM tech_achievement 
            WHERE created_at::DATE BETWEEN start_dt AND end_dt
              AND category_id IS NOT NULL
            GROUP BY category_id
            ORDER BY cnt DESC
            LIMIT 10
        ) cat_stats
        JOIN sys_category c ON c.id = cat_stats.category_id
    ),
    monthly AS (
        SELECT jsonb_agg(
            jsonb_build_object(
                'month', to_char(month_date, 'YYYY-MM'),
                'count', COALESCE(monthly_count, 0)
            ) ORDER BY month_date
        ) as trend
        FROM (
            SELECT 
                DATE_TRUNC('month', month_series)::DATE as month_date,
                COUNT(a.id) as monthly_count
            FROM generate_series(start_dt, end_dt, '1 month'::interval) month_series
            LEFT JOIN tech_achievement a ON DATE_TRUNC('month', a.created_at) = month_series
            GROUP BY month_date
        ) monthly_data
    )
    SELECT 
        s.total,
        s.published,
        s.pending,
        s.avg_maturity::DECIMAL(3,2),
        tc.categories,
        m.trend
    FROM stats s, top_cats tc, monthly m;
END;
$$ LANGUAGE plpgsql;

-- =============================================================================
-- 创建性能监控视图
-- =============================================================================

-- 慢查询监控视图
CREATE OR REPLACE VIEW slow_queries AS
SELECT 
    query,
    calls,
    total_exec_time,
    mean_exec_time,
    max_exec_time,
    rows,
    100.0 * shared_blks_hit / nullif(shared_blks_hit + shared_blks_read, 0) AS hit_percent
FROM pg_stat_statements 
WHERE mean_exec_time > 100  -- 平均执行时间超过100ms
ORDER BY mean_exec_time DESC;

-- 数据库连接状态视图
CREATE OR REPLACE VIEW connection_stats AS
SELECT 
    state,
    COUNT(*) as connection_count,
    MAX(NOW() - state_change) as max_duration
FROM pg_stat_activity 
WHERE pid != pg_backend_pid()
GROUP BY state;

-- 表大小统计视图
CREATE OR REPLACE VIEW table_sizes AS
SELECT 
    schemaname,
    tablename,
    pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) as size,
    pg_total_relation_size(schemaname||'.'||tablename) as size_bytes
FROM pg_tables 
WHERE schemaname = 'gmc'
ORDER BY size_bytes DESC;

-- =============================================================================
-- 示例查询
-- =============================================================================

-- 1. 向量检索示例
-- SELECT * FROM vector_search_with_filters(1, 'qwen3-32b-embed', 10);

-- 2. 全文检索示例
-- SELECT * FROM search_achievements_fulltext('人工智能', NULL, 5, 9, 20, 0);

-- 3. 模糊搜索示例
-- SELECT * FROM search_achievements_fuzzy('深度学习', 0.3, 10);

-- 4. 统计分析示例
-- SELECT * FROM get_achievement_statistics('2024-01-01', '2024-12-31');

-- 5. 监控查询示例
-- SELECT * FROM slow_queries LIMIT 10;
-- SELECT * FROM connection_stats;
-- SELECT * FROM table_sizes;