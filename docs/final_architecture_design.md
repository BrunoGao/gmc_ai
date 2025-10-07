# 光明科学城科技成果转化平台最终架构设计方案

## 前言

基于对项目需求的深入分析，结合深业集团的技术环境和4个月的建设周期要求，制定本架构设计方案。本方案采用现代化的微服务架构，集成AI智能引擎，确保平台的技术先进性、功能完整性和交付可行性。

---

## 第一章：总体架构设计

### 1.1 架构设计原则

**核心设计理念**：
- **快速交付**：采用成熟技术栈，避免过度工程化
- **智能驱动**：AI技术深度融合业务流程
- **安全可靠**：满足企业级安全和合规要求
- **可扩展性**：支持后续功能扩展和性能扩展

**技术选型策略**：
- 前端：Vue3生态 - 现代化、高性能、生态完善
- 后端：Spring Boot3 - 企业级、稳定可靠、开发效率高
- AI引擎：本地化部署 - 数据安全、响应快速、成本可控
- 部署：容器化 - 环境一致性、快速部署、易维护

### 1.2 系统分层架构

```
┌─────────────────────────────────────────────────────────────┐
│                     用户访问层                               │
│     Web浏览器 | 移动端H5 | 管理后台                         │
└─────────────────────┬───────────────────────────────────────┘
                     │ HTTPS/WSS
┌─────────────────────┴───────────────────────────────────────┐
│                   前端应用层                                 │
│  ┌─────────────────┬─────────────────┬─────────────────────┐│
│  │     门户网站     │    用户中心      │     管理后台         ││
│  │  Vue3+Element   │  Vue3+Element   │   Vue3+Element      ││
│  │     Plus        │     Plus        │      Plus           ││
│  └─────────────────┴─────────────────┴─────────────────────┘│
└─────────────────────┬───────────────────────────────────────┘
                     │ RESTful API
┌─────────────────────┴───────────────────────────────────────┐
│                   API网关层                                  │
│  ┌─────────────────────────────────────────────────────────┐│
│  │     Spring Cloud Gateway                                ││
│  │   统一鉴权 | 请求路由 | 限流熔断 | 日志审计                ││
│  └─────────────────────────────────────────────────────────┘│
└─────────────────────┬───────────────────────────────────────┘
                     │ 服务调用
┌─────────────────────┴───────────────────────────────────────┐
│                   业务服务层                                 │
│ ┌─────────────┬─────────────┬─────────────┬───────────────┐ │
│ │  成果管理    │  需求管理    │  智能匹配    │    用户管理    │ │
│ │   服务      │    服务      │    服务      │     服务      │ │
│ └─────────────┴─────────────┴─────────────┴───────────────┘ │
│ ┌─────────────┬─────────────┬─────────────┬───────────────┐ │
│ │  机构管理    │  活动管理    │  资讯管理    │   集成适配     │ │
│ │   服务      │    服务      │    服务      │    服务       │ │
│ └─────────────┴─────────────┴─────────────┴───────────────┘ │
└─────────────────────┬───────────────────────────────────────┘
                     │
┌─────────────────────┴───────────────────────────────────────┐
│                  AI智能引擎层                                │
│ ┌─────────────┬─────────────┬─────────────────────────────┐ │
│ │   Ollama    │   向量      │      AI推理服务              │ │
│ │ Qwen3:32B   │  数据库     │  语义分析|智能匹配|推荐       │ │
│ │   模型      │  Milvus     │     FastAPI + Python        │ │
│ └─────────────┴─────────────┴─────────────────────────────┘ │
└─────────────────────┬───────────────────────────────────────┘
                     │
┌─────────────────────┴───────────────────────────────────────┐
│                   数据存储层                                 │
│ ┌─────────┬─────────┬─────────┬─────────┬─────────────────┐ │
│ │  MySQL  │  Redis  │   ES    │  MinIO  │   深业集团系统   │ │
│ │ 主从库   │缓存+队列 │全文检索  │对象存储  │   SSO + BPM    │ │
│ └─────────┴─────────┴─────────┴─────────┴─────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

### 1.3 核心技术栈

| 层级 | 技术组件 | 版本 | 选型理由 |
|------|----------|------|----------|
| 前端框架 | Vue 3.4+ | 最新稳定版 | 组合式API，性能优秀，生态完善 |
| UI组件库 | Element Plus | 2.8+ | 企业级组件库，功能完整 |
| 构建工具 | Vite | 5.0+ | 快速构建，热更新，生产优化 |
| 后端框架 | Spring Boot | 3.2+ | 企业级Java框架，生态成熟 |
| 数据访问 | MyBatis Plus | 3.5+ | 简化CRUD操作，提高开发效率 |
| 数据库 | MySQL | 8.0+ | 关系型数据库，ACID特性 |
| 缓存 | Redis | 7.2+ | 高性能缓存，支持多种数据结构 |
| 搜索引擎 | Elasticsearch | 8.8+ | 全文检索，实时搜索 |
| AI模型 | Qwen3:32B | 最新版 | 中文优化，本地部署 |
| 模型服务 | Ollama | 最新版 | 简化模型部署和管理 |
| 向量数据库 | Milvus | 2.3+ | 高性能向量检索 |
| 容器化 | Docker | 24.0+ | 应用容器化部署 |
| 编排工具 | Docker Compose | 2.20+ | 多服务编排 |

---

## 第二章：业务功能架构

### 2.1 功能模块划分

#### 2.1.1 前台功能模块

**1. 科技资源模块**
- **成果展示**：多维度展示科技成果信息
- **智能搜索**：基于ES的全文检索 + AI语义搜索
- **分类浏览**：按技术领域、行业、成熟度分类
- **详情查看**：成果详细信息、附件下载、联系方式

**2. 需求中心模块**
- **需求发布**：企业用户发布技术需求
- **需求管理**：需求状态跟踪、修改、下架
- **智能匹配**：AI驱动的需求-成果匹配
- **撮合跟踪**：撮合进度、沟通记录、结果反馈

**3. 生态机构模块**
- **机构入驻**：科研院所、企业、服务机构入驻
- **机构展示**：机构信息、能力介绍、成功案例
- **专家库**：专家信息、专业领域、联系方式
- **服务目录**：技术服务、咨询服务、评估服务

**4. 活动中心模块**
- **活动发布**：技术路演、对接会、培训活动
- **在线报名**：活动报名、签到、反馈
- **直播互动**：在线直播、实时互动、录像回放
- **活动管理**：活动统计、效果评估

**5. 资讯中心模块**
- **政策发布**：最新政策解读、申报指南
- **行业资讯**：技术动态、市场分析、案例分享
- **成功案例**：转化成功案例、经验分享
- **知识库**：技术文档、操作指南、FAQ

#### 2.1.2 后台管理模块

**1. 数据看板**
- **实时统计**：平台运营数据、用户活跃度、撮合成功率
- **可视化图表**：趋势分析、地域分布、行业热度
- **报表导出**：定期报表、自定义报表、数据导出

**2. 内容管理**
- **成果审核**：成果信息审核、状态管理、批量操作
- **需求审核**：需求信息审核、合规检查、风险评估
- **资讯管理**：新闻发布、编辑审核、发布计划

**3. 用户管理**
- **用户注册**：用户注册审核、身份验证
- **权限管理**：角色分配、权限控制、访问授权
- **机构管理**：机构认证、信息维护、状态管理

**4. 系统配置**
- **参数设置**：系统参数、业务规则、算法参数
- **流程配置**：审核流程、通知规则、自动化任务
- **集成配置**：第三方接口、SSO配置、API管理

### 2.2 用户角色体系

| 角色类型 | 权限范围 | 主要功能 |
|----------|----------|----------|
| **超级管理员** | 全平台管理 | 系统配置、用户管理、数据统计 |
| **内容管理员** | 内容审核管理 | 成果审核、需求审核、资讯管理 |
| **技术经纪人** | 撮合服务管理 | 撮合跟踪、专家对接、服务记录 |
| **机构管理员** | 机构内容管理 | 成果发布、专家管理、机构信息 |
| **企业用户** | 需求发布浏览 | 需求发布、成果浏览、专家咨询 |
| **科研用户** | 成果发布浏览 | 成果发布、需求浏览、技术交流 |
| **普通访客** | 公开信息浏览 | 成果浏览、资讯查看、活动参与 |

---

## 第三章：AI智能引擎设计

### 3.1 AI架构设计

#### 3.1.1 AI服务架构

```
┌─────────────────────────────────────────────────────────────┐
│                    AI服务调用层                              │
│        业务服务 → AI Gateway → 负载均衡 → AI服务实例         │
└─────────────────────┬───────────────────────────────────────┘
                     │
