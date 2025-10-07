# PostgreSQL 16 + pgvector 快速落地方案

## 环境与版本选型

- **PostgreSQL**: 16.1（最新稳定版）
- **操作系统**: Ubuntu 22.04 LTS
- **核心扩展**: pgvector、pg_trgm、uuid-ossp、pg_stat_statements
- **连接池**: PgBouncer 1.21+ (transaction模式)
- **容器化**: Docker Compose（生产就绪）

## 目录与端口规划

```
端口分配:
- 5432: PostgreSQL 主库
- 5433: PostgreSQL 只读从库
- 6432: PgBouncer 连接池

数据目录:
- /data/pg16/data: 主数据目录
- /data/pg16/wal: WAL日志目录  
- /data/pg-backup: 备份目录
- /data/pg-archive: WAL归档目录
```

## 网络安全
- 仅开放内网访问(172.20.0.0/16)
- 禁用外网访问
- 强制SSL连接
- 密码策略强化