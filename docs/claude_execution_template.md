# Claude 专用执行模板：光明科学城科技成果转化平台两月交付方案

## 使用说明

本模板专为企业级AI项目的端到端实现设计，可直接在Claude、Cursor、Dify Workflow或自建大模型工作流中执行。适用于需要快速交付完整技术方案的复杂项目。

### 适用场景
- 政府/国企信息化项目投标
- 企业级平台快速交付
- AI+传统业务系统集成
- 多系统集成的复杂项目

### 执行方式
1. 将下方提示词完整复制到Claude对话框
2. 等待Claude输出完整方案（预计6000+字）
3. 根据需要深入展开各章节细节
4. 配合代码生成工具实现具体功能

---

## 🧠 Claude 专用任务提示词

### 【任务背景】

你是一位资深的系统架构师 + 技术总负责人，负责完全规划、设计并协助落地一个企业级信息化平台项目：

**项目名称**：光明科学城科技成果转化平台建设项目

**项目周期**：两个月（8周），要求在限定时间内实现从设计到交付上线的完整闭环

**平台目标**：围绕光明科学城重大科技基础设施，构建一个集"科技成果展示、需求发布、AI智能匹配、对接追踪、服务落地"于一体的智能成果转化平台，并完成与深业集团统一身份平台（SSO）与流程引擎（BPM）的集成。

### 【系统要求】

| 技术栈 | 具体要求 | 说明 |
|--------|----------|------|
| **前端框架** | Vue3 + Vite + Element Plus | 现代化前端技术栈 |
| **后端框架** | Spring Boot 3 + MyBatis Plus | 企业级Java开发框架 |
| **数据层** | MySQL + Redis + Elasticsearch | 关系型+缓存+搜索引擎 |
| **AI层** | 本地Ollama + Qwen3:32B模型 | 使用Embedding+语义检索+向量匹配 |
| **部署环境** | Docker Compose | 支持私有化部署 |
| **安全要求** | 符合三法合规 | 《网络安全法》《数据安全法》《个人信息保护法》 |
| **项目周期** | 两个月 | 设计、开发、测试、部署 |
| **交付要求** | 完整交付包 | 源码+Docker镜像+安装脚本+文档+培训+验收报告 |

### 【输出目标】

请你输出一个可直接执行的项目总体方案，必须覆盖以下九个核心部分：

#### 1️⃣ 项目总体设计
- **架构设计**：分层图、模块说明、技术栈选型理由
- **模块划分**：前端、后端、AI、集成、数据五大模块详细说明
- **核心业务流程**：成果发布、需求发布、AI匹配、撮合、流程审批完整链路
- **数据库逻辑结构设计**：核心表结构与关联关系（包含建表SQL示例）
- **AI模型设计**：Embedding方案、知识向量库、相似度计算逻辑
- **集团系统集成方案**：SSO/流程引擎接口适配层、认证机制

#### 2️⃣ 开发阶段计划（8周详细执行表）

请细化为8周周期的任务安排，包括：
- **每周主要目标与交付物**：明确的里程碑和可验收成果
- **并行团队划分**：前端组/后端组/AI组/集成组/测试组的具体分工
- **CI/CD流程**：代码审查与测试节奏
- **每周评审机制**：阶段验收节奏和风险控制点

#### 3️⃣ 功能模块详细设计

**前端功能模块**：
- 科技资源模块（成果展示、搜索、筛选）
- 需求中心模块（需求发布、管理、匹配）
- 生态机构模块（机构入驻、服务展示）
- 服务中心模块（在线咨询、专家对接）
- 技术经纪模块（经纪人管理、撮合记录）
- 活动中心模块（活动发布、报名管理）
- 资讯中心模块（新闻发布、政策解读）

**后台管理系统**：
- 数据看板（实时统计、可视化图表）
- 基础管理（用户、机构、权限管理）
- 内容管理（成果审核、需求审核）
- 系统配置（参数设置、流程配置）