┌─────────────────────┴───────────────────────────────────────┐
│                   AI核心服务层                               │
│ ┌─────────────────┬─────────────────┬─────────────────────┐ │
│ │   语义分析服务   │   智能匹配服务   │   推荐系统服务       │ │
│ │  文本理解+实体   │  多维度匹配算法  │  个性化推荐算法      │ │
│ │  识别+情感分析   │  评分+排序      │  协同过滤+内容推荐   │ │
│ └─────────────────┴─────────────────┴─────────────────────┘ │
└─────────────────────┬───────────────────────────────────────┘
                     │
┌─────────────────────┴───────────────────────────────────────┐
│                   AI模型推理层                               │
│ ┌─────────────────┬─────────────────┬─────────────────────┐ │
│ │     Ollama      │    向量计算      │    规则引擎          │ │
│ │   Qwen3:32B     │   Embedding     │   业务规则+权重      │ │
│ │   文本生成       │   相似度计算     │   阈值+过滤条件      │ │
│ └─────────────────┴─────────────────┴─────────────────────┘ │
└─────────────────────┬───────────────────────────────────────┘
                     │
┌─────────────────────┴───────────────────────────────────────┐
│                   数据存储层                                 │
│ ┌─────────────────┬─────────────────┬─────────────────────┐ │
│ │   向量数据库     │    缓存层        │   模型存储          │ │
│ │    Milvus      │     Redis       │   模型文件+配置      │ │
│ │   向量索引      │   热点数据       │   版本管理          │ │
│ └─────────────────┴─────────────────┴─────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

