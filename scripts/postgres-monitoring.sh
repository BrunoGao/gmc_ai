#!/bin/bash

# PostgreSQL 监控告警配置脚本
# 用于 GMC Platform 数据库监控系统

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# 日志函数
log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }
log_step() { echo -e "${BLUE}[STEP]${NC} $1"; }

# 配置变量
GRAFANA_ADMIN_PASSWORD=${GRAFANA_ADMIN_PASSWORD:-GMC@Monitor2024}
ALERT_EMAIL=${ALERT_EMAIL:-admin@gmc.com}
SLACK_WEBHOOK=${SLACK_WEBHOOK:-""}

# 创建监控配置目录
setup_monitoring_dirs() {
    log_step "创建监控配置目录..."
    
    local dirs=(
        "docker/config/grafana/dashboards"
        "docker/config/grafana/provisioning/dashboards"
        "docker/config/grafana/provisioning/datasources"
        "docker/config/grafana/provisioning/notifiers"
        "docker/config/prometheus/rules"
        "docker/config/alertmanager"
        "logs/monitoring"
    )
    
    for dir in "${dirs[@]}"; do
        mkdir -p "$dir"
        log_info "创建目录: $dir"
    done
}

# 配置 Prometheus 规则
create_prometheus_rules() {
    log_step "配置 Prometheus 告警规则..."
    
    cat > docker/config/prometheus/rules/postgres.yml << 'EOF'
groups:
  - name: postgresql
    rules:
      # PostgreSQL 服务可用性
      - alert: PostgreSQLDown
        expr: pg_up == 0
        for: 1m
        labels:
          severity: critical
        annotations:
          summary: "PostgreSQL 实例宕机"
          description: "PostgreSQL 实例 {{ $labels.instance }} 已经宕机超过1分钟"

      # 数据库连接数过高
      - alert: PostgreSQLTooManyConnections
        expr: sum by (instance) (pg_stat_activity_count) / pg_settings_max_connections * 100 > 80
        for: 2m
        labels:
          severity: warning
        annotations:
          summary: "PostgreSQL 连接数过高"
          description: "实例 {{ $labels.instance }} 连接数使用率超过80%: {{ $value }}%"

      # 慢查询告警
      - alert: PostgreSQLSlowQueries
        expr: rate(pg_stat_statements_mean_exec_time_seconds[5m]) > 1
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "PostgreSQL 存在慢查询"
          description: "实例 {{ $labels.instance }} 平均查询时间超过1秒"

      # 数据库大小增长过快
      - alert: PostgreSQLDatabaseSizeGrowth
        expr: increase(pg_database_size_bytes[1h]) > 1073741824
        for: 0m
        labels:
          severity: warning
        annotations:
          summary: "数据库大小增长过快"
          description: "数据库 {{ $labels.datname }} 在1小时内增长超过1GB"

      # 复制延迟告警
      - alert: PostgreSQLReplicationLag
        expr: pg_stat_replication_replay_lag > 300
        for: 1m
        labels:
          severity: warning
        annotations:
          summary: "PostgreSQL 复制延迟过高"
          description: "复制延迟 {{ $value }} 秒，超过5分钟阈值"

      # 死锁告警
      - alert: PostgreSQLDeadlocks
        expr: increase(pg_stat_database_deadlocks[1h]) > 5
        for: 0m
        labels:
          severity: warning
        annotations:
          summary: "PostgreSQL 死锁过多"
          description: "数据库 {{ $labels.datname }} 在1小时内发生 {{ $value }} 次死锁"

      # 缓存命中率低
      - alert: PostgreSQLLowCacheHitRatio
        expr: pg_stat_database_blks_hit / (pg_stat_database_blks_hit + pg_stat_database_blks_read) < 0.95
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "PostgreSQL 缓存命中率过低"
          description: "数据库 {{ $labels.datname }} 缓存命中率 {{ $value }}，低于95%"

  - name: pgbouncer
    rules:
      # PgBouncer 连接池满
      - alert: PgBouncerPoolFull
        expr: pgbouncer_pools_sv_used / pgbouncer_pools_sv_max > 0.9
        for: 2m
        labels:
          severity: warning
        annotations:
          summary: "PgBouncer 连接池使用率过高"
          description: "连接池 {{ $labels.pool }} 使用率超过90%"

      # PgBouncer 等待连接过多
      - alert: PgBouncerWaitingConnections
        expr: pgbouncer_pools_cl_waiting > 10
        for: 1m
        labels:
          severity: warning
        annotations:
          summary: "PgBouncer 等待连接过多"
          description: "连接池 {{ $labels.pool }} 有 {{ $value }} 个等待连接"

  - name: system
    rules:
      # 磁盘空间不足
      - alert: HighDiskUsage
        expr: (node_filesystem_size_bytes - node_filesystem_avail_bytes) / node_filesystem_size_bytes > 0.85
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "磁盘空间不足"
          description: "磁盘 {{ $labels.mountpoint }} 使用率超过85%"

      # 内存使用率过高
      - alert: HighMemoryUsage
        expr: (1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)) > 0.9
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "内存使用率过高"
          description: "内存使用率超过90%: {{ $value }}%"

