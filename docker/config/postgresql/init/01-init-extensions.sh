#!/bin/bash
# PostgreSQL 数据库初始化脚本

set -e

echo "开始初始化 GMC Platform PostgreSQL 数据库..."

# 启用必要的扩展
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    -- 创建扩展
    CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
    CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
    CREATE EXTENSION IF NOT EXISTS pg_trgm;
    CREATE EXTENSION IF NOT EXISTS vector;
    
    -- 可选扩展
    -- CREATE EXTENSION IF NOT EXISTS postgis;
    -- CREATE EXTENSION IF NOT EXISTS pg_partman;
    
    -- 创建应用用户
    CREATE ROLE gmc_app WITH LOGIN PASSWORD 'GMC@App!2024';
    CREATE ROLE gmc_readonly WITH LOGIN PASSWORD 'GMC@Read!2024';
    
    -- 权限设置
    GRANT CONNECT ON DATABASE gmc_platform TO gmc_app;
    GRANT CONNECT ON DATABASE gmc_platform TO gmc_readonly;
    
    -- 创建Schema
    CREATE SCHEMA IF NOT EXISTS gmc;
    GRANT USAGE ON SCHEMA gmc TO gmc_app;
    GRANT USAGE ON SCHEMA gmc TO gmc_readonly;
    GRANT CREATE ON SCHEMA gmc TO gmc_app;
    
    -- 设置默认权限
    ALTER DEFAULT PRIVILEGES IN SCHEMA gmc GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO gmc_app;
    ALTER DEFAULT PRIVILEGES IN SCHEMA gmc GRANT SELECT ON TABLES TO gmc_readonly;
    ALTER DEFAULT PRIVILEGES IN SCHEMA gmc GRANT USAGE, SELECT ON SEQUENCES TO gmc_app;
    
    -- 设置时区
    ALTER DATABASE gmc_platform SET timezone = 'Asia/Shanghai';
    
EOSQL

echo "数据库初始化完成！"