#### 3.1.2 核心AI功能

**1. 智能文本分析**
```python
class TextAnalysisService:
    def __init__(self):
        self.ollama_client = OllamaClient("qwen3:32b")
        self.nlp_pipeline = self.initialize_nlp()
    
    def analyze_text(self, text):
        """综合文本分析"""
        return {
            'entities': self.extract_entities(text),      # 实体识别
            'keywords': self.extract_keywords(text),      # 关键词提取
            'categories': self.classify_text(text),       # 文本分类
            'embedding': self.generate_embedding(text),   # 向量嵌入
            'summary': self.generate_summary(text)        # 文本摘要
        }
    
    def extract_entities(self, text):
        """科技领域实体识别"""
        prompt = f"""
        请从以下科技成果描述中识别关键实体：
        - 技术名称
        - 应用领域
        - 技术指标
        - 研发机构
        
        文本：{text}
        
        请以JSON格式返回结果。
        """
        return self.ollama_client.generate(prompt)
```

**2. 智能匹配算法**
```python
class IntelligentMatchingService:
    def __init__(self):
        self.vector_db = MilvusClient()
        self.similarity_threshold = 0.7
        
    def match_requirements_to_achievements(self, requirement):
        """需求-成果智能匹配"""
        # 1. 生成需求向量
        req_vector = self.generate_embedding(requirement.description)
        
        # 2. 向量检索候选成果
        candidates = self.vector_db.search(
            collection="achievements", 
            vector=req_vector, 
            top_k=100
        )
        
        # 3. 多维度评分
        scored_results = []
        for candidate in candidates:
            score = self.calculate_comprehensive_score(
                requirement, candidate
            )
            scored_results.append({
                'achievement': candidate,
                'similarity_score': score['similarity'],
                'business_score': score['business'],
                'final_score': score['final'],
                'match_reason': score['reason']
            })
        
        # 4. 排序和筛选
        return sorted(
            scored_results, 
            key=lambda x: x['final_score'], 
            reverse=True
        )[:20]
    
    def calculate_comprehensive_score(self, requirement, achievement):
        """综合评分算法"""
        # 语义相似度 (40%)
        semantic_score = self.cosine_similarity(
            requirement.embedding, achievement.embedding
        )
        
        # 技术匹配度 (25%)
        tech_score = self.calculate_tech_match(
            requirement.tech_fields, achievement.tech_fields
        )
        
        # 成熟度匹配 (15%)
        maturity_score = self.calculate_maturity_match(
            requirement.expected_maturity, achievement.maturity_level
        )
        
        # 预算匹配度 (10%)
        budget_score = self.calculate_budget_match(
            requirement.budget_range, achievement.investment_need
        )
        
        # 地域匹配度 (5%)
        location_score = self.calculate_location_match(
            requirement.preferred_location, achievement.location
        )
        
        # 时效性 (5%)
        recency_score = self.calculate_recency_score(
            achievement.created_at
        )
        
        # 综合计算
        final_score = (
            semantic_score * 0.4 +
            tech_score * 0.25 +
            maturity_score * 0.15 +
            budget_score * 0.1 +
            location_score * 0.05 +
            recency_score * 0.05
        )
        
        return {
            'similarity': semantic_score,
            'business': (tech_score + maturity_score + budget_score) / 3,
            'final': final_score,
            'reason': self.generate_match_reason(
                semantic_score, tech_score, maturity_score
            )
        }
```

**3. 个性化推荐系统**
```python
class RecommendationService:
    def __init__(self):
        self.collaborative_filter = CollaborativeFilter()
        self.content_filter = ContentBasedFilter()
        
    def generate_recommendations(self, user_id, context):
        """生成个性化推荐"""
        # 1. 用户行为分析
        user_profile = self.analyze_user_behavior(user_id)
        
        # 2. 协同过滤推荐
        collab_recs = self.collaborative_filter.recommend(
            user_id, limit=50
        )
        
        # 3. 内容推荐
        content_recs = self.content_filter.recommend(
            user_profile, context, limit=50
        )
        
        # 4. 混合推荐
        hybrid_recs = self.hybrid_recommend(
            collab_recs, content_recs, user_profile
        )
        
        # 5. 多样性优化
        final_recs = self.diversify_recommendations(hybrid_recs)
        
        return final_recs
```

### 3.2 模型部署方案

#### 3.2.1 Ollama部署配置

