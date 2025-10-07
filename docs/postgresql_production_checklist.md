# PostgreSQL 16 + pgvector 生产部署检查清单

## 概述

本文档提供 GMC Platform PostgreSQL 生产环境部署的完整检查清单，确保在两周内完成高质量的生产部署。

## 第一周：基础设施准备

### Day 1-2: 环境准备

#### ✅ 服务器配置
- [ ] **硬件规格确认**
  - CPU: 16核心以上
  - RAM: 64GB以上
  - 存储: NVMe SSD 2TB以上
  - 网络: 10Gbps 带宽

- [ ] **操作系统配置**
  - [ ] Ubuntu 20.04 LTS 或 CentOS 8
  - [ ] 内核参数调优
  - [ ] 文件句柄数限制调整
  - [ ] swap 配置优化

#### ✅ 软件依赖安装
```bash
# 必需软件清单
sudo apt update && sudo apt install -y \
  docker.io \
  docker-compose \
  postgresql-client-16 \
  curl \
  htop \
  iotop \
  bc \
  git
```

### Day 3-4: PostgreSQL 集群部署

#### ✅ 数据库部署
- [ ] **主库部署**
  ```bash
  ./scripts/postgres-deploy.sh deploy
  ```
  - [ ] PostgreSQL 16 容器启动
  - [ ] pgvector 扩展验证
  - [ ] 性能参数配置
  - [ ] 安全配置检查

- [ ] **从库部署** (可选)
  ```bash
  ./scripts/postgres-deploy.sh deploy with-replica
  ```
  - [ ] 流复制配置
  - [ ] 复制延迟监控
  - [ ] 故障转移测试

#### ✅ 连接池配置
- [ ] PgBouncer 部署
- [ ] 连接池参数调优
- [ ] 负载均衡配置

### Day 5-6: 监控系统部署

#### ✅ 监控组件安装
```bash
./scripts/postgres-monitoring.sh setup
./scripts/postgres-monitoring.sh start
```

- [ ] **Prometheus 配置**
  - [ ] PostgreSQL Exporter
  - [ ] PgBouncer Exporter
  - [ ] Node Exporter
  - [ ] 告警规则配置

- [ ] **Grafana 仪表板**
  - [ ] 数据源配置
  - [ ] PostgreSQL 概览仪表板
  - [ ] 性能监控仪表板
  - [ ] 业务指标仪表板

- [ ] **告警通知**
  - [ ] AlertManager 配置
  - [ ] 邮件通知设置
  - [ ] Slack 集成 (可选)

### Day 7: 备份恢复系统

#### ✅ 备份策略部署
```bash
./scripts/postgres-backup.sh check
```

- [ ] **全量备份配置**
  - [ ] 每日凌晨2点全量备份
  - [ ] 备份文件验证
  - [ ] 远程存储同步

- [ ] **增量备份配置**
  - [ ] WAL 归档设置
  - [ ] 每4小时增量备份
  - [ ] 备份保留策略

- [ ] **恢复测试**
  - [ ] 测试环境恢复验证
  - [ ] 时间点恢复测试
  - [ ] 恢复时间目标(RTO)验证

## 第二周：业务集成与优化

### Day 8-9: 数据迁移

#### ✅ 数据迁移准备
- [ ] **现有数据评估**
  - [ ] 数据量统计
  - [ ] 数据质量检查
  - [ ] 迁移方案制定

- [ ] **迁移执行**
  - [ ] 增量同步方案
  - [ ] 停机切换窗口
  - [ ] 数据一致性验证

#### ✅ 应用集成
- [ ] **Spring Boot 配置更新**
  - [ ] 数据源配置
  - [ ] JPA 实体类调整
  - [ ] 连接池配置

- [ ] **向量搜索集成**
  - [ ] pgvector 集成测试
  - [ ] 向量索引创建
  - [ ] 搜索性能验证

### Day 10-11: 性能调优

#### ✅ 数据库性能优化
- [ ] **索引优化**
  ```sql
  -- 业务查询索引
  CREATE INDEX CONCURRENTLY idx_achievement_category ON tech_achievement(category_id) WHERE status = 2;
  CREATE INDEX CONCURRENTLY idx_requirement_urgency ON tech_requirement(urgency_level, created_at);
  
  -- 向量检索索引
  CREATE INDEX CONCURRENTLY embedding_ivf_cos ON embedding USING ivfflat (vec vector_cosine_ops) WITH (lists=200);
  ```

