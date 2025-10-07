# 光明科学城科技成果转化平台 - 监控运维手册

## 概述

本手册详细说明了GMC平台的监控体系、运维流程和故障处理方法。

## 监控架构

### 1. 监控组件

| 组件 | 功能 | 端口 | 访问地址 |
|------|------|------|----------|
| Prometheus | 指标收集和存储 | 9090 | http://localhost:9090 |
| Grafana | 数据可视化 | 3001 | http://localhost:3001 |
| AlertManager | 告警管理 | 9093 | http://localhost:9093 |
| Spring Boot Admin | 应用监控 | 9999 | http://localhost:9999 |
| Kibana | 日志分析 | 5601 | http://localhost:5601 |
| Jaeger | 链路追踪 | 16686 | http://localhost:16686 |
| Nacos | 服务注册发现 | 8848 | http://localhost:8848/nacos |

### 2. 监控层级

```
监控体系
├── 基础设施监控
│   ├── 服务器资源 (CPU、内存、磁盘、网络)
│   ├── 数据库监控 (MySQL、Redis、Elasticsearch)
│   └── 容器监控 (Docker容器状态)
├── 应用监控
│   ├── 微服务健康状态
│   ├── 应用性能指标
│   ├── 业务指标监控
│   └── JVM监控
├── 业务监控
│   ├── 用户行为监控
│   ├── 关键业务流程
│   └── 数据质量监控
└── 日志监控
    ├── 应用日志
    ├── 审计日志
    ├── 错误日志
    └── 访问日志
```

## 关键监控指标

### 1. 系统级指标

#### CPU监控
```yaml
指标名: system_cpu_usage
告警阈值: > 80%
持续时间: > 5分钟
处理措施: 
  - 检查高CPU进程
  - 扩容或优化应用
  - 调整JVM参数
```

#### 内存监控
```yaml
指标名: system_memory_usage
告警阈值: > 85%
持续时间: > 5分钟
处理措施:
  - 检查内存泄漏
  - 调整JVM堆内存
  - 重启相关服务
```

#### 磁盘监控
```yaml
指标名: disk_usage_percent
告警阈值: > 85%
持续时间: > 10分钟
处理措施:
  - 清理临时文件
  - 压缩或删除老旧日志
  - 扩容磁盘空间
```

### 2. 应用级指标

#### 响应时间
```yaml
指标名: http_request_duration_seconds
告警阈值: P95 > 2秒
处理措施:
  - 检查慢查询
  - 优化数据库索引
  - 添加缓存
  - 代码性能优化
```

#### 错误率
```yaml
指标名: http_requests_total{status=~"5.*"}
告警阈值: > 5%
处理措施:
  - 查看错误日志
  - 检查依赖服务
  - 回滚到稳定版本
  - 紧急修复问题
```

#### 吞吐量
```yaml
指标名: http_requests_total
监控类型: 趋势监控
处理措施:
  - 容量规划
  - 负载均衡调整
  - 水平扩容
```

### 3. 业务级指标

#### 用户登录
```yaml
指标名: user_login_total
监控维度: 成功率、失败原因
告警阈值: 失败率 > 10%
```

#### 成果发布
```yaml
指标名: achievement_publish_total
监控维度: 发布数量、审核通过率
告警阈值: 审核失败率 > 20%
```

#### 智能匹配
```yaml
指标名: ai_match_total
监控维度: 匹配成功率、响应时间
告警阈值: 成功率 < 80%
```

## 告警策略

### 1. 告警级别

| 级别 | 描述 | 响应时间 | 通知方式 |
|------|------|----------|----------|
| Critical | 系统不可用 | 立即 | 短信+电话+邮件+微信 |
| High | 严重影响业务 | 5分钟内 | 短信+邮件+微信 |
| Medium | 影响用户体验 | 15分钟内 | 邮件+微信 |
| Low | 需要关注 | 1小时内 | 邮件 |

### 2. 告警收敛

```yaml
告警收敛规则:
  - 同类告警5分钟内只发送一次
  - 相同服务告警合并发送
  - 夜间(22:00-08:00)非Critical告警延迟发送
  - 告警恢复后发送恢复通知
```

### 3. 告警通知配置

```yaml
# 告警接收人配置
receivers:
  - name: 'ops-team'
    email: ['ops@sygroup.com']
    wechat: ['ops-group']
    
  - name: 'dev-team'
    email: ['dev@sygroup.com']
    wechat: ['dev-group']
    
  - name: 'on-call'
    phone: ['+8613800138000']
    sms: ['+8613800138000']
```

## 日志管理

### 1. 日志分类

| 日志类型 | 存储位置 | 保留期限 | 索引模式 |
|----------|----------|----------|----------|
| 应用日志 | ES:gmc-application-* | 30天 | 按天轮转 |
| 审计日志 | ES:gmc-audit-* | 1年 | 按天轮转 |
| 访问日志 | ES:gmc-nginx-* | 15天 | 按天轮转 |
| 错误日志 | ES:gmc-error-* | 60天 | 按天轮转 |