```yaml
# docker-compose-ai.yml
version: '3.8'

services:
  ollama:
    image: ollama/ollama:latest
    container_name: gmc-ollama
    ports:
      - "11434:11434"
    volumes:
      - ollama_models:/root/.ollama
      - ./ai/models:/app/models
    environment:
      - OLLAMA_HOST=0.0.0.0
      - OLLAMA_ORIGINS=*
      - OLLAMA_NUM_PARALLEL=4
      - OLLAMA_MAX_LOADED_MODELS=2
      - OLLAMA_FLASH_ATTENTION=1
    deploy:
      resources:
        limits:
          memory: 16G
        reservations:
          devices:
            - driver: nvidia
              count: all
              capabilities: [gpu]
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:11434/api/tags"]
      interval: 30s
      timeout: 10s
      retries: 3

  ai-service:
    build: ./ai-service
    container_name: gmc-ai-service
    ports:
      - "8090:8090"
    environment:
      - OLLAMA_BASE_URL=http://ollama:11434
      - MILVUS_HOST=milvus
      - REDIS_URL=redis://redis:6379/1
      - MYSQL_URL=mysql://mysql:3306/gmc_ai
    depends_on:
      - ollama
      - milvus
      - redis
    volumes:
      - ./ai-service/app:/app
      - ./logs/ai:/app/logs
    restart: unless-stopped

  milvus:
    image: milvusdb/milvus:v2.3.0
    container_name: gmc-milvus
    ports:
      - "19530:19530"
      - "9091:9091"
    environment:
      - ETCD_ENDPOINTS=etcd:2379
      - MINIO_ADDRESS=minio:9000
      - MINIO_ACCESS_KEY=${MINIO_ACCESS_KEY}
      - MINIO_SECRET_KEY=${MINIO_SECRET_KEY}
    volumes:
      - milvus_data:/var/lib/milvus
      - ./milvus/milvus.yaml:/milvus/configs/milvus.yaml
    depends_on:
      - etcd
      - minio
    restart: unless-stopped

volumes:
  ollama_models:
  milvus_data:
```

#### 3.2.2 AI服务接口设计

```python
# ai-service/app/main.py
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List, Optional
import ollama
from services.embedding_service import EmbeddingService
from services.matching_service import MatchingService
from services.recommendation_service import RecommendationService

app = FastAPI(title="GMC AI Service", version="1.0.0")

# 初始化服务
embedding_service = EmbeddingService()
matching_service = MatchingService()
recommendation_service = RecommendationService()

class TextAnalysisRequest(BaseModel):
    text: str
    analysis_type: str = "comprehensive"

class MatchingRequest(BaseModel):
    requirement_id: int
    requirement_text: str
    filters: Optional[dict] = {}
    top_k: int = 20

@app.post("/api/ai/analyze-text")
async def analyze_text(request: TextAnalysisRequest):
    """文本综合分析接口"""
    try:
        result = await embedding_service.analyze_text(
            request.text, request.analysis_type
        )
        return {"success": True, "data": result}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/api/ai/intelligent-match")
async def intelligent_match(request: MatchingRequest):
    """智能匹配接口"""
    try:
        matches = await matching_service.find_matches(
            requirement_id=request.requirement_id,
            requirement_text=request.requirement_text,
            filters=request.filters,
            top_k=request.top_k
        )
        return {"success": True, "data": matches}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/ai/recommendations/{user_id}")
async def get_recommendations(user_id: int, context: str = "general"):
    """个性化推荐接口"""
    try:
        recommendations = await recommendation_service.get_user_recommendations(
            user_id=user_id,
            context=context
        )
        return {"success": True, "data": recommendations}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8090)
```

---

## 第四章：数据库设计

### 4.1 数据库架构

#### 4.1.1 数据库分层设计

```
┌─────────────────────────────────────────────────────────────┐
│                    应用数据层                                │
│  ┌─────────────────┬─────────────────┬─────────────────────┐│
│  │   业务主库       │    业务读库      │      缓存层          ││
│  │   MySQL主库     │   MySQL从库     │     Redis          ││
│  │   ACID事务      │   读写分离       │   热点数据缓存       ││
│  └─────────────────┴─────────────────┴─────────────────────┘│
└─────────────────────┬───────────────────────────────────────┘
                     │
┌─────────────────────┴───────────────────────────────────────┐
│                   搜索数据层                                 │
│  ┌─────────────────┬─────────────────┬─────────────────────┐│
│  │   全文检索       │    向量检索      │    对象存储          ││
│  │ Elasticsearch   │    Milvus      │     MinIO          ││
│  │   倒排索引       │   向量索引       │   文件+图片+视频     ││
│  └─────────────────┴─────────────────┴─────────────────────┘│
└─────────────────────┬───────────────────────────────────────┘
                     │
┌─────────────────────┴───────────────────────────────────────┐
│                   元数据层                                   │
│     配置中心 | 字典表 | 系统参数 | 审计日志                  │
└─────────────────────────────────────────────────────────────┘
```

### 4.2 核心数据表设计

#### 4.2.1 用户权限相关表