EOF

    log_info "Prometheus 告警规则配置完成"
}

# 配置 Grafana 数据源
create_grafana_datasource() {
    log_step "配置 Grafana 数据源..."
    
    cat > docker/config/grafana/provisioning/datasources/prometheus.yml << 'EOF'
apiVersion: 1

datasources:
  - name: Prometheus
    type: prometheus
    access: proxy
    url: http://prometheus:9090
    isDefault: true
    editable: true
    jsonData:
      timeInterval: "5s"
      queryTimeout: "60s"

  - name: PostgreSQL
    type: postgres
    access: proxy
    url: gmc-postgres-primary:5432
    database: gmc_platform
    user: monitor_user
    secureJsonData:
      password: monitor@2024
    jsonData:
      sslmode: disable
      maxOpenConns: 10
      maxIdleConns: 2
      connMaxLifetime: 14400
EOF

    log_info "Grafana 数据源配置完成"
}

# 创建 PostgreSQL 仪表板
create_postgres_dashboard() {
    log_step "创建 PostgreSQL 监控仪表板..."
    
    cat > docker/config/grafana/dashboards/postgres-overview.json << 'EOF'
{
  "dashboard": {
    "id": null,
    "title": "PostgreSQL 概览",
    "tags": ["postgresql", "database"],
    "timezone": "browser",
    "panels": [
      {
        "id": 1,
        "title": "数据库状态",
        "type": "stat",
        "targets": [
          {
            "expr": "pg_up",
            "legendFormat": "{{ instance }}"
          }
        ],
        "fieldConfig": {
          "defaults": {
            "color": {
              "mode": "thresholds"
            },
            "thresholds": {
              "steps": [
                {"color": "red", "value": 0},
                {"color": "green", "value": 1}
              ]
            }
          }
        },
        "gridPos": {"h": 8, "w": 12, "x": 0, "y": 0}
      },
      {
        "id": 2,
        "title": "连接数",
        "type": "graph",
        "targets": [
          {
            "expr": "pg_stat_activity_count",
            "legendFormat": "当前连接"
          },
          {
            "expr": "pg_settings_max_connections",
            "legendFormat": "最大连接"
          }
        ],
        "gridPos": {"h": 8, "w": 12, "x": 12, "y": 0}
      },
      {
        "id": 3,
        "title": "查询性能",
        "type": "graph",
        "targets": [
          {
            "expr": "rate(pg_stat_statements_calls[5m])",
            "legendFormat": "QPS"
          },
          {
            "expr": "pg_stat_statements_mean_exec_time_seconds",
            "legendFormat": "平均执行时间"
          }
        ],
        "gridPos": {"h": 8, "w": 24, "x": 0, "y": 8}
      },
      {
        "id": 4,
        "title": "数据库大小",
        "type": "graph",
        "targets": [
          {
            "expr": "pg_database_size_bytes",
            "legendFormat": "{{ datname }}"
          }
        ],
        "gridPos": {"h": 8, "w": 12, "x": 0, "y": 16}
      },
      {
        "id": 5,
        "title": "缓存命中率",
        "type": "graph",
        "targets": [
          {
            "expr": "pg_stat_database_blks_hit / (pg_stat_database_blks_hit + pg_stat_database_blks_read)",
            "legendFormat": "{{ datname }}"
          }
        ],
        "gridPos": {"h": 8, "w": 12, "x": 12, "y": 16}
      }
    ],
    "time": {
      "from": "now-1h",
      "to": "now"
    },
    "refresh": "30s"
  }
}
EOF

    # 创建仪表板配置
    cat > docker/config/grafana/provisioning/dashboards/dashboards.yml << 'EOF'
apiVersion: 1

providers:
  - name: 'default'
    orgId: 1
    folder: ''
    type: file
    disableDeletion: false
    updateIntervalSeconds: 10
    allowUiUpdates: true
    options:
      path: /var/lib/grafana/dashboards
EOF

    log_info "PostgreSQL 仪表板创建完成"
}