### 2. 日志结构

#### 应用日志格式
```json
{
  "@timestamp": "2024-01-01T10:00:00.000Z",
  "level": "INFO",
  "logger": "com.sygroup.gmc.user.service.AuthService",
  "message": "用户登录成功",
  "traceId": "abc123",
  "spanId": "def456",
  "userId": "1001",
  "service": "gmc-user",
  "host": "gmc-user-01",
  "environment": "prod"
}
```

#### 审计日志格式
```json
{
  "@timestamp": "2024-01-01T10:00:00.000Z",
  "operation": "用户登录",
  "operationType": "LOGIN",
  "module": "用户管理",
  "userId": "1001",
  "username": "admin",
  "ipAddress": "192.168.1.100",
  "userAgent": "Mozilla/5.0...",
  "requestUri": "/api/user/auth/login",
  "executionTime": 150,
  "status": 1
}
```

### 3. 日志查询

#### 常用查询示例

**错误日志查询**
```lucene
level:ERROR AND service:gmc-user AND @timestamp:[now-1h TO now]
```

**用户操作审计**
```lucene
operationType:LOGIN AND status:0 AND @timestamp:[now-1d TO now]
```

**慢请求查询**
```lucene
executionTime:>2000 AND @timestamp:[now-1h TO now]
```

**API调用统计**
```lucene
requestUri:/api/achievement/create AND @timestamp:[now-1d TO now]
```

## 性能调优

### 1. JVM参数优化

```bash
# 生产环境推荐JVM参数
JAVA_OPTS="
-server
-Xms2g -Xmx4g
-XX:NewRatio=1
-XX:SurvivorRatio=8
-XX:+UseG1GC
-XX:MaxGCPauseMillis=200
-XX:+PrintGCDetails
-XX:+PrintGCTimeStamps
-XX:+PrintGCDateStamps
-XX:+UseGCLogFileRotation
-XX:NumberOfGCLogFiles=10
-XX:GCLogFileSize=10M
-Xloggc:logs/gc.log
-XX:+HeapDumpOnOutOfMemoryError
-XX:HeapDumpPath=logs/heapdump.hprof
-Djava.security.egd=file:/dev/./urandom
"
```

### 2. 数据库优化

#### MySQL参数调优
```ini
[mysqld]
# 连接配置
max_connections = 2000
max_connect_errors = 100000
wait_timeout = 28800

# 缓冲区配置
innodb_buffer_pool_size = 2G
innodb_log_file_size = 256M
innodb_log_buffer_size = 16M
innodb_flush_log_at_trx_commit = 2
innodb_flush_method = O_DIRECT

# 查询缓存
query_cache_type = 1
query_cache_size = 256M
query_cache_limit = 2M
```

#### Redis参数调优
```conf
# 内存配置
maxmemory 2gb
maxmemory-policy allkeys-lru

# 持久化配置
save 900 1
save 300 10
save 60 10000

# 网络配置
tcp-keepalive 300
timeout 0
tcp-backlog 511
```

### 3. 应用层优化

#### 数据库连接池
```yaml
spring:
  datasource:
    druid:
      initial-size: 10
      max-active: 200
      min-idle: 10
      max-wait: 60000
      validation-query: SELECT 1
      test-while-idle: true
      test-on-borrow: false
      test-on-return: false
      time-between-eviction-runs-millis: 60000
      min-evictable-idle-time-millis: 300000
```

#### 缓存配置
```yaml
spring:
  redis:
    lettuce:
      pool:
        max-active: 200
        max-wait: -1
        max-idle: 10
        min-idle: 0
    timeout: 3000ms
```

## 故障处理

### 1. 故障等级

| 等级 | 影响范围 | 响应时间 | 处理目标 |
|------|----------|----------|----------|
| P0 | 整体系统不可用 | 5分钟 | 30分钟内恢复 |
| P1 | 核心功能不可用 | 15分钟 | 2小时内恢复 |
| P2 | 部分功能异常 | 30分钟 | 4小时内恢复 |
| P3 | 性能问题 | 1小时 | 1个工作日内解决 |

### 2. 常见故障处理

#### 服务不响应
```bash
# 1. 检查服务状态
systemctl status gmc-user
docker ps | grep gmc-user

# 2. 查看日志
tail -f logs/gmc-user.log
journalctl -f -u gmc-user

# 3. 检查端口
netstat -tlnp | grep 8081

# 4. 检查资源使用
top -p $(pgrep -f gmc-user)
free -h
df -h

# 5. 重启服务
systemctl restart gmc-user
docker restart gmc-user
```

#### 数据库连接异常
```bash
# 1. 检查数据库状态
systemctl status mysql
docker exec -it gmc-mysql mysql -u root -p -e "SHOW PROCESSLIST;"

# 2. 检查连接数
docker exec -it gmc-mysql mysql -u root -p -e "SHOW STATUS LIKE 'Threads_connected';"

# 3. 检查慢查询
docker exec -it gmc-mysql mysql -u root -p -e "SHOW PROCESSLIST;" | grep "Query"

# 4. 重启数据库(谨慎操作)
systemctl restart mysql
docker restart gmc-mysql
```