```sql
-- 用户基础信息表
CREATE TABLE sys_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) UNIQUE NOT NULL COMMENT '用户名',
    real_name VARCHAR(100) NOT NULL COMMENT '真实姓名',
    email VARCHAR(100) UNIQUE COMMENT '邮箱',
    phone VARCHAR(20) UNIQUE COMMENT '手机号',
    avatar VARCHAR(500) COMMENT '头像URL',
    status TINYINT DEFAULT 1 COMMENT '状态(0:禁用,1:启用)',
    user_type TINYINT NOT NULL COMMENT '用户类型(1:管理员,2:机构用户,3:企业用户,4:个人用户)',
    sso_user_id VARCHAR(100) COMMENT 'SSO系统用户ID',
    last_login_time TIMESTAMP COMMENT '最后登录时间',
    login_count INT DEFAULT 0 COMMENT '登录次数',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_phone (phone),
    INDEX idx_sso_user_id (sso_user_id),
    INDEX idx_status (status),
    INDEX idx_user_type (user_type)
) COMMENT='用户基础信息表';

-- 角色表
CREATE TABLE sys_role (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '角色ID',
    role_code VARCHAR(50) UNIQUE NOT NULL COMMENT '角色编码',
    role_name VARCHAR(100) NOT NULL COMMENT '角色名称',
    description VARCHAR(500) COMMENT '角色描述',
    status TINYINT DEFAULT 1 COMMENT '状态(0:禁用,1:启用)',
    sort_order INT DEFAULT 0 COMMENT '排序',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    
    INDEX idx_role_code (role_code),
    INDEX idx_status (status)
) COMMENT='角色表';

-- 用户角色关联表
CREATE TABLE sys_user_role (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '关联ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    role_id BIGINT NOT NULL COMMENT '角色ID',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    
    UNIQUE KEY uk_user_role (user_id, role_id),
    INDEX idx_user_id (user_id),
    INDEX idx_role_id (role_id),
    FOREIGN KEY (user_id) REFERENCES sys_user(id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES sys_role(id) ON DELETE CASCADE
) COMMENT='用户角色关联表';
```

#### 4.2.2 科技成果相关表

```sql
-- 科技成果表
CREATE TABLE tech_achievement (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '成果ID',
    title VARCHAR(500) NOT NULL COMMENT '成果名称',
    subtitle VARCHAR(500) COMMENT '副标题',
    abstract TEXT COMMENT '成果摘要',
    description LONGTEXT COMMENT '详细描述',
    
    -- 分类信息
    category_id BIGINT COMMENT '一级分类ID',
    sub_category_id BIGINT COMMENT '二级分类ID',
    tech_fields JSON COMMENT '技术领域标签',
    industry_fields JSON COMMENT '应用行业标签',
    keywords VARCHAR(1000) COMMENT '关键词',
    
    -- 成果属性
    maturity_level TINYINT COMMENT '技术成熟度(1-9级)',
    innovation_level TINYINT COMMENT '创新程度(1-5级)',
    application_scope VARCHAR(200) COMMENT '应用范围',
    patent_count INT DEFAULT 0 COMMENT '相关专利数量',
    paper_count INT DEFAULT 0 COMMENT '相关论文数量',
    
    -- 机构信息
    institution_id BIGINT NOT NULL COMMENT '所属机构ID',
    principal_name VARCHAR(100) COMMENT '负责人姓名',
    principal_title VARCHAR(100) COMMENT '负责人职务',
    contact_person VARCHAR(100) COMMENT '联系人',
    contact_phone VARCHAR(20) COMMENT '联系电话',
    contact_email VARCHAR(100) COMMENT '联系邮箱',
    
    -- 商业信息
    investment_need DECIMAL(15,2) COMMENT '所需投资金额',
    cooperation_mode VARCHAR(200) COMMENT '合作方式',
    market_prospect TEXT COMMENT '市场前景',
    expected_revenue DECIMAL(15,2) COMMENT '预期收益',
    
    -- 媒体信息
    cover_image VARCHAR(500) COMMENT '封面图片',
    images JSON COMMENT '相关图片',
    videos JSON COMMENT '相关视频',
    attachments JSON COMMENT '附件信息',
    
    -- 状态信息
    status TINYINT DEFAULT 0 COMMENT '状态(0:草稿,1:待审核,2:已发布,3:已下架)',
    audit_status TINYINT DEFAULT 0 COMMENT '审核状态(0:未审核,1:审核中,2:审核通过,3:审核拒绝)',
    audit_comment TEXT COMMENT '审核意见',
    auditor_id BIGINT COMMENT '审核人ID',
    audit_time TIMESTAMP COMMENT '审核时间',
    
    -- 统计信息
    view_count INT DEFAULT 0 COMMENT '浏览次数',
    favorite_count INT DEFAULT 0 COMMENT '收藏次数',
    match_count INT DEFAULT 0 COMMENT '匹配次数',
    cooperation_count INT DEFAULT 0 COMMENT '合作次数',
    
    -- AI相关
    embedding_vector JSON COMMENT '向量表示',
    ai_score DECIMAL(5,3) COMMENT 'AI评估分数',
    ai_analysis JSON COMMENT 'AI分析结果',
    
    -- 系统字段
    creator_id BIGINT NOT NULL COMMENT '创建人ID',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    published_at TIMESTAMP COMMENT '发布时间',
    
    -- 索引
    INDEX idx_title (title),
    INDEX idx_category (category_id, sub_category_id),
    INDEX idx_institution (institution_id),
    INDEX idx_maturity (maturity_level),
    INDEX idx_status (status, audit_status),
    INDEX idx_creator (creator_id),
    INDEX idx_published (published_at DESC),
    INDEX idx_stats (view_count DESC, favorite_count DESC),
    
    -- 全文索引
    FULLTEXT idx_content (title, abstract, description, keywords),
    
    -- 外键约束
    FOREIGN KEY (category_id) REFERENCES sys_category(id),
    FOREIGN KEY (institution_id) REFERENCES sys_institution(id),
    FOREIGN KEY (creator_id) REFERENCES sys_user(id)
) COMMENT='科技成果表';

-- 技术需求表
CREATE TABLE tech_requirement (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '需求ID',
    title VARCHAR(500) NOT NULL COMMENT '需求标题',
    description LONGTEXT NOT NULL COMMENT '需求详细描述',
    technical_requirement TEXT COMMENT '技术要求',
    expected_effect TEXT COMMENT '预期效果',
    
    -- 分类信息
    category_id BIGINT COMMENT '技术领域ID',
    sub_category_id BIGINT COMMENT '子领域ID',
    tech_fields JSON COMMENT '技术领域标签',
    industry VARCHAR(100) COMMENT '所属行业',
    application_scenario VARCHAR(500) COMMENT '应用场景',
    keywords VARCHAR(1000) COMMENT '关键词',
    
    -- 需求属性
    urgency_level TINYINT NOT NULL COMMENT '紧急程度(1-5级)',
    difficulty_level TINYINT COMMENT '技术难度(1-5级)',
    expected_maturity TINYINT COMMENT '期望成熟度(1-9级)',
    cooperation_mode VARCHAR(200) COMMENT '期望合作方式',
    
    -- 预算信息
    budget_min DECIMAL(15,2) COMMENT '预算下限',
    budget_max DECIMAL(15,2) COMMENT '预算上限',
    budget_description TEXT COMMENT '预算说明',
    
    -- 时间要求
    expected_duration INT COMMENT '期望完成周期(天)',
    deadline DATE COMMENT '最后期限',
    milestone_requirements TEXT COMMENT '里程碑要求',
    
    -- 发布者信息
    company_id BIGINT NOT NULL COMMENT '发布企业ID',
    contact_person VARCHAR(100) NOT NULL COMMENT '联系人',
    contact_title VARCHAR(100) COMMENT '联系人职务',
    contact_phone VARCHAR(20) NOT NULL COMMENT '联系电话',
    contact_email VARCHAR(100) COMMENT '联系邮箱',
    
    -- 地域限制
    region_preference VARCHAR(200) COMMENT '地域偏好',
    location_requirement VARCHAR(500) COMMENT '地点要求',
    
    -- 状态管理
    status TINYINT DEFAULT 1 COMMENT '状态(0:草稿,1:发布中,2:匹配中,3:进行中,4:已完成,5:已关闭)',
    audit_status TINYINT DEFAULT 0 COMMENT '审核状态',
    close_reason VARCHAR(500) COMMENT '关闭原因',
    
    -- 统计信息
    view_count INT DEFAULT 0 COMMENT '浏览次数',
    apply_count INT DEFAULT 0 COMMENT '申请次数',
    match_count INT DEFAULT 0 COMMENT '匹配次数',
    
    -- AI相关
    embedding_vector JSON COMMENT '向量表示',
    ai_analysis JSON COMMENT 'AI分析结果',
    
    -- 系统字段
    creator_id BIGINT NOT NULL COMMENT '创建人ID',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    published_at TIMESTAMP COMMENT '发布时间',
    
    -- 索引
    INDEX idx_title (title),
    INDEX idx_category (category_id, sub_category_id),
    INDEX idx_company (company_id),
    INDEX idx_urgency (urgency_level),
    INDEX idx_budget (budget_min, budget_max),
    INDEX idx_deadline (deadline),
    INDEX idx_status (status, audit_status),
    INDEX idx_creator (creator_id),
    
    -- 全文索引
    FULLTEXT idx_content (title, description, technical_requirement, keywords),
    
    -- 外键约束
    FOREIGN KEY (category_id) REFERENCES sys_category(id),
    FOREIGN KEY (company_id) REFERENCES sys_institution(id),
    FOREIGN KEY (creator_id) REFERENCES sys_user(id)
) COMMENT='技术需求表';
```