#### 4️⃣ AI智能模块设计

**核心AI功能**：
- **文本语义理解**：基于Qwen3:32B的中文科技文本理解
- **智能匹配算法**：多维度特征融合的供需匹配
- **成果评估模型**：创新性、成熟度、应用潜力评估
- **个性化推荐**：基于用户行为的推荐系统

**技术实现方案**：
```python
# AI模块核心架构示例
class AIMatchingEngine:
    def __init__(self):
        self.ollama_client = OllamaClient("qwen3:32b")
        self.vector_db = MilvusClient()
        self.embedding_model = SentenceTransformer()
    
    def intelligent_match(self, requirement, achievements):
        # 1. 文本向量化
        req_embedding = self.get_embedding(requirement.description)
        
        # 2. 向量相似度检索
        similar_achievements = self.vector_db.search(req_embedding, top_k=50)
        
        # 3. 多维度评分
        scored_results = self.multi_dimension_scoring(
            requirement, similar_achievements
        )
        
        # 4. 排序和解释
        return self.rank_and_explain(scored_results)
```

#### 5️⃣ 数据库设计

**核心表结构设计**（提供建表SQL示例）：

```sql
-- 科技成果表
CREATE TABLE tech_achievements (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(500) NOT NULL COMMENT '成果名称',
    description TEXT COMMENT '成果描述',
    category_id BIGINT COMMENT '技术领域ID',
    maturity_level TINYINT COMMENT '成熟度等级(1-5)',
    institution_id BIGINT COMMENT '所属机构ID',
    creator_id BIGINT COMMENT '创建人ID',
    status TINYINT DEFAULT 1 COMMENT '状态(0:草稿,1:发布,2:下架)',
    embedding_vector JSON COMMENT '向量化表示',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category_id),
    INDEX idx_institution (institution_id),
    INDEX idx_status (status)
) COMMENT='科技成果表';

-- 技术需求表
CREATE TABLE tech_requirements (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(500) NOT NULL COMMENT '需求标题',
    description TEXT COMMENT '需求描述',
    category_id BIGINT COMMENT '技术领域ID',
    budget_min DECIMAL(15,2) COMMENT '预算下限',
    budget_max DECIMAL(15,2) COMMENT '预算上限',
    urgency_level TINYINT COMMENT '紧急程度(1-5)',
    company_id BIGINT COMMENT '发布企业ID',
    contact_person VARCHAR(100) COMMENT '联系人',
    status TINYINT DEFAULT 1 COMMENT '状态',
    embedding_vector JSON COMMENT '向量化表示',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT='技术需求表';

-- 匹配记录表
CREATE TABLE matching_records (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    requirement_id BIGINT NOT NULL COMMENT '需求ID',
    achievement_id BIGINT NOT NULL COMMENT '成果ID',
    match_score DECIMAL(5,3) COMMENT '匹配得分',
    match_reason TEXT COMMENT '匹配原因说明',
    status TINYINT DEFAULT 0 COMMENT '状态(0:系统推荐,1:用户关注,2:沟通中,3:达成合作)',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_requirement (requirement_id),
    INDEX idx_achievement (achievement_id),
    INDEX idx_score (match_score)
) COMMENT='匹配记录表';
```

#### 6️⃣ 集成方案设计

**深业集团SSO集成**：
```java
@Component
public class SYGroupSSOAdapter {
    
    @Autowired
    private RedisTemplate<String, Object> redisTemplate;
    
    public UserInfo authenticateUser(String token) {
        // 1. 验证token有效性
        if (!validateTokenWithSYGroup(token)) {
            throw new AuthenticationException("Token验证失败");
        }
        
        // 2. 获取用户信息
        UserInfo userInfo = getSYGroupUserInfo(token);
        
        // 3. 映射到平台角色
        List<PlatformRole> roles = mapSYGroupRolesToPlatform(userInfo.getRoles());
        userInfo.setPlatformRoles(roles);
        
        // 4. 缓存用户信息
        redisTemplate.opsForValue().set("user:" + token, userInfo, Duration.ofHours(2));
        
        return userInfo;
    }
}
```