# 配置告警通知
create_alertmanager_config() {
    log_step "配置 AlertManager 告警通知..."
    
    cat > docker/config/alertmanager/alertmanager.yml << EOF
global:
  smtp_smarthost: 'localhost:587'
  smtp_from: 'alert@gmc.com'
  smtp_auth_username: 'alert@gmc.com'
  smtp_auth_password: 'your-smtp-password'

route:
  group_by: ['alertname']
  group_wait: 10s
  group_interval: 10s
  repeat_interval: 1h
  receiver: 'web.hook'
  routes:
    - match:
        severity: critical
      receiver: critical-alerts
    - match:
        severity: warning
      receiver: warning-alerts

receivers:
  - name: 'web.hook'
    webhook_configs:
      - url: 'http://localhost:5001/'

  - name: 'critical-alerts'
    email_configs:
      - to: '$ALERT_EMAIL'
        subject: '[CRITICAL] GMC PostgreSQL 告警'
        body: |
          告警详情:
          {{ range .Alerts }}
          告警名称: {{ .Annotations.summary }}
          告警描述: {{ .Annotations.description }}
          告警时间: {{ .StartsAt }}
          {{ end }}
    webhook_configs:
      - url: '$SLACK_WEBHOOK'
        send_resolved: true

  - name: 'warning-alerts'
    email_configs:
      - to: '$ALERT_EMAIL'
        subject: '[WARNING] GMC PostgreSQL 告警'
        body: |
          告警详情:
          {{ range .Alerts }}
          告警名称: {{ .Annotations.summary }}
          告警描述: {{ .Annotations.description }}
          告警时间: {{ .StartsAt }}
          {{ end }}

inhibit_rules:
  - source_match:
      severity: 'critical'
    target_match:
      severity: 'warning'
    equal: ['alertname', 'instance']
EOF

    log_info "AlertManager 配置完成"
}

# 创建监控服务启动脚本
create_monitoring_docker_compose() {
    log_step "创建监控服务 Docker Compose 配置..."
    
    cat > docker/docker-compose.monitoring.yml << 'EOF'
version: '3.8'

services:
  prometheus:
    image: prom/prometheus:v2.48.0
    container_name: gmc-prometheus
    restart: unless-stopped
    ports:
      - "9090:9090"
    volumes:
      - ./config/prometheus:/etc/prometheus
      - prometheus_data:/prometheus
    command:
      - '--config.file=/etc/prometheus/prometheus.yml'
      - '--storage.tsdb.path=/prometheus'
      - '--web.console.libraries=/etc/prometheus/console_libraries'
      - '--web.console.templates=/etc/prometheus/consoles'
      - '--storage.tsdb.retention.time=30d'
      - '--web.enable-lifecycle'
    networks:
      - gmc-network
    depends_on:
      - postgres-exporter

  grafana:
    image: grafana/grafana:10.2.2
    container_name: gmc-grafana
    restart: unless-stopped
    ports:
      - "3000:3000"
    environment:
      - GF_SECURITY_ADMIN_PASSWORD=${GRAFANA_ADMIN_PASSWORD:-GMC@Monitor2024}
      - GF_USERS_ALLOW_SIGN_UP=false
      - GF_INSTALL_PLUGINS=grafana-clock-panel,grafana-simple-json-datasource
    volumes:
      - grafana_data:/var/lib/grafana
      - ./config/grafana/provisioning:/etc/grafana/provisioning
      - ./config/grafana/dashboards:/var/lib/grafana/dashboards
    networks:
      - gmc-network
    depends_on:
      - prometheus

  alertmanager:
    image: prom/alertmanager:v0.26.0
    container_name: gmc-alertmanager
    restart: unless-stopped
    ports:
      - "9093:9093"
    volumes:
      - ./config/alertmanager:/etc/alertmanager
      - alertmanager_data:/alertmanager
    command:
      - '--config.file=/etc/alertmanager/alertmanager.yml'
      - '--storage.path=/alertmanager'
    networks:
      - gmc-network

  node-exporter:
    image: prom/node-exporter:v1.7.0
    container_name: gmc-node-exporter
    restart: unless-stopped
    ports:
      - "9100:9100"
    volumes:
      - /proc:/host/proc:ro
      - /sys:/host/sys:ro
      - /:/rootfs:ro
    command:
      - '--path.procfs=/host/proc'
      - '--path.rootfs=/rootfs'
      - '--path.sysfs=/host/sys'
      - '--collector.filesystem.mount-points-exclude=^/(sys|proc|dev|host|etc)($$|/)'
    networks:
      - gmc-network

volumes:
  prometheus_data:
  grafana_data:
  alertmanager_data:

networks:
  gmc-network:
    external: true
EOF

    log_info "监控服务 Docker Compose 配置完成"
}