#### 4.2.3 智能匹配相关表

```sql
-- 匹配记录表
CREATE TABLE matching_record (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '匹配记录ID',
    requirement_id BIGINT NOT NULL COMMENT '需求ID',
    achievement_id BIGINT NOT NULL COMMENT '成果ID',
    
    -- 匹配信息
    match_type TINYINT NOT NULL COMMENT '匹配类型(1:AI推荐,2:用户搜索,3:人工匹配)',
    match_algorithm VARCHAR(50) COMMENT '匹配算法版本',
    
    -- 评分信息
    semantic_score DECIMAL(5,3) COMMENT '语义相似度得分',
    technical_score DECIMAL(5,3) COMMENT '技术匹配得分',
    business_score DECIMAL(5,3) COMMENT '商业匹配得分',
    final_score DECIMAL(5,3) NOT NULL COMMENT '最终综合得分',
    
    -- 匹配分析
    match_reason TEXT COMMENT '匹配原因说明',
    match_details JSON COMMENT '详细匹配信息',
    confidence_level DECIMAL(5,3) COMMENT '置信度',
    
    -- 撮合状态
    cooperation_stage TINYINT DEFAULT 1 COMMENT '合作阶段(1:推荐,2:关注,3:接触,4:洽谈,5:签约,6:合作,7:完成,8:终止)',
    stage_update_time TIMESTAMP COMMENT '阶段更新时间',
    
    -- 参与人员
    broker_id BIGINT COMMENT '技术经纪人ID',
    requirement_user_id BIGINT COMMENT '需求方用户ID',
    achievement_user_id BIGINT COMMENT '成果方用户ID',
    
    -- 沟通记录
    first_contact_time TIMESTAMP COMMENT '首次联系时间',
    last_contact_time TIMESTAMP COMMENT '最后联系时间',
    contact_count INT DEFAULT 0 COMMENT '联系次数',
    communication_notes TEXT COMMENT '沟通备注',
    
    -- 反馈信息
    requirement_feedback TEXT COMMENT '需求方反馈',
    achievement_feedback TEXT COMMENT '成果方反馈',
    satisfaction_score TINYINT COMMENT '满意度评分(1-5)',
    
    -- 系统字段
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    
    -- 索引
    INDEX idx_requirement (requirement_id),
    INDEX idx_achievement (achievement_id),
    INDEX idx_score (final_score DESC),
    INDEX idx_stage (cooperation_stage),
    INDEX idx_broker (broker_id),
    INDEX idx_created (created_at DESC),
    
    -- 唯一约束
    UNIQUE KEY uk_requirement_achievement (requirement_id, achievement_id),
    
    -- 外键约束
    FOREIGN KEY (requirement_id) REFERENCES tech_requirement(id) ON DELETE CASCADE,
    FOREIGN KEY (achievement_id) REFERENCES tech_achievement(id) ON DELETE CASCADE,
    FOREIGN KEY (broker_id) REFERENCES sys_user(id)
) COMMENT='匹配记录表';

-- 用户行为分析表
CREATE TABLE user_behavior (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '行为ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    behavior_type VARCHAR(50) NOT NULL COMMENT '行为类型',
    target_type VARCHAR(50) COMMENT '目标类型(achievement/requirement/user/activity)',
    target_id BIGINT COMMENT '目标ID',
    
    -- 行为详情
    behavior_data JSON COMMENT '行为详细数据',
    session_id VARCHAR(100) COMMENT '会话ID',
    ip_address VARCHAR(45) COMMENT 'IP地址',
    user_agent TEXT COMMENT '用户代理',
    referrer VARCHAR(500) COMMENT '来源页面',
    
    -- 时间信息
    duration INT COMMENT '持续时间(秒)',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '发生时间',
    
    -- 索引
    INDEX idx_user_behavior (user_id, behavior_type),
    INDEX idx_target (target_type, target_id),
    INDEX idx_session (session_id),
    INDEX idx_created (created_at DESC),
    
    -- 分区 (按月分区)
    PARTITION BY RANGE (YEAR(created_at) * 100 + MONTH(created_at)) (
        PARTITION p202410 VALUES LESS THAN (202411),
        PARTITION p202411 VALUES LESS THAN (202412),
        PARTITION p202412 VALUES LESS THAN (202501),
        PARTITION p202501 VALUES LESS THAN (202502)
    )
) COMMENT='用户行为分析表';
```