#### 内存泄漏处理
```bash
# 1. 生成堆转储
jmap -dump:format=b,file=heapdump.hprof <pid>

# 2. 分析堆转储
jhat heapdump.hprof
# 或使用 Eclipse MAT

# 3. 检查GC状态
jstat -gc <pid> 5s

# 4. 临时扩容内存
kill -USR1 <pid>  # 触发Full GC
```

### 3. 应急预案

#### 数据库故障预案
```yaml
场景: MySQL主库故障
步骤:
  1. 确认故障范围和影响
  2. 激活读写分离，切换到从库
  3. 通知相关人员
  4. 启动数据恢复流程
  5. 业务验证和监控
  6. 事后分析和总结
```

#### 缓存故障预案
```yaml
场景: Redis集群故障
步骤:
  1. 确认缓存服务状态
  2. 启用降级模式(直接访问数据库)
  3. 限流保护数据库
  4. 恢复缓存服务
  5. 预热缓存数据
  6. 恢复正常模式
```

## 容量规划

### 1. 资源评估

#### 计算资源需求
```yaml
微服务资源配置:
  gmc-gateway:
    cpu: 2核
    memory: 2GB
    replica: 2
  
  gmc-user:
    cpu: 2核
    memory: 4GB
    replica: 2
    
  gmc-achievement:
    cpu: 4核
    memory: 4GB
    replica: 3
    
  gmc-ai:
    cpu: 8核
    memory: 8GB
    replica: 2
```

#### 存储需求
```yaml
数据存储:
  MySQL: 500GB (预计年增长100GB)
  Redis: 32GB (内存缓存)
  Elasticsearch: 1TB (日志数据)
  MinIO: 2TB (文件存储)
  
日志存储:
  应用日志: 10GB/天
  审计日志: 5GB/天
  访问日志: 20GB/天
```

### 2. 扩容策略

#### 水平扩容
```bash
# 微服务扩容
docker-compose up -d --scale gmc-user=3
kubectl scale deployment gmc-user --replicas=3

# 数据库读写分离
# 配置MySQL主从复制
# 应用层读写分离配置
```

#### 垂直扩容
```bash
# 增加服务器资源
# CPU和内存升级
# 调整JVM堆大小
export JAVA_OPTS="-Xms4g -Xmx8g"
```

## 安全监控

### 1. 安全事件监控

```yaml
监控项目:
  - 异常登录行为
  - API调用频率异常
  - 敏感数据访问
  - 权限提升操作
  - 系统配置变更
  - 数据导出行为
```

### 2. 安全告警规则

```yaml
告警规则:
  - 5分钟内连续登录失败超过10次
  - 单个用户1小时内API调用超过10000次
  - 非工作时间管理员权限操作
  - 大量数据导出操作
  - 系统配置文件被修改
```

## 备份恢复

### 1. 备份策略

```yaml
数据库备份:
  频率: 每日全备份 + 实时binlog备份
  保留: 全备份保留30天，binlog保留7天
  存储: 本地+异地双备份

文件备份:
  频率: 每日增量备份
  保留: 30天
  范围: 配置文件、上传文件、日志文件
```

### 2. 恢复流程

```bash
# 数据库恢复
mysql -u root -p < backup_file.sql

# 时间点恢复
mysqlbinlog --start-datetime="2024-01-01 10:00:00" \
            --stop-datetime="2024-01-01 10:30:00" \
            mysql-bin.000001 | mysql -u root -p

# 文件恢复
tar -xzf backup_files.tar.gz -C /restore/path
```

## 运维自动化

### 1. 自动化部署

```yaml
CI/CD流程:
  1. 代码提交触发构建
  2. 自动化测试
  3. 构建Docker镜像
  4. 推送到镜像仓库
  5. 自动部署到测试环境
  6. 人工确认后部署到生产环境
  7. 健康检查和监控
```

### 2. 自动化运维

```bash
# 自动重启异常服务
#!/bin/bash
check_service() {
  if ! curl -f http://localhost:8081/actuator/health; then
    systemctl restart gmc-user
    sleep 30
    curl -f http://localhost:8081/actuator/health && echo "服务重启成功"
  fi
}

# 定时任务
0 */1 * * * /scripts/check_service.sh
```

## 联系方式

### 运维团队联系方式

| 角色 | 姓名 | 电话 | 邮箱 | 微信 |
|------|------|------|------|------|
| 运维负责人 | - | - | ops-lead@sygroup.com | - |
| 系统管理员 | - | - | sysadmin@sygroup.com | - |
| 数据库管理员 | - | - | dba@sygroup.com | - |
| 安全管理员 | - | - | security@sygroup.com | - |

### 紧急联系流程

1. **P0故障**: 直接电话联系运维负责人
2. **P1故障**: 微信群通知+电话确认
3. **P2/P3故障**: 微信群通知或邮件通知

---

*本手册版本: v1.0.0*  
*最后更新: 2024-01-01*  
*更新人员: GMC运维团队*