# 更新 Prometheus 配置
update_prometheus_config() {
    log_step "更新 Prometheus 配置..."
    
    cat > docker/config/prometheus/prometheus.yml << 'EOF'
global:
  scrape_interval: 15s
  evaluation_interval: 15s

rule_files:
  - "/etc/prometheus/rules/*.yml"

alerting:
  alertmanagers:
    - static_configs:
        - targets:
          - alertmanager:9093

scrape_configs:
  - job_name: 'prometheus'
    static_configs:
      - targets: ['localhost:9090']

  - job_name: 'postgres-exporter'
    static_configs:
      - targets: ['postgres-exporter:9187']
    scrape_interval: 30s

  - job_name: 'pgbouncer-exporter'
    static_configs:
      - targets: ['pgbouncer-exporter:9127']
    scrape_interval: 30s

  - job_name: 'node-exporter'
    static_configs:
      - targets: ['node-exporter:9100']
    scrape_interval: 30s

  - job_name: 'spring-boot-apps'
    scrape_configs:
      - targets: 
          - 'gateway-service:8080'
          - 'user-service:8081'
          - 'achievement-service:8082'
          - 'requirement-service:8083'
          - 'matching-service:8084'
          - 'ai-service:8085'
    scrape_interval: 30s
    metrics_path: '/actuator/prometheus'
EOF

    log_info "Prometheus 配置更新完成"
}