### 4.3 数据库优化策略

#### 4.3.1 读写分离配置

```yaml
# application-database.yml
spring:
  datasource:
    # 主数据源
    master:
      driver-class-name: com.mysql.cj.jdbc.Driver
      url: jdbc:mysql://mysql-master:3306/gmc_platform?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
      username: ${DB_USERNAME:gmc_user}
      password: ${DB_PASSWORD:gmc_pass}
      hikari:
        minimum-idle: 5
        maximum-pool-size: 20
        idle-timeout: 300000
        max-lifetime: 900000
        connection-timeout: 30000
    
    # 从数据源
    slave:
      driver-class-name: com.mysql.cj.jdbc.Driver
      url: jdbc:mysql://mysql-slave:3306/gmc_platform?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
      username: ${DB_USERNAME:gmc_user}
      password: ${DB_PASSWORD:gmc_pass}
      hikari:
        minimum-idle: 3
        maximum-pool-size: 15
        idle-timeout: 300000
        max-lifetime: 900000
        connection-timeout: 30000

  # Redis配置
  redis:
    host: redis
    port: 6379
    password: ${REDIS_PASSWORD:}
    timeout: 3000ms
    lettuce:
      pool:
        min-idle: 5
        max-idle: 10
        max-active: 20
        max-wait: 2000ms

# MyBatis-Plus配置
mybatis-plus:
  configuration:
    map-underscore-to-camel-case: true
    cache-enabled: true
    lazy-loading-enabled: true
    multiple-result-sets-enabled: true
    use-column-label: true
    use-generated-keys: true
    auto-mapping-behavior: partial
  global-config:
    db-config:
      id-type: ASSIGN_ID
      logic-delete-field: deleted
      logic-delete-value: 1
      logic-not-delete-value: 0
```

---

## 第五章：实施计划

### 5.1 项目周期安排（16周详细计划）

#### 5.1.1 第一阶段：项目启动与设计（第1-2周）

**第1周：项目启动**
- **周一**：项目启动会、团队组建、环境准备
- **周二**：需求调研与分析、业务流程梳理
- **周三**：技术架构设计、技术选型确认
- **周四**：数据库设计、接口规范制定
- **周五**：UI原型设计、项目计划确认