#### 7️⃣ 交付与验收计划

**功能验收标准**：

| 模块 | 验收指标 | 具体标准 |
|------|----------|----------|
| 科技资源 | 成果展示完整性 | 支持图文、视频、PDF多媒体展示 |
| 智能匹配 | AI匹配准确率 | Top-10推荐准确率≥75% |
| 系统性能 | 响应时间 | 页面加载≤3秒，接口响应≤500ms |
| 并发能力 | 用户并发 | 支持1000+用户同时在线 |
| 数据同步 | 实时性 | 集团系统数据同步延迟≤5分钟 |

**文档交付清单**：
- [ ] 系统设计说明书（架构设计、数据库设计、接口设计）
- [ ] 接口文档（RESTful API完整文档）
- [ ] 部署说明书（环境要求、安装步骤、配置说明）
- [ ] 用户使用手册（操作指南、功能说明）
- [ ] 管理员手册（后台管理、数据维护）
- [ ] 运维手册（监控告警、故障处理、备份恢复）
- [ ] 培训材料（PPT、视频教程）
- [ ] 源代码（完整工程代码+注释）

#### 8️⃣ 运维与质保方案

**部署架构设计**：
```yaml
# docker-compose.yml 示例
version: '3.8'
services:
  nginx:
    image: nginx:alpine
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf
      - ./ssl:/etc/nginx/ssl
  
  frontend:
    image: gmc-frontend:latest
    ports:
      - "3000:3000"
    environment:
      - API_BASE_URL=http://backend:8080
  
  backend:
    image: gmc-backend:latest
    ports:
      - "8080:8080"
    environment:
      - SPRING_PROFILES_ACTIVE=prod
      - MYSQL_HOST=mysql
      - REDIS_HOST=redis
    depends_on:
      - mysql
      - redis
      - elasticsearch
  
  ollama:
    image: ollama/ollama:latest
    ports:
      - "11434:11434"
    volumes:
      - ollama_data:/root/.ollama
    environment:
      - OLLAMA_MODELS=qwen3:32b
  
  mysql:
    image: mysql:8.0
    environment:
      - MYSQL_ROOT_PASSWORD=your_password
      - MYSQL_DATABASE=gmc_platform
    volumes:
      - mysql_data:/var/lib/mysql
  
  redis:
    image: redis:alpine
    volumes:
      - redis_data:/data
  
  elasticsearch:
    image: elasticsearch:8.8.0
    environment:
      - discovery.type=single-node
      - xpack.security.enabled=false
    volumes:
      - es_data:/usr/share/elasticsearch/data

volumes:
  ollama_data:
  mysql_data:
  redis_data:
  es_data:
```

#### 9️⃣ 风险与应对策略

**八大关键风险及应对措施**：

| 风险等级 | 风险项 | 影响 | 应对策略 | 预案 |
|----------|--------|------|----------|------|
| 🔴高风险 | AI模型效果不达预期 | 影响核心功能 | 多模型备选+分阶段验证 | 降级为规则匹配 |
| 🔴高风险 | 集团系统接口对接失败 | 无法完成集成 | 提前技术验证+Mock接口 | 独立认证系统 |
| 🟡中风险 | 项目工期延误 | 无法按时交付 | 并行开发+敏捷管理 | 功能裁剪+分期交付 |
| 🟡中风险 | 性能不满足要求 | 用户体验差 | 性能测试+优化方案 | 硬件升级+架构调整 |
| 🟡中风险 | 数据安全合规问题 | 验收不通过 | 安全评估+合规审查 | 安全加固+第三方审计 |
| 🟢低风险 | 团队人员变动 | 影响开发进度 | 知识文档化+交叉培训 | 外部人员补充 |
| 🟢低风险 | 第三方依赖不可用 | 部分功能受影响 | 依赖版本锁定+备选方案 | 功能替代方案 |
| 🟢低风险 | 用户需求变更 | 增加开发工作量 | 需求变更管理流程 | 二期功能规划 |