# 启动监控服务
start_monitoring() {
    log_step "启动监控服务..."
    
    cd docker
    
    # 确保网络存在
    docker network create gmc-network 2>/dev/null || true
    
    # 启动监控服务
    docker-compose -f docker-compose.monitoring.yml up -d
    
    cd ..
    
    # 等待服务启动
    log_info "等待监控服务启动..."
    sleep 30
    
    # 检查服务状态
    local services=("gmc-prometheus:9090" "gmc-grafana:3000" "gmc-alertmanager:9093")
    
    for service in "${services[@]}"; do
        local name=${service%:*}
        local port=${service#*:}
        
        if curl -f http://localhost:$port/api/v1/status/buildinfo > /dev/null 2>&1 || \
           curl -f http://localhost:$port > /dev/null 2>&1; then
            log_info "$name 启动成功"
        else
            log_warn "$name 可能未正常启动"
        fi
    done
}

# 健康检查
monitoring_health_check() {
    log_step "监控系统健康检查..."
    
    local checks_passed=0
    local total_checks=4
    
    # 1. Prometheus 健康检查
    if curl -f http://localhost:9090/-/healthy > /dev/null 2>&1; then
        log_info "✓ Prometheus 运行正常"
        checks_passed=$((checks_passed + 1))
    else
        log_error "✗ Prometheus 健康检查失败"
    fi
    
    # 2. Grafana 健康检查
    if curl -f http://localhost:3000/api/health > /dev/null 2>&1; then
        log_info "✓ Grafana 运行正常"
        checks_passed=$((checks_passed + 1))
    else
        log_error "✗ Grafana 健康检查失败"
    fi
    
    # 3. AlertManager 健康检查
    if curl -f http://localhost:9093/-/healthy > /dev/null 2>&1; then
        log_info "✓ AlertManager 运行正常"
        checks_passed=$((checks_passed + 1))
    else
        log_error "✗ AlertManager 健康检查失败"
    fi
    
    # 4. 检查 PostgreSQL 指标收集
    local postgres_metrics=$(curl -s http://localhost:9187/metrics | grep -c "pg_" || echo 0)
    if [ $postgres_metrics -gt 10 ]; then
        log_info "✓ PostgreSQL 指标收集正常 ($postgres_metrics 个指标)"
        checks_passed=$((checks_passed + 1))
    else
        log_error "✗ PostgreSQL 指标收集异常"
    fi
    
    echo
    log_step "监控系统健康检查结果: $checks_passed/$total_checks"
    
    if [ $checks_passed -eq $total_checks ]; then
        log_info "监控系统部署成功！"
        return 0
    else
        log_error "监控系统部署存在问题，请检查日志"
        return 1
    fi
}

# 显示监控访问信息
show_monitoring_info() {
    log_step "监控系统访问信息"
    
    echo
    echo -e "${GREEN}=== 监控服务访问地址 ===${NC}"
    echo -e "Prometheus: ${BLUE}http://localhost:9090${NC}"
    echo -e "Grafana: ${BLUE}http://localhost:3000${NC} (admin / $GRAFANA_ADMIN_PASSWORD)"
    echo -e "AlertManager: ${BLUE}http://localhost:9093${NC}"
    
    echo
    echo -e "${GREEN}=== 指标收集地址 ===${NC}"
    echo -e "PostgreSQL Metrics: ${BLUE}http://localhost:9187/metrics${NC}"
    echo -e "PgBouncer Metrics: ${BLUE}http://localhost:9127/metrics${NC}"
    echo -e "Node Metrics: ${BLUE}http://localhost:9100/metrics${NC}"
    
    echo
    echo -e "${GREEN}=== 常用操作 ===${NC}"
    echo "1. 查看 Grafana 仪表板："
    echo "   - 访问 http://localhost:3000"
    echo "   - 用户名: admin"
    echo "   - 密码: $GRAFANA_ADMIN_PASSWORD"
    echo
    echo "2. 查看告警规则："
    echo "   - 访问 http://localhost:9090/alerts"
    echo
    echo "3. 配置告警通知："
    echo "   - 编辑 docker/config/alertmanager/alertmanager.yml"
    echo "   - 重启 AlertManager: docker restart gmc-alertmanager"
}

# 主函数
main() {
    echo -e "${BLUE}"
    echo "=========================================="
    echo "  PostgreSQL 监控系统配置工具"
    echo "  GMC Platform Monitoring Setup"
    echo "=========================================="
    echo -e "${NC}"
    
    case "${1:-}" in
        "setup"|"install")
            setup_monitoring_dirs
            create_prometheus_rules
            create_grafana_datasource
            create_postgres_dashboard
            create_alertmanager_config
            create_monitoring_docker_compose
            update_prometheus_config
            log_info "监控系统配置完成，使用 'start' 命令启动服务"
            ;;
            
        "start")
            start_monitoring
            sleep 10
            if monitoring_health_check; then
                show_monitoring_info
            fi
            ;;
            
        "check"|"health")
            monitoring_health_check
            ;;
            
        "stop")
            log_step "停止监控服务..."
            cd docker
            docker-compose -f docker-compose.monitoring.yml down
            cd ..
            log_info "监控服务已停止"
            ;;
            
        "restart")
            $0 stop
            sleep 5
            $0 start
            ;;
            
        "info")
            show_monitoring_info
            ;;
            
        "help"|*)
            echo "PostgreSQL 监控系统配置工具"
            echo ""
            echo "用法: $0 [命令]"
            echo ""
            echo "命令:"
            echo "  setup     - 初始化监控配置文件"
            echo "  start     - 启动监控服务"
            echo "  stop      - 停止监控服务"
            echo "  restart   - 重启监控服务"
            echo "  check     - 健康检查"
            echo "  info      - 显示访问信息"
            echo "  help      - 显示帮助"
            echo ""
            echo "环境变量:"
            echo "  GRAFANA_ADMIN_PASSWORD - Grafana 管理员密码 (默认: GMC@Monitor2024)"
            echo "  ALERT_EMAIL           - 告警邮箱地址 (默认: admin@gmc.com)"
            echo "  SLACK_WEBHOOK         - Slack Webhook URL (可选)"
            echo ""
            echo "示例:"
            echo "  $0 setup              # 初始化配置"
            echo "  $0 start              # 启动服务"
            echo "  $0 check              # 健康检查"
            ;;
    esac
}

# 执行主函数
main "$@"