**交付物**：
- [ ] 项目启动文档
- [ ] 需求规格说明书
- [ ] 技术架构设计文档
- [ ] 数据库设计文档
- [ ] UI原型图

**第2周：环境搭建**
- **周一**：开发环境搭建、代码仓库创建
- **周二**：基础框架搭建、脚手架创建
- **周三**：CI/CD流程配置
- **周四**：开发规范制定、代码模板创建
- **周五**：团队培训、技术预研

**交付物**：
- [ ] 完整开发环境
- [ ] 项目脚手架代码
- [ ] CI/CD配置文件
- [ ] 开发规范文档

#### 5.1.2 第二阶段：基础开发（第3-8周）

**第3-4周：用户权限模块**
- 用户管理系统开发
- 角色权限管理
- SSO集成开发
- 登录注册功能

**第5-6周：核心业务模块**
- 科技成果管理模块
- 技术需求管理模块
- 基础数据管理
- 文件上传管理

**第7-8周：AI智能模块**
- Ollama环境搭建
- AI服务接口开发
- 向量数据库集成
- 智能匹配算法实现

#### 5.1.3 第三阶段：功能完善（第9-12周）

**第9-10周：前端应用开发**
- 门户网站开发
- 用户中心开发
- 管理后台开发
- 响应式适配

**第11-12周：高级功能**
- 智能推荐系统
- 数据看板开发
- 活动管理模块
- 资讯管理模块

#### 5.1.4 第四阶段：集成测试（第13-14周）

**第13周：系统集成**
- 前后端联调
- 第三方系统集成
- BPM流程集成
- 接口测试

**第14周：功能测试**
- 功能测试
- 性能测试
- 安全测试
- 用户体验测试

#### 5.1.5 第五阶段：部署交付（第15-16周）

**第15周：部署上线**
- 生产环境部署
- 数据迁移
- 性能调优
- 监控配置

**第16周：验收交付**
- 用户培训
- 验收测试
- 文档整理
- 项目交付

### 5.2 团队配置方案

#### 5.2.1 团队结构

```
项目团队 (12人)
├── 项目管理层 (2人)
│   ├── 项目经理 (1人) - 整体协调、进度管理
│   └── 技术总监 (1人) - 技术架构、质量把控
├── 开发团队 (8人)
│   ├── 前端组 (3人)
│   │   ├── 前端负责人 (1人) - Vue3专家
│   │   └── 前端开发 (2人) - 中级开发
│   ├── 后端组 (3人)
│   │   ├── 后端负责人 (1人) - Spring Boot专家
│   │   └── 后端开发 (2人) - 中级开发
│   ├── AI组 (1人)
│   │   └── AI工程师 (1人) - NLP+Python专家
│   └── 全栈组 (1人)
│       └── 全栈工程师 (1人) - 集成+运维
└── 质量保障 (2人)
    ├── 测试工程师 (1人) - 功能+性能测试
    └── 运维工程师 (1人) - 部署+监控
```

#### 5.2.2 关键岗位要求

| 岗位 | 核心技能 | 经验要求 | 关键职责 |
|------|----------|----------|----------|
| **技术总监** | 系统架构、技术选型、团队管理 | 8年以上 | 架构设计、技术决策、质量把控 |
| **前端负责人** | Vue3、TypeScript、工程化 | 5年以上 | 前端架构、开发规范、代码审查 |
| **后端负责人** | Spring Boot、微服务、数据库 | 5年以上 | 后端架构、API设计、性能优化 |
| **AI工程师** | NLP、机器学习、Python | 3年以上 | AI算法、模型集成、性能调优 |
| **全栈工程师** | 前后端、运维、集成 | 4年以上 | 系统集成、部署运维、问题排查 |
| **测试工程师** | 自动化测试、性能测试 | 3年以上 | 测试策略、质量保证、缺陷跟踪 |

### 5.3 风险控制措施

#### 5.3.1 技术风险

**AI模型性能风险**
- **风险描述**：Qwen3:32B模型在科技领域的理解能力不足
- **应对措施**：
  - 准备备选模型（ChatGLM3-6B）
  - 设计规则+AI混合匹配算法
  - 分阶段验证模型效果
- **预案**：降级为基于关键词的规则匹配

**系统集成风险**
- **风险描述**：与深业SSO/BPM系统集成困难
- **应对措施**：
  - 提前技术验证
  - 设计适配器模式
  - 准备Mock接口
- **预案**：独立实现认证和流程管理

#### 5.3.2 项目风险

**进度延期风险**
- **风险描述**：4个月工期紧张，可能延期
- **应对措施**：
  - 采用敏捷开发模式
  - 并行开发，减少依赖
  - 每周评审，及时调整
- **预案**：核心功能优先，次要功能后期迭代

**人员变动风险**
- **风险描述**：关键人员离职影响进度
- **应对措施**：
  - 知识文档化
  - 交叉培训
  - 关键岗位备份
- **预案**：快速补充人员，延长培训期

现在开始实施项目，首先创建项目结构和基础环境配置。