### 【关键执行要求】

1. **输出标准**：
   - 采用正式企业方案语气（非聊天体）
   - 包含结构化目录、清晰章节编号
   - 方案可直接纳入"技术标书"使用
   - 内容深度满足国企/政府级项目评审标准
   - 方案输出不少于8000字

2. **技术要求**：
   - 所有AI模块必须明确基于本地Ollama + Qwen3:32B实现
   - 最终交付必须包含"全链条闭环"能力
   - 强调"两个月内高质量完成"的可执行路径

3. **交付要求**：
   - 提供可执行的代码示例
   - 包含详细的部署脚本
   - 完整的测试验收标准
   - 运维监控方案

### 【执行指令】

**请基于以上完整需求，输出《光明科学城科技成果转化平台两个月快速交付总体方案》。**

方案必须包含以下九个章节：
1. 项目目标与建设原则
2. 技术总体架构设计
3. 功能模块详细设计
4. AI智能引擎设计
5. 数据库与接口设计
6. 开发与交付计划（8周详细安排）
7. 测试与验收指标
8. 运维与安全方案
9. 风险控制与应急预案

**输出要求**：
- 正式投标方案体例
- 包含标题、章节编号、表格
- 提供项目里程碑时间线
- 包含技术架构图的文字描述
- 所有关键技术点都要有具体实现方案

---

## 执行建议与操作流程

### 第一阶段：方案生成（第1天）
1. **复制完整提示词**到Claude对话框
2. **等待Claude输出**完整的8000+字方案
3. **保存方案**到项目文档中
4. **评审方案**，确认技术路线和时间安排

### 第二阶段：方案细化（第2-3天）
1. **深化技术细节**：要求Claude展开每个模块的详细设计
2. **生成代码框架**：让Claude生成关键模块的代码骨架
3. **完善文档**：生成接口文档、数据库文档等
4. **制定开发规范**：代码规范、提交规范、测试规范

### 第三阶段：开发实施（第4-56天，8周）
1. **搭建开发环境**：根据方案搭建完整开发环境
2. **分模块开发**：按照8周计划并行开发各模块
3. **持续集成**：配置CI/CD流程，自动化测试部署
4. **定期评审**：每周评审进度，及时调整计划

### 第四阶段：测试部署（第57-60天）
1. **功能测试**：完整的功能测试和性能测试
2. **集成测试**：与集团系统的集成测试
3. **部署上线**：生产环境部署和验收
4. **培训交付**：用户培训和项目交付

---

## 配套工具链推荐

### 开发工具
- **IDE**: IntelliJ IDEA（后端）+ VS Code（前端）
- **版本控制**: Git + GitLab
- **项目管理**: Jira + Confluence
- **API测试**: Postman + Swagger

### 部署运维
- **容器化**: Docker + Docker Compose
- **CI/CD**: GitLab CI + Jenkins
- **监控告警**: Prometheus + Grafana + AlertManager
- **日志分析**: ELK Stack（Elasticsearch + Logstash + Kibana）

### AI模型服务
- **模型运行**: Ollama（本地部署Qwen3:32B）
- **向量数据库**: Milvus或Chroma
- **模型管理**: MLflow
- **API服务**: FastAPI（Python AI服务）

---

## 预期成果

使用本模板执行后，你将获得：

1. **完整的技术方案**（8000+字的专业投标文档）
2. **详细的实施计划**（8周的具体开发安排）
3. **可执行的架构设计**（包含代码示例和部署脚本）
4. **全面的风险控制**（8个关键风险的应对策略）
5. **标准的交付标准**（功能验收和质量指标）

这个方案可以直接用于：
- 政府/国企项目投标
- 企业内部项目立项
- 技术团队开发指导
- 项目管理和进度控制

**开始执行时间**：准备好后直接复制上方提示词到Claude即可开始！