- [ ] **参数调优**
  ```sql
  -- 内存配置
  ALTER SYSTEM SET shared_buffers = '16GB';
  ALTER SYSTEM SET effective_cache_size = '48GB';
  ALTER SYSTEM SET work_mem = '256MB';
  
  -- 并发配置
  ALTER SYSTEM SET max_connections = 200;
  ALTER SYSTEM SET max_worker_processes = 16;
  
  -- WAL 配置
  ALTER SYSTEM SET wal_buffers = '64MB';
  ALTER SYSTEM SET checkpoint_completion_target = 0.9;
  ```

#### ✅ 应用性能优化
- [ ] **连接池调优**
  - [ ] PgBouncer 参数优化
  - [ ] 应用连接池配置
  - [ ] 连接数监控

- [ ] **查询优化**
  - [ ] 慢查询识别
  - [ ] 执行计划分析
  - [ ] SQL 语句优化

### Day 12-13: 安全加固

#### ✅ 数据库安全
- [ ] **访问控制**
  - [ ] 用户权限最小化
  - [ ] 角色权限分离
  - [ ] 密码策略配置

- [ ] **网络安全**
  - [ ] 防火墙规则配置
  - [ ] SSL/TLS 连接启用
  - [ ] VPN 访问控制

- [ ] **审计日志**
  - [ ] 登录审计启用
  - [ ] 操作日志记录
  - [ ] 日志轮转配置

#### ✅ 容器安全
- [ ] **Docker 安全**
  - [ ] 镜像安全扫描
  - [ ] 容器权限限制
  - [ ] 资源限制配置

### Day 14: 生产验收

#### ✅ 系统集成测试
- [ ] **功能测试**
  - [ ] CRUD 操作验证
  - [ ] 向量搜索功能
  - [ ] 全文检索功能
  - [ ] 业务流程端到端测试

- [ ] **性能测试**
  - [ ] 并发用户测试
  - [ ] 数据库压力测试
  - [ ] 响应时间验证
  - [ ] 吞吐量测试

#### ✅ 高可用测试
- [ ] **故障转移测试**
  - [ ] 主库故障模拟
  - [ ] 从库切换验证
  - [ ] 数据一致性检查

- [ ] **备份恢复测试**
  - [ ] 备份文件完整性
  - [ ] 恢复时间验证
  - [ ] 数据恢复完整性

#### ✅ 监控告警测试
- [ ] **告警功能验证**
  - [ ] 阈值触发测试
  - [ ] 通知渠道验证
  - [ ] 告警恢复确认

## 生产部署验收标准

### 🎯 性能指标
- [ ] **响应时间**
  - 简单查询: < 10ms
  - 复杂查询: < 100ms
  - 向量搜索: < 200ms

- [ ] **并发能力**
  - 支持 1000+ 并发连接
  - QPS > 10,000
  - 99%请求延迟 < 500ms

- [ ] **可用性**
  - 系统可用性 > 99.9%
  - 故障恢复时间 < 30分钟
  - 数据零丢失

### 🔒 安全要求
- [ ] 数据传输加密
- [ ] 访问权限控制
- [ ] 审计日志完整
- [ ] 备份数据安全

### 📊 监控覆盖
- [ ] 系统资源监控
- [ ] 数据库性能监控
- [ ] 业务指标监控
- [ ] 告警响应机制

## 生产运维手册

### 日常运维任务
```bash
# 每日健康检查
./scripts/postgres-deploy.sh health

# 每日备份验证
./scripts/postgres-backup.sh verify /data/pg-backup/latest.custom

# 每周性能报告
./scripts/postgres-backup.sh stats
```

### 应急响应流程
1. **数据库故障**
   - 检查服务状态
   - 查看错误日志
   - 启动故障转移
   - 通知相关人员

2. **性能问题**
   - 检查系统资源
   - 分析慢查询
   - 优化索引配置
   - 调整参数设置

3. **数据恢复**
   - 确认备份文件
   - 执行恢复操作
   - 验证数据完整性
   - 重启相关服务

## 联系信息

### 技术支持
- 数据库管理员: DBA Team
- 系统运维: DevOps Team
- 应用开发: Dev Team

### 紧急联系
- 24x7 值班电话: 400-xxx-xxxx
- 紧急邮箱: emergency@gmc.com
- 监控告警: alert@gmc.com

---

**备注**: 本检查清单应根据实际生产环境要求进行调整，确保所有项目在部署前完成验收。