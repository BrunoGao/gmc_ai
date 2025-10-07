# 光明科学城科技成果转化平台架构设计与实施方案

## 前言

基于ChatGPT-5提供的整体方案，结合项目实际需求，制定本技术架构设计与实施方案。本方案采用前后端分离+轻量微服务架构，支持本地Ollama + Qwen3:32B模型，确保两个月内高质量交付。

---

## 第一章：总体技术架构设计

### 1.1 架构设计原则

**架构风格**：
- 前后端分离 + 领域分层 + 轻量微服务
- 同步+异步并行处理
- 容器化一键部署

**技术选型原则**：
- 成熟稳定：优选企业级成熟技术栈
- 快速交付：避免过度微服务化
- 私有化部署：支持内网环境运行

### 1.2 系统逻辑分层架构

```
┌─────────────────────────────────────────────────────────┐
│                    客户端层                              │
│  Web(PC) / Mobile H5 / 管理后台                         │
└─────────────────┬───────────────────────────────────────┘
                 │
┌─────────────────┴───────────────────────────────────────┐
│              API网关/BFF层                               │
│  统一鉴权 | 请求聚合 | 防刷限流 | 灰度发布                │
└─────────────────┬───────────────────────────────────────┘
                 │
┌─────────────────┴───────────────────────────────────────┐
│                业务服务层                                │
│ ┌─────────────┬─────────────┬─────────────┬───────────┐ │
│ │ svc-outcomes│ svc-demands │ svc-match   │ svc-broker│ │
│ │   成果服务   │   需求服务   │  撮合服务   │  经纪服务  │ │
│ └─────────────┴─────────────┴─────────────┴───────────┘ │
│ ┌─────────────┬─────────────┬─────────────┬───────────┐ │
│ │ svc-ecosys  │ svc-cms     │ svc-uam     │ svc-bi    │ │
│ │  生态活动    │  内容管理   │  用户权限   │  数据看板  │ │
│ └─────────────┴─────────────┴─────────────┴───────────┘ │
│ ┌─────────────┬─────────────┬─────────────┬───────────┐ │
│ │ svc-ai      │svc-integration│            │           │ │
│ │  AI语义     │  集成适配     │            │           │ │
│ └─────────────┴─────────────┴─────────────┴───────────┘ │
└─────────────────┬───────────────────────────────────────┘
                 │
┌─────────────────┴───────────────────────────────────────┐
│                基础设施层                                │
│ ┌─────────┬─────────┬─────────┬─────────┬─────────────┐ │
│ │ MySQL   │ Redis   │  ES     │ Milvus  │   MinIO     │ │
│ │主库+读库 │缓存+队列 │全文检索  │向量库   │  对象存储   │ │
│ └─────────┴─────────┴─────────┴─────────┴─────────────┘ │
│ ┌─────────────────────────────────────────────────────┐ │
│ │            Ollama (Qwen3:32B)                      │ │
│ │              本地AI模型服务                          │ │
│ └─────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────┘
```

### 1.3 部署拓扑架构

```
[Internet/内网用户]
         │
┌────────┴────────┐
│      Nginx      │  ← SSL终结 + 负载均衡 + 静态资源
│   反向代理/WAF   │
└────────┬────────┘
         │
┌────────┴────────┐
│   API Gateway   │  ← 统一鉴权 + 请求路由 + 限流
│     (BFF)       │
└────────┬────────┘
         │
    ┌────┴─────┬─────────┬─────────┐
    │          │         │         │
┌───┴───┐ ┌───┴───┐ ┌──┴───┐ ┌──┴───┐
│svc-*  │ │svc-*  │ │svc-* │ │svc-* │  ← 业务微服务
│outcomes│ │demands│ │match │ │ ai   │
└───┬───┘ └───┬───┘ └──┬───┘ └──┬───┘
    │         │        │        │
    └─────────┼────────┼────────┘
              │        │
    ┌─────────┴─┬──────┴─┬─────────┬─────────┐
┌───┴────┐ ┌──┴───┐ ┌──┴───┐ ┌──┴───┐ ┌──┴───┐
│ MySQL  │ │Redis │ │  ES  │ │Milvus│ │MinIO │
│(HA主从) │ │(哨兵) │ │(集群)│ │(单机)│ │(分布)│
└────────┘ └──────┘ └──────┘ └──────┘ └──────┘
              │
         ┌────┴────┐
         │ Ollama  │  ← 本地AI模型推理
         │Qwen3:32B│
         └─────────┘
```

---

## 第二章：功能模块设计

### 2.1 前端模块架构 (Vue3 + Vite + Element Plus)

#### 2.1.1 模块划分

| 模块名称 | 功能说明 | 技术特点 |
|----------|----------|----------|
| **科技资源模块** | 成果展示、检索、详情查看 | 组件化表格、多媒体展示 |
| **需求中心模块** | 需求发布、管理、匹配展示 | 动态表单、状态流转 |
| **生态机构模块** | 机构入驻、服务展示 | 机构档案、服务目录 |
| **服务中心模块** | 在线咨询、专家对接 | 实时通信、预约系统 |
| **技术经纪模块** | 经纪人管理、撮合记录 | 工作流管理、进度追踪 |
| **活动中心模块** | 活动发布、报名管理 | 活动日历、参与统计 |
| **资讯中心模块** | 新闻发布、政策解读 | CMS管理、内容分发 |
| **数据看板模块** | KPI展示、统计分析 | ECharts可视化、实时更新 |

#### 2.1.2 核心技术实现

```javascript
// 路由配置示例
const routes = [
  {
    path: '/achievements',
    name: 'Achievements',
    component: () => import('@/views/achievements/index.vue'),
    meta: { roles: ['user', 'admin'], title: '科技资源' }
  },
  {
    path: '/demands',
    name: 'Demands', 
    component: () => import('@/views/demands/index.vue'),
    meta: { roles: ['enterprise', 'admin'], title: '需求中心' }
  },
  {
    path: '/matching',
    name: 'Matching',
    component: () => import('@/views/matching/index.vue'),
    meta: { roles: ['broker', 'admin'], title: '智能匹配' }
  }
]

// 权限守卫
router.beforeEach((to, from, next) => {
  const userRoles = store.getters.roles
  const requiredRoles = to.meta.roles
  
  if (hasPermission(userRoles, requiredRoles)) {
    next()
  } else {
    next('/403')
  }
})
```

### 2.2 后端服务架构 (Spring Boot 3 + MyBatis-Plus)

#### 2.2.1 微服务模块划分

```
业务服务层：
├── svc-gateway (API网关)
│   ├── 统一鉴权 (JWT/SSO)
│   ├── 请求路由
│   ├── 限流熔断
│   └── 请求聚合
├── svc-uam (用户权限管理)
│   ├── 用户管理
│   ├── 角色权限 (RBAC)
│   ├── 组织架构
│   └── SSO集成适配
├── svc-outcomes (成果管理)
│   ├── 成果CRUD
│   ├── 分类标签
│   ├── 审核发布
│   └── 文件管理
├── svc-demands (需求管理)
│   ├── 需求发布
│   ├── 需求匹配
│   ├── 状态管理
│   └── 截止时间
├── svc-match (撮合服务)
│   ├── 关键词检索 (ES)
│   ├── 语义匹配 (向量)
│   ├── 混合排序
│   └── 匹配记录
├── svc-ai (AI服务)
│   ├── 文本嵌入
│   ├── 相似度计算
│   ├── 智能推荐
│   └── 解释生成
├── svc-integration (集成适配)
│   ├── SSO回调处理
│   ├── BPM流程对接
│   ├── 第三方API
│   └── 数据同步
└── svc-bi (数据看板)
    ├── 指标统计
    ├── 报表生成
    ├── 实时监控
    └── 数据导出
```

#### 2.2.2 关键API接口设计

**认证鉴权接口**:
```java
// SSO回调接口
@PostMapping("/api/auth/sso/callback")
public Result<TokenResponse> ssoCallback(@RequestBody SSOCallbackRequest request) {
    // 1. 验证SSO票据
    // 2. 获取用户信息
    // 3. 生成JWT Token
    // 4. 返回用户权限
}

// Token刷新接口
@PostMapping("/api/auth/refresh")
public Result<TokenResponse> refreshToken(@RequestHeader("Refresh-Token") String refreshToken) {
    // Token刷新逻辑
}
```

**成果管理接口**:
```java
// 成果检索接口 (支持ES全文检索)
@GetMapping("/api/outcomes")
public Result<PageResult<Outcome>> searchOutcomes(
    @RequestParam(required = false) String keyword,
    @RequestParam(required = false) String field,  
    @RequestParam(required = false) String org,
    @RequestParam(defaultValue = "1") Integer page,
    @RequestParam(defaultValue = "20") Integer size
) {
    // ES复合查询逻辑
}

// 成果创建接口
@PostMapping("/api/outcomes")
public Result<Long> createOutcome(@RequestBody @Validated OutcomeCreateRequest request) {
    // 1. 数据验证
    // 2. 保存成果信息
    // 3. 异步生成向量
    // 4. 同步ES索引
}
```

**智能匹配接口**:
```java
// 语义匹配接口
@PostMapping("/api/match/semantic")
public Result<List<MatchResult>> semanticMatch(@RequestBody SemanticMatchRequest request) {
    // 1. 文本向量化
    // 2. 向量相似度检索  
    // 3. 结果排序
    // 4. 返回Top-N
}

// 混合匹配接口 (语义+规则)
@PostMapping("/api/match/hybrid")
public Result<List<EnhancedMatchResult>> hybridMatch(@RequestBody HybridMatchRequest request) {
    // 1. ES关键词召回
    // 2. 向量语义匹配
    // 3. 多维度评分
    // 4. 综合排序
}
```

### 2.3 数据模型设计

#### 2.3.1 核心数据表结构

```sql
-- 科技成果表
CREATE TABLE t_outcome (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(500) NOT NULL COMMENT '成果名称',
    abstract TEXT COMMENT '成果摘要',  
    description LONGTEXT COMMENT '详细描述',
    category_id BIGINT COMMENT '技术领域ID',
    maturity_level TINYINT COMMENT '成熟度(1-5级)',
    institution_id BIGINT COMMENT '所属机构ID',
    principal_id BIGINT COMMENT '负责人ID',
    patent_count INT DEFAULT 0 COMMENT '专利数量',
    paper_count INT DEFAULT 0 COMMENT '论文数量', 
    investment_need DECIMAL(12,2) COMMENT '所需投资',
    cooperation_mode VARCHAR(100) COMMENT '合作方式',
    contact_person VARCHAR(50) COMMENT '联系人',
    contact_phone VARCHAR(20) COMMENT '联系电话',
    status TINYINT DEFAULT 0 COMMENT '状态(0:草稿,1:待审核,2:已发布,3:已下架)',
    view_count INT DEFAULT 0 COMMENT '浏览次数',
    match_count INT DEFAULT 0 COMMENT '匹配次数',
    created_by BIGINT COMMENT '创建人ID',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_category (category_id),
    INDEX idx_institution (institution_id), 
    INDEX idx_status_created (status, created_at),
    FULLTEXT idx_content (title, abstract, description)
) COMMENT='科技成果表';

-- 技术需求表
CREATE TABLE t_demand (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(500) NOT NULL COMMENT '需求标题',
    description LONGTEXT COMMENT '需求描述',
    technical_requirement TEXT COMMENT '技术要求',
    category_id BIGINT COMMENT '技术领域ID',
    budget_min DECIMAL(12,2) COMMENT '预算下限',
    budget_max DECIMAL(12,2) COMMENT '预算上限',
    urgency_level TINYINT COMMENT '紧急程度(1-5)',
    expected_cycle INT COMMENT '期望周期(天)',
    cooperation_mode VARCHAR(100) COMMENT '合作方式',
    region_limit VARCHAR(200) COMMENT '地域限制',
    company_id BIGINT COMMENT '发布企业ID',
    contact_person VARCHAR(50) COMMENT '联系人',
    contact_phone VARCHAR(20) COMMENT '联系电话', 
    deadline DATE COMMENT '截止时间',
    status TINYINT DEFAULT 1 COMMENT '状态(1:发布中,2:匹配中,3:已完成,4:已关闭)',
    view_count INT DEFAULT 0 COMMENT '浏览次数',
    apply_count INT DEFAULT 0 COMMENT '申请次数',
    created_by BIGINT COMMENT '创建人ID',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_category (category_id),
    INDEX idx_company (company_id),
    INDEX idx_status_deadline (status, deadline),
    FULLTEXT idx_content (title, description, technical_requirement)
) COMMENT='技术需求表';

-- 匹配记录表
CREATE TABLE t_match_record (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    demand_id BIGINT NOT NULL COMMENT '需求ID',
    outcome_id BIGINT NOT NULL COMMENT '成果ID', 
    match_type TINYINT COMMENT '匹配类型(1:系统推荐,2:手动匹配)',
    semantic_score DECIMAL(5,3) COMMENT '语义相似度得分',
    rule_score DECIMAL(5,3) COMMENT '规则匹配得分', 
    final_score DECIMAL(5,3) COMMENT '最终综合得分',
    match_reason TEXT COMMENT '匹配原因说明',
    stage TINYINT DEFAULT 1 COMMENT '阶段(1:系统推荐,2:用户关注,3:初步沟通,4:深度对接,5:达成合作,6:终止)',
    broker_id BIGINT COMMENT '经纪人ID',
    contact_time TIMESTAMP NULL COMMENT '首次联系时间',
    feedback TEXT COMMENT '反馈信息',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_demand (demand_id),
    INDEX idx_outcome (outcome_id),
    INDEX idx_score (final_score DESC),
    INDEX idx_stage (stage),
    UNIQUE KEY uk_demand_outcome (demand_id, outcome_id)
) COMMENT='匹配记录表';
```

---

## 第三章：AI模型与向量检索设计

### 3.1 本地AI模型架构 (Ollama + Qwen3:32B)

#### 3.1.1 模型部署方案

```yaml
# Ollama服务配置 (docker-compose.yml)
services:
  ollama:
    image: ollama/ollama:latest
    container_name: gmc-ollama
    ports:
      - "11434:11434"
    volumes:
      - ollama_data:/root/.ollama
      - ./models:/app/models
    environment:
      - OLLAMA_HOST=0.0.0.0
      - OLLAMA_ORIGINS=*
      - OLLAMA_NUM_PARALLEL=4
      - OLLAMA_MAX_LOADED_MODELS=2
    deploy:
      resources:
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

  # AI服务适配层
  ai-service:
    image: gmc-ai-service:latest
    container_name: gmc-ai-service
    ports:
      - "8081:8081"
    environment:
      - OLLAMA_BASE_URL=http://ollama:11434
      - REDIS_URL=redis://redis:6379
      - MILVUS_URL=http://milvus:19530
    depends_on:
      - ollama
      - redis
      - milvus
```

#### 3.1.2 AI服务接口设计

```python
# AI服务核心接口 (FastAPI)
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
import ollama
import numpy as np
from typing import List, Dict

app = FastAPI(title="GMC AI Service", version="1.0.0")

class EmbeddingRequest(BaseModel):
    text: str
    model: str = "qwen3:32b"

class EmbeddingResponse(BaseModel):
    embedding: List[float]
    model: str
    usage: Dict

class SemanticMatchRequest(BaseModel):
    query_text: str
    candidate_texts: List[str]
    top_k: int = 10

@app.post("/api/ai/embed")
async def generate_embedding(request: EmbeddingRequest):
    """生成文本向量嵌入"""
    try:
        # 调用Ollama生成嵌入向量
        response = ollama.embeddings(
            model=request.model,
            prompt=request.text
        )
        
        return EmbeddingResponse(
            embedding=response['embedding'],
            model=request.model,
            usage={"tokens": len(request.text.split())}
        )
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/api/ai/semantic-match")
async def semantic_match(request: SemanticMatchRequest):
    """语义相似度匹配"""
    try:
        # 1. 生成查询文本向量
        query_embedding = await generate_embedding(
            EmbeddingRequest(text=request.query_text)
        )
        
        # 2. 生成候选文本向量
        candidate_embeddings = []
        for text in request.candidate_texts:
            emb = await generate_embedding(
                EmbeddingRequest(text=text)
            )
            candidate_embeddings.append(emb.embedding)
        
        # 3. 计算余弦相似度
        similarities = calculate_cosine_similarity(
            query_embedding.embedding, 
            candidate_embeddings
        )
        
        # 4. 排序并返回Top-K
        results = sorted(
            zip(request.candidate_texts, similarities),
            key=lambda x: x[1],
            reverse=True
        )[:request.top_k]
        
        return {
            "matches": [
                {"text": text, "score": float(score)}
                for text, score in results
            ]
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

def calculate_cosine_similarity(query_vec, candidate_vecs):
    """计算余弦相似度"""
    query_vec = np.array(query_vec)
    similarities = []
    
    for candidate_vec in candidate_vecs:
        candidate_vec = np.array(candidate_vec)
        # 余弦相似度公式
        similarity = np.dot(query_vec, candidate_vec) / (
            np.linalg.norm(query_vec) * np.linalg.norm(candidate_vec)
        )
        similarities.append(similarity)
    
    return similarities
```

### 3.2 向量数据库设计 (Milvus)

#### 3.2.1 向量库Schema设计

```python
# Milvus集合Schema定义
from pymilvus import Collection, CollectionSchema, FieldSchema, DataType

# 定义字段Schema
fields = [
    FieldSchema(name="id", dtype=DataType.INT64, is_primary=True, auto_id=False),
    FieldSchema(name="biz_type", dtype=DataType.VARCHAR, max_length=50),  # 业务类型: outcome/demand
    FieldSchema(name="biz_id", dtype=DataType.INT64),  # 业务ID
    FieldSchema(name="title", dtype=DataType.VARCHAR, max_length=500),
    FieldSchema(name="content", dtype=DataType.VARCHAR, max_length=5000),
    FieldSchema(name="category", dtype=DataType.VARCHAR, max_length=100),
    FieldSchema(name="embedding", dtype=DataType.FLOAT_VECTOR, dim=1536),  # Qwen3:32b向量维度
    FieldSchema(name="created_at", dtype=DataType.INT64),
]

# 创建集合Schema
schema = CollectionSchema(fields, "科技成果转化平台向量库")

# 创建集合
collection = Collection("gmc_vectors", schema)

# 创建索引 (IVF_FLAT适合精确搜索)
index_params = {
    "metric_type": "COSINE",
    "index_type": "IVF_FLAT", 
    "params": {"nlist": 1024}
}
collection.create_index("embedding", index_params)
```

#### 3.2.2 向量数据管理

```java
// Java向量数据管理服务
@Service
public class VectorService {
    
    @Autowired
    private MilvusClient milvusClient;
    
    @Autowired
    private AIServiceClient aiServiceClient;
    
    @Autowired
    private RedisTemplate<String, Object> redisTemplate;
    
    /**
     * 异步生成并存储向量
     */
    @Async
    public CompletableFuture<Void> generateAndStoreVector(
        String bizType, Long bizId, String title, String content, String category) {
        
        try {
            // 1. 组合文本 (title + content + category)
            String combinedText = String.format("%s。%s。领域：%s", title, content, category);
            
            // 2. 调用AI服务生成向量
            EmbeddingResponse embedding = aiServiceClient.generateEmbedding(combinedText);
            
            // 3. 构造向量数据
            List<InsertParam.Field> fields = Arrays.asList(
                new InsertParam.Field("id", Arrays.asList(generateVectorId(bizType, bizId))),
                new InsertParam.Field("biz_type", Arrays.asList(bizType)),
                new InsertParam.Field("biz_id", Arrays.asList(bizId)),
                new InsertParam.Field("title", Arrays.asList(title)),
                new InsertParam.Field("content", Arrays.asList(content)),
                new InsertParam.Field("category", Arrays.asList(category)),
                new InsertParam.Field("embedding", Arrays.asList(embedding.getEmbedding())),
                new InsertParam.Field("created_at", Arrays.asList(System.currentTimeMillis()))
            );
            
            // 4. 插入向量库
            InsertParam insertParam = InsertParam.newBuilder()
                .withCollectionName("gmc_vectors")
                .withFields(fields)
                .build();
                
            milvusClient.insert(insertParam);
            
            // 5. 缓存向量ID映射
            String cacheKey = String.format("vector:%s:%d", bizType, bizId);
            redisTemplate.opsForValue().set(cacheKey, generateVectorId(bizType, bizId), 
                Duration.ofDays(30));
            
            log.info("向量生成并存储成功: {}:{}", bizType, bizId);
            
        } catch (Exception e) {
            log.error("向量生成失败: {}:{}", bizType, bizId, e);
            throw new RuntimeException("向量生成失败", e);
        }
        
        return CompletableFuture.completedFuture(null);
    }
    
    /**
     * 向量相似度检索
     */
    public List<VectorMatchResult> searchSimilarVectors(
        String queryText, String bizType, int topK) {
        
        try {
            // 1. 生成查询向量
            EmbeddingResponse queryEmbedding = aiServiceClient.generateEmbedding(queryText);
            
            // 2. 构造搜索参数
            SearchParam searchParam = SearchParam.newBuilder()
                .withCollectionName("gmc_vectors")
                .withMetricType(MetricType.COSINE)
                .withTopK(topK)
                .withVectors(Arrays.asList(queryEmbedding.getEmbedding()))
                .withVectorFieldName("embedding")
                .withExpr(String.format("biz_type == '%s'", bizType))  // 按业务类型过滤
                .withParams(JSON.toJSONString(Map.of("nprobe", 128)))
                .build();
            
            // 3. 执行搜索
            SearchResults results = milvusClient.search(searchParam);
            
            // 4. 解析结果
            List<VectorMatchResult> matchResults = new ArrayList<>();
            for (SearchResults.QueryResult result : results.getQueryResultsList()) {
                for (int i = 0; i < result.getIds().size(); i++) {
                    matchResults.add(VectorMatchResult.builder()
                        .vectorId(result.getIds().getLongIds().getData(i))
                        .bizId(Long.parseLong(result.getFieldsData().get("biz_id").toString()))
                        .title(result.getFieldsData().get("title").toString())
                        .category(result.getFieldsData().get("category").toString())
                        .score(result.getDistances().getData(i))
                        .build());
                }
            }
            
            return matchResults;
            
        } catch (Exception e) {
            log.error("向量检索失败: {}", queryText, e);
            throw new RuntimeException("向量检索失败", e);
        }
    }
    
    private Long generateVectorId(String bizType, Long bizId) {
        // 生成唯一向量ID: bizType前缀 + bizId
        String prefix = "outcome".equals(bizType) ? "1" : "2";
        return Long.parseLong(prefix + String.format("%010d", bizId));
    }
}
```

### 3.3 混合检索与排序算法

#### 3.3.1 多维度匹配评分模型

```java
@Service
public class HybridMatchService {
    
    @Autowired
    private VectorService vectorService;
    
    @Autowired
    private ElasticsearchService esService;
    
    /**
     * 混合匹配算法：ES关键词 + 向量语义 + 规则评分
     */
    public List<HybridMatchResult> hybridMatch(HybridMatchRequest request) {
        
        // 1. ES关键词检索 (召回阶段)
        List<Long> esRecallIds = esService.keywordSearch(
            request.getKeyword(),
            request.getCategory(),
            request.getTopK() * 3  // 召回3倍数量
        );
        
        // 2. 向量语义匹配
        List<VectorMatchResult> vectorResults = vectorService.searchSimilarVectors(
            request.getQueryText(),
            request.getBizType(),
            request.getTopK() * 2  // 召回2倍数量
        );
        
        // 3. 结果合并去重
        Set<Long> candidateIds = new HashSet<>();
        candidateIds.addAll(esRecallIds);
        candidateIds.addAll(vectorResults.stream()
            .map(VectorMatchResult::getBizId)
            .collect(Collectors.toList()));
        
        // 4. 多维度评分
        List<HybridMatchResult> finalResults = new ArrayList<>();
        for (Long candidateId : candidateIds) {
            HybridMatchResult result = calculateHybridScore(
                candidateId, request, vectorResults, esRecallIds);
            finalResults.add(result);
        }
        
        // 5. 综合排序
        return finalResults.stream()
            .sorted(Comparator.comparing(HybridMatchResult::getFinalScore).reversed())
            .limit(request.getTopK())
            .collect(Collectors.toList());
    }
    
    /**
     * 多维度评分计算
     */
    private HybridMatchResult calculateHybridScore(
        Long candidateId, 
        HybridMatchRequest request,
        List<VectorMatchResult> vectorResults,
        List<Long> esRecallIds) {
        
        // 权重配置
        double SEMANTIC_WEIGHT = 0.4;    // 语义相似度权重
        double KEYWORD_WEIGHT = 0.3;     // 关键词匹配权重  
        double CATEGORY_WEIGHT = 0.15;   // 分类匹配权重
        double MATURITY_WEIGHT = 0.1;    // 成熟度权重
        double RECENCY_WEIGHT = 0.05;    // 时效性权重
        
        double semanticScore = 0.0;
        double keywordScore = esRecallIds.contains(candidateId) ? 1.0 : 0.0;
        double categoryScore = 0.0;
        double maturityScore = 0.0;
        double recencyScore = 0.0;
        
        // 1. 语义相似度得分
        Optional<VectorMatchResult> vectorMatch = vectorResults.stream()
            .filter(r -> r.getBizId().equals(candidateId))
            .findFirst();
        if (vectorMatch.isPresent()) {
            semanticScore = vectorMatch.get().getScore();
        }
        
        // 2. 获取候选项详细信息
        BusinessEntity entity = getBusinessEntity(candidateId, request.getBizType());
        
        // 3. 分类匹配得分
        if (request.getCategory() != null && request.getCategory().equals(entity.getCategory())) {
            categoryScore = 1.0;
        } else if (request.getCategory() != null && 
                   isCategoryRelated(request.getCategory(), entity.getCategory())) {
            categoryScore = 0.7;
        }
        
        // 4. 成熟度匹配得分 (需求期望成熟度与成果成熟度匹配)
        if (request.getExpectedMaturity() > 0 && entity.getMaturityLevel() > 0) {
            int maturityDiff = Math.abs(request.getExpectedMaturity() - entity.getMaturityLevel());
            maturityScore = Math.max(0, 1.0 - maturityDiff * 0.2);
        }
        
        // 5. 时效性得分 (越新越好)
        long daysSinceCreated = ChronoUnit.DAYS.between(
            entity.getCreatedAt().toLocalDate(), 
            LocalDate.now()
        );
        recencyScore = Math.max(0, 1.0 - daysSinceCreated / 365.0);
        
        // 6. 综合评分
        double finalScore = semanticScore * SEMANTIC_WEIGHT +
                           keywordScore * KEYWORD_WEIGHT +
                           categoryScore * CATEGORY_WEIGHT +
                           maturityScore * MATURITY_WEIGHT +
                           recencyScore * RECENCY_WEIGHT;
        
        // 7. 生成匹配原因
        String matchReason = generateMatchReason(
            semanticScore, keywordScore, categoryScore, maturityScore, recencyScore);
        
        return HybridMatchResult.builder()
            .bizId(candidateId)
            .semanticScore(semanticScore)
            .keywordScore(keywordScore)
            .categoryScore(categoryScore) 
            .maturityScore(maturityScore)
            .recencyScore(recencyScore)
            .finalScore(finalScore)
            .matchReason(matchReason)
            .entity(entity)
            .build();
    }
    
    /**
     * 生成匹配原因说明
     */
    private String generateMatchReason(double semantic, double keyword, 
                                     double category, double maturity, double recency) {
        List<String> reasons = new ArrayList<>();
        
        if (semantic > 0.8) {
            reasons.add("语义高度相似");
        } else if (semantic > 0.6) {
            reasons.add("语义较为匹配");
        }
        
        if (keyword > 0) {
            reasons.add("关键词匹配");
        }
        
        if (category > 0.9) {
            reasons.add("技术领域完全匹配");
        } else if (category > 0.6) {
            reasons.add("技术领域相关");
        }
        
        if (maturity > 0.8) {
            reasons.add("成熟度符合要求");
        }
        
        if (recency > 0.7) {
            reasons.add("发布时间较新");
        }
        
        return String.join("，", reasons);
    }
}
```

---

## 第四章：系统集成与部署方案

### 4.1 深业集团系统集成设计

#### 4.1.1 统一身份认证(SSO)集成

```java
// SSO适配器接口设计
@Component
public class SYGroupSSOAdapter {
    
    @Value("${sygroup.sso.endpoint}")
    private String ssoEndpoint;
    
    @Value("${sygroup.sso.appId}")
    private String appId;
    
    @Value("${sygroup.sso.appSecret}")
    private String appSecret;
    
    @Autowired
    private RestTemplate restTemplate;
    
    @Autowired
    private RedisTemplate<String, Object> redisTemplate;
    
    /**
     * SSO回调处理 - 票据验证
     */
    public SSOUserInfo validateTicket(String ticket, String service) {
        try {
            // 1. 构造验证请求
            String validateUrl = String.format(
                "%s/serviceValidate?ticket=%s&service=%s&appId=%s", 
                ssoEndpoint, ticket, service, appId
            );
            
            // 2. 调用集团SSO验证接口
            HttpHeaders headers = new HttpHeaders();
            headers.set("App-Secret", appSecret);
            HttpEntity<String> entity = new HttpEntity<>(headers);
            
            ResponseEntity<SSOValidateResponse> response = restTemplate.exchange(
                validateUrl, HttpMethod.GET, entity, SSOValidateResponse.class
            );
            
            if (!response.getStatusCode().is2xxSuccessful() || 
                !response.getBody().isSuccess()) {
                throw new AuthenticationException("SSO票据验证失败");
            }
            
            // 3. 解析用户信息
            SSOValidateResponse.UserData userData = response.getBody().getUserData();
            
            // 4. 映射到平台用户信息
            return SSOUserInfo.builder()
                .userId(userData.getUserId())
                .username(userData.getUsername())
                .realName(userData.getRealName())
                .orgId(userData.getOrgId())
                .orgName(userData.getOrgName())
                .roles(mapSYGroupRolesToPlatform(userData.getRoles()))
                .email(userData.getEmail())
                .phone(userData.getPhone())
                .build();
                
        } catch (Exception e) {
            log.error("SSO票据验证异常: ticket={}", ticket, e);
            throw new AuthenticationException("用户身份验证失败", e);
        }
    }
    
    /**
     * 角色映射：集团角色 → 平台角色
     */
    private List<String> mapSYGroupRolesToPlatform(List<String> syGroupRoles) {
        List<String> platformRoles = new ArrayList<>();
        
        for (String syRole : syGroupRoles) {
            switch (syRole) {
                case "SYGROUP_ADMIN":
                    platformRoles.add("PLATFORM_ADMIN");
                    break;
                case "SYGROUP_TECH_MANAGER":
                    platformRoles.add("TECH_BROKER");
                    break;
                case "SYGROUP_ENTERPRISE_USER":
                    platformRoles.add("ENTERPRISE_USER");
                    break;
                case "SYGROUP_RESEARCHER":
                    platformRoles.add("RESEARCH_USER");
                    break;
                default:
                    platformRoles.add("GENERAL_USER");
            }
        }
        
        return platformRoles.stream().distinct().collect(Collectors.toList());
    }
    
    /**
     * 生成平台JWT Token
     */
    public TokenResponse generatePlatformToken(SSOUserInfo userInfo) {
        // 1. 构造JWT Claims
        Map<String, Object> claims = new HashMap<>();
        claims.put("userId", userInfo.getUserId());
        claims.put("username", userInfo.getUsername());
        claims.put("orgId", userInfo.getOrgId());
        claims.put("roles", userInfo.getRoles());
        claims.put("authSource", "SSO");
        
        // 2. 生成Access Token (2小时)
        String accessToken = JwtUtils.generateToken(
            userInfo.getUserId(), claims, Duration.ofHours(2)
        );
        
        // 3. 生成Refresh Token (7天)
        String refreshToken = JwtUtils.generateToken(
            userInfo.getUserId(), Map.of("type", "refresh"), Duration.ofDays(7)
        );
        
        // 4. 缓存用户信息
        String userCacheKey = "user:sso:" + userInfo.getUserId();
        redisTemplate.opsForValue().set(userCacheKey, userInfo, Duration.ofHours(2));
        
        return TokenResponse.builder()
            .accessToken(accessToken)
            .refreshToken(refreshToken)
            .tokenType("Bearer")
            .expiresIn(7200)
            .userInfo(userInfo)
            .build();
    }
}
```

#### 4.1.2 统一流程引擎(BPM)集成

```java
// BPM流程适配器
@Service
public class SYGroupBPMAdapter {
    
    @Value("${sygroup.bpm.endpoint}")
    private String bpmEndpoint;
    
    @Value("${sygroup.bpm.appKey}")
    private String appKey;
    
    @Autowired
    private RestTemplate restTemplate;
    
    /**
     * 启动审批流程
     */
    public BPMProcessInstance startProcess(BPMStartProcessRequest request) {
        try {
            // 1. 构造流程启动请求
            SYGroupBPMRequest bpmRequest = SYGroupBPMRequest.builder()
                .processKey(mapPlatformProcessToBPM(request.getProcessType()))
                .businessKey(request.getBusinessKey())
                .initiatorId(request.getInitiatorId())
                .variables(buildProcessVariables(request))
                .build();
            
            // 2. 调用集团BPM启动流程
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            headers.set("App-Key", appKey);
            headers.set("App-Sign", generateBPMSign(bpmRequest));
            
            HttpEntity<SYGroupBPMRequest> entity = new HttpEntity<>(bpmRequest, headers);
            
            ResponseEntity<BPMStartResponse> response = restTemplate.postForEntity(
                bpmEndpoint + "/process/start", entity, BPMStartResponse.class
            );
            
            if (!response.getStatusCode().is2xxSuccessful()) {
                throw new BPMException("流程启动失败: " + response.getBody().getMessage());
            }
            
            BPMStartResponse.ProcessData processData = response.getBody().getData();
            
            // 3. 返回流程实例信息
            return BPMProcessInstance.builder()
                .processInstanceId(processData.getProcessInstanceId())
                .processDefinitionId(processData.getProcessDefinitionId())
                .businessKey(request.getBusinessKey())
                .status(ProcessStatus.RUNNING)
                .startTime(LocalDateTime.now())
                .initiatorId(request.getInitiatorId())
                .currentNodeId(processData.getCurrentNodeId())
                .currentNodeName(processData.getCurrentNodeName())
                .build();
                
        } catch (Exception e) {
            log.error("BPM流程启动失败: {}", request.getBusinessKey(), e);
            throw new BPMException("流程启动异常", e);
        }
    }
    
    /**
     * 平台流程类型映射到集团BPM流程
     */
    private String mapPlatformProcessToBPM(String platformProcessType) {
        switch (platformProcessType) {
            case "OUTCOME_PUBLISH":
                return "SY_TECH_OUTCOME_APPROVAL";
            case "DEMAND_PUBLISH":
                return "SY_TECH_DEMAND_APPROVAL";
            case "MATCHING_COOPERATION":
                return "SY_TECH_COOPERATION_APPROVAL";
            case "CONTRACT_SIGN":
                return "SY_CONTRACT_APPROVAL";
            default:
                return "SY_GENERAL_APPROVAL";
        }
    }
    
    /**
     * 构造流程变量
     */
    private Map<String, Object> buildProcessVariables(BPMStartProcessRequest request) {
        Map<String, Object> variables = new HashMap<>();
        variables.put("businessType", request.getProcessType());
        variables.put("businessId", request.getBusinessKey());
        variables.put("applicantId", request.getInitiatorId());
        variables.put("applicantName", request.getInitiatorName());
        variables.put("applicationTime", LocalDateTime.now().toString());
        variables.put("urgencyLevel", request.getUrgencyLevel());
        
        // 添加业务特定变量
        if (request.getBusinessData() != null) {
            variables.putAll(request.getBusinessData());
        }
        
        return variables;
    }
    
    /**
     * 流程状态回调处理
     */
    @PostMapping("/api/bpm/callback")
    public Result<Void> handleBPMCallback(@RequestBody BPMCallbackRequest request) {
        try {
            // 1. 验证回调签名
            if (!validateCallbackSign(request)) {
                return Result.error("签名验证失败");
            }
            
            // 2. 更新本地流程状态
            updateLocalProcessStatus(request);
            
            // 3. 执行业务回调逻辑
            executeBusinessCallback(request);
            
            return Result.success();
            
        } catch (Exception e) {
            log.error("BPM回调处理失败: {}", request, e);
            return Result.error("回调处理异常");
        }
    }
    
    private void executeBusinessCallback(BPMCallbackRequest request) {
        String businessKey = request.getBusinessKey();
        String[] parts = businessKey.split(":");
        String businessType = parts[0];
        Long businessId = Long.parseLong(parts[1]);
        
        switch (businessType) {
            case "OUTCOME":
                handleOutcomeApprovalCallback(businessId, request);
                break;
            case "DEMAND":
                handleDemandApprovalCallback(businessId, request);
                break;
            case "MATCHING":
                handleMatchingApprovalCallback(businessId, request);
                break;
        }
    }
}
```

### 4.2 容器化部署方案

#### 4.2.1 Docker Compose完整配置

```yaml
# docker-compose.yml - 生产环境配置
version: '3.8'

services:
  # 前端静态资源服务
  nginx:
    image: nginx:1.24-alpine
    container_name: gmc-nginx
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx/nginx.conf:/etc/nginx/nginx.conf
      - ./nginx/ssl:/etc/nginx/ssl
      - ./frontend/dist:/usr/share/nginx/html
      - ./logs/nginx:/var/log/nginx
    depends_on:
      - gateway
    restart: unless-stopped
    networks:
      - gmc-network

  # API网关服务
  gateway:
    image: gmc-gateway:latest
    container_name: gmc-gateway
    ports:
      - "8080:8080"
    environment:
      - SPRING_PROFILES_ACTIVE=prod
      - EUREKA_CLIENT_ENABLED=false
      - REDIS_HOST=redis
      - MYSQL_HOST=mysql
      - JWT_SECRET=${JWT_SECRET}
      - SSO_ENDPOINT=${SSO_ENDPOINT}
      - SSO_APP_ID=${SSO_APP_ID}
      - SSO_APP_SECRET=${SSO_APP_SECRET}
    volumes:
      - ./logs/gateway:/app/logs
    depends_on:
      - mysql
      - redis
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8080/actuator/health"]
      interval: 30s
      timeout: 10s
      retries: 3
    networks:
      - gmc-network

  # 业务微服务
  svc-outcomes:
    image: gmc-svc-outcomes:latest
    container_name: gmc-svc-outcomes
    ports:
      - "8081:8081"
    environment:
      - SPRING_PROFILES_ACTIVE=prod
      - MYSQL_HOST=mysql
      - REDIS_HOST=redis
      - ES_HOST=elasticsearch
      - MINIO_HOST=minio
    volumes:
      - ./logs/outcomes:/app/logs
    depends_on:
      - mysql
      - redis
      - elasticsearch
    restart: unless-stopped
    networks:
      - gmc-network

  svc-demands:
    image: gmc-svc-demands:latest
    container_name: gmc-svc-demands
    ports:
      - "8082:8082"
    environment:
      - SPRING_PROFILES_ACTIVE=prod
      - MYSQL_HOST=mysql
      - REDIS_HOST=redis
      - ES_HOST=elasticsearch
    volumes:
      - ./logs/demands:/app/logs
    depends_on:
      - mysql
      - redis
    restart: unless-stopped
    networks:
      - gmc-network

  svc-match:
    image: gmc-svc-match:latest
    container_name: gmc-svc-match
    ports:
      - "8083:8083"
    environment:
      - SPRING_PROFILES_ACTIVE=prod
      - MYSQL_HOST=mysql
      - REDIS_HOST=redis
      - ES_HOST=elasticsearch
      - MILVUS_HOST=milvus
      - AI_SERVICE_HOST=ai-service
    volumes:
      - ./logs/match:/app/logs
    depends_on:
      - mysql
      - redis
      - milvus
      - ai-service
    restart: unless-stopped
    networks:
      - gmc-network

  # AI服务
  ai-service:
    image: gmc-ai-service:latest
    container_name: gmc-ai-service
    ports:
      - "8090:8090"
    environment:
      - OLLAMA_BASE_URL=http://ollama:11434
      - REDIS_URL=redis://redis:6379
      - MILVUS_URL=http://milvus:19530
    volumes:
      - ./logs/ai:/app/logs
    depends_on:
      - ollama
      - redis
      - milvus
    restart: unless-stopped
    networks:
      - gmc-network

  # Ollama AI模型服务
  ollama:
    image: ollama/ollama:latest
    container_name: gmc-ollama
    ports:
      - "11434:11434"
    volumes:
      - ollama_data:/root/.ollama
      - ./models:/app/models
    environment:
      - OLLAMA_HOST=0.0.0.0
      - OLLAMA_ORIGINS=*
      - OLLAMA_NUM_PARALLEL=4
      - OLLAMA_MAX_LOADED_MODELS=2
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
      interval: 60s
      timeout: 30s
      retries: 3
    networks:
      - gmc-network

  # MySQL主数据库
  mysql:
    image: mysql:8.0
    container_name: gmc-mysql
    ports:
      - "3306:3306"
    environment:
      - MYSQL_ROOT_PASSWORD=${MYSQL_ROOT_PASSWORD}
      - MYSQL_DATABASE=gmc_platform
      - MYSQL_USER=gmc_user
      - MYSQL_PASSWORD=${MYSQL_PASSWORD}
    volumes:
      - mysql_data:/var/lib/mysql
      - ./sql/init.sql:/docker-entrypoint-initdb.d/init.sql
      - ./mysql/my.cnf:/etc/mysql/conf.d/my.cnf
    restart: unless-stopped
    command: --default-authentication-plugin=mysql_native_password
    networks:
      - gmc-network

  # Redis缓存
  redis:
    image: redis:7-alpine
    container_name: gmc-redis
    ports:
      - "6379:6379"
    environment:
      - REDIS_PASSWORD=${REDIS_PASSWORD}
    volumes:
      - redis_data:/data
      - ./redis/redis.conf:/usr/local/etc/redis/redis.conf
    restart: unless-stopped
    command: redis-server /usr/local/etc/redis/redis.conf --requirepass ${REDIS_PASSWORD}
    networks:
      - gmc-network

  # Elasticsearch搜索引擎
  elasticsearch:
    image: elasticsearch:8.8.0
    container_name: gmc-elasticsearch
    ports:
      - "9200:9200"
      - "9300:9300"
    environment:
      - node.name=gmc-es-node1
      - cluster.name=gmc-cluster
      - discovery.type=single-node
      - bootstrap.memory_lock=true
      - xpack.security.enabled=false
      - "ES_JAVA_OPTS=-Xms2g -Xmx2g"
    volumes:
      - elasticsearch_data:/usr/share/elasticsearch/data
      - ./elasticsearch/elasticsearch.yml:/usr/share/elasticsearch/config/elasticsearch.yml
    ulimits:
      memlock:
        soft: -1
        hard: -1
    restart: unless-stopped
    networks:
      - gmc-network

  # Milvus向量数据库
  milvus:
    image: milvusdb/milvus:v2.3.0
    container_name: gmc-milvus
    ports:
      - "19530:19530"
      - "9091:9091"
    environment:
      - ETCD_ENDPOINTS=etcd:2379
      - MINIO_ADDRESS=minio:9000
    volumes:
      - milvus_data:/var/lib/milvus
      - ./milvus/milvus.yaml:/milvus/configs/milvus.yaml
    depends_on:
      - etcd
      - minio
    restart: unless-stopped
    networks:
      - gmc-network

  # Milvus依赖: etcd
  etcd:
    image: quay.io/coreos/etcd:v3.5.5
    container_name: gmc-etcd
    environment:
      - ETCD_AUTO_COMPACTION_MODE=revision
      - ETCD_AUTO_COMPACTION_RETENTION=1000
      - ETCD_QUOTA_BACKEND_BYTES=4294967296
    volumes:
      - etcd_data:/etcd
    command: etcd -advertise-client-urls=http://127.0.0.1:2379 -listen-client-urls http://0.0.0.0:2379 --data-dir /etcd
    restart: unless-stopped
    networks:
      - gmc-network

  # MinIO对象存储
  minio:
    image: minio/minio:latest
    container_name: gmc-minio
    ports:
      - "9000:9000"
      - "9001:9001"
    environment:
      - MINIO_ACCESS_KEY=${MINIO_ACCESS_KEY}
      - MINIO_SECRET_KEY=${MINIO_SECRET_KEY}
    volumes:
      - minio_data:/data
    command: server /data --console-address ":9001"
    restart: unless-stopped
    networks:
      - gmc-network

# 数据卷定义
volumes:
  mysql_data:
    driver: local
  redis_data:
    driver: local
  elasticsearch_data:
    driver: local
  milvus_data:
    driver: local
  etcd_data:
    driver: local
  minio_data:
    driver: local
  ollama_data:
    driver: local

# 网络定义
networks:
  gmc-network:
    driver: bridge
```

#### 4.2.2 一键部署脚本

```bash
#!/bin/bash
# deploy/bootstrap.sh - 一键部署脚本

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 日志函数
log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# 检查依赖
check_dependencies() {
    log_info "检查系统依赖..."
    
    # 检查Docker
    if ! command -v docker &> /dev/null; then
        log_error "Docker未安装，请先安装Docker"
        exit 1
    fi
    
    # 检查Docker Compose
    if ! command -v docker-compose &> /dev/null; then
        log_error "Docker Compose未安装，请先安装Docker Compose"
        exit 1
    fi
    
    # 检查GPU支持（可选）
    if command -v nvidia-smi &> /dev/null; then
        log_info "检测到NVIDIA GPU，将启用GPU加速"
        export GPU_ENABLED=true
    else
        log_warn "未检测到NVIDIA GPU，将使用CPU模式"
        export GPU_ENABLED=false
    fi
    
    log_info "依赖检查完成"
}

# 环境配置
setup_environment() {
    log_info "设置环境配置..."
    
    # 创建必要目录
    mkdir -p logs/{nginx,gateway,outcomes,demands,match,ai}
    mkdir -p data/{mysql,redis,elasticsearch,milvus,minio,ollama}
    
    # 检查环境变量文件
    if [ ! -f .env ]; then
        log_info "创建环境配置文件..."
        cat > .env << EOF
# 数据库配置
MYSQL_ROOT_PASSWORD=gmc_root_2024
MYSQL_PASSWORD=gmc_user_2024
REDIS_PASSWORD=gmc_redis_2024

# JWT配置
JWT_SECRET=gmc_jwt_secret_key_2024_very_long_and_secure

# SSO配置
SSO_ENDPOINT=https://sso.sygroup.com
SSO_APP_ID=gmc_platform
SSO_APP_SECRET=your_sso_app_secret

# 对象存储配置
MINIO_ACCESS_KEY=gmc_minio_access
MINIO_SECRET_KEY=gmc_minio_secret_2024

# 部署环境
DEPLOY_ENV=prod
EOF
        log_warn "请修改.env文件中的配置参数"
    fi
    
    # 加载环境变量
    source .env
    
    log_info "环境配置完成"
}

# 拉取镜像
pull_images() {
    log_info "拉取Docker镜像..."
    
    # 基础服务镜像
    docker-compose pull nginx mysql redis elasticsearch minio ollama
    
    # Milvus相关镜像
    docker-compose pull milvus etcd
    
    log_info "镜像拉取完成"
}

# 初始化数据库
init_database() {
    log_info "初始化数据库..."
    
    # 启动MySQL
    docker-compose up -d mysql
    
    # 等待MySQL启动
    log_info "等待MySQL启动..."
    until docker-compose exec mysql mysqladmin ping -h localhost --silent; do
        sleep 2
    done
    
    # 执行初始化脚本
    if [ -f sql/init.sql ]; then
        log_info "执行数据库初始化脚本..."
        docker-compose exec -T mysql mysql -uroot -p${MYSQL_ROOT_PASSWORD} gmc_platform < sql/init.sql
    fi
    
    log_info "数据库初始化完成"
}

# 初始化Ollama模型
init_ollama() {
    log_info "初始化Ollama AI模型..."
    
    # 启动Ollama服务
    docker-compose up -d ollama
    
    # 等待Ollama启动
    log_info "等待Ollama服务启动..."
    until curl -f http://localhost:11434/api/tags > /dev/null 2>&1; do
        sleep 5
    done
    
    # 拉取Qwen3:32B模型
    log_info "拉取Qwen3:32B模型（这可能需要较长时间）..."
    docker-compose exec ollama ollama pull qwen3:32b
    
    log_info "Ollama模型初始化完成"
}

# 启动服务
start_services() {
    log_info "启动所有服务..."
    
    # 按依赖顺序启动服务
    docker-compose up -d mysql redis
    sleep 10
    
    docker-compose up -d elasticsearch etcd minio
    sleep 15
    
    docker-compose up -d milvus ollama
    sleep 20
    
    docker-compose up -d ai-service
    sleep 10
    
    docker-compose up -d svc-outcomes svc-demands svc-match gateway
    sleep 10
    
    docker-compose up -d nginx
    
    log_info "所有服务启动完成"
}

# 健康检查
health_check() {
    log_info "执行健康检查..."
    
    # 检查核心服务
    services=("mysql:3306" "redis:6379" "elasticsearch:9200" "milvus:19530" "ollama:11434" "nginx:80")
    
    for service in "${services[@]}"; do
        IFS=':' read -r name port <<< "$service"
        if nc -z localhost $port; then
            log_info "✓ $name 服务正常"
        else
            log_error "✗ $name 服务异常"
            return 1
        fi
    done
    
    log_info "健康检查完成"
}

# 显示部署结果
show_result() {
    log_info "部署完成！"
    echo ""
    echo "==================================="
    echo "光明科学城科技成果转化平台已成功部署"
    echo "==================================="
    echo ""
    echo "访问地址："
    echo "  前端页面: http://localhost"
    echo "  API网关:  http://localhost:8080"
    echo "  管理后台: http://localhost/admin"
    echo ""
    echo "服务状态检查："
    echo "  docker-compose ps"
    echo ""
    echo "查看日志："
    echo "  docker-compose logs -f [service_name]"
    echo ""
    echo "停止服务："
    echo "  docker-compose down"
    echo ""
}

# 主函数
main() {
    log_info "开始部署光明科学城科技成果转化平台..."
    
    check_dependencies
    setup_environment
    pull_images
    init_database
    init_ollama
    start_services
    
    # 等待服务完全启动
    sleep 30
    
    if health_check; then
        show_result
    else
        log_error "部署过程中发现问题，请检查服务状态"
        exit 1
    fi
}

# 脚本入口
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi
```

---

## 第五章：两个月实施计划

### 5.1 总体时间安排

#### 5.1.1 项目里程碑时间线

```
项目总周期：8周 (2025年10月-2025年12月)

第1-2周：项目启动与架构设计阶段
├── 需求澄清与确认
├── 系统架构设计
├── 技术选型验证
└── 开发环境搭建

第3-4周：核心功能开发阶段
├── 基础服务开发
├── 业务模块实现
├── AI模型集成
└── 数据库设计实现

第5-6周：系统集成与优化阶段
├── 前后端联调
├── 第三方系统集成
├── 性能优化
└── 安全加固

第7-8周：测试部署与交付阶段
├── 功能测试与修复
├── 部署脚本完善
├── 文档编写
└── 项目验收交付
```

### 5.2 详细实施计划

#### 5.2.1 第1周：项目启动与需求澄清

**目标**：完成项目启动，明确需求边界，搭建基础架构

| 工作日 | 主要任务 | 责任人 | 交付物 | 风险点 |
|--------|----------|--------|--------|---------|
| **周一** | 项目启动会议、团队组建 | 项目经理 | 项目启动文档、团队分工表 | 团队成员到位情况 |
| **周二** | 甲方需求澄清会议 | 系统架构师+项目经理 | 需求澄清纪要、功能清单 | 需求理解偏差 |
| **周三** | 系统架构设计评审 | 系统架构师 | 系统架构设计文档 | 技术选型争议 |
| **周四** | 数据库设计与评审 | 数据库设计师 | 数据库设计文档、建表脚本 | 数据模型复杂度 |
| **周五** | 接口规范设计 | 后端负责人 | API接口文档v1.0 | 接口设计不一致 |

**详细任务分解**：

```
项目启动
├── 项目启动会
│   ├── 项目目标与范围确认
│   ├── 团队角色分工
│   ├── 沟通机制建立
│   └── 风险识别与预案
├── 需求澄清
│   ├── 业务流程梳理
│   ├── 功能边界确认
│   ├── 非功能需求明确
│   └── 验收标准制定
├── 技术架构
│   ├── 技术选型确认
│   ├── 系统架构设计
│   ├── 部署方案规划
│   └── 安全方案设计
└── 环境准备
    ├── 开发环境搭建
    ├── 版本管理配置
    ├── CI/CD流水线搭建
    └── 项目脚手架创建
```

**关键检查点**：
- [ ] 需求澄清纪要甲方签字确认
- [ ] 系统架构技术评审通过
- [ ] 开发环境所有成员可用
- [ ] 项目管理工具配置完成

#### 5.2.2 第2周：架构验证与脚手架搭建

**目标**：完成技术验证，搭建项目基础框架

| 工作日 | 主要任务 | 责任人 | 交付物 | 风险点 |
|--------|----------|--------|--------|---------|
| **周一** | SSO/BPM接口调研与验证 | 集成工程师 | 集成接口调研报告 | 第三方接口不可用 |
| **周二** | Ollama+Qwen3模型部署验证 | AI工程师 | AI模型部署方案 | 模型性能不达标 |
| **周三** | 前端框架搭建 | 前端负责人 | 前端项目脚手架 | 组件库兼容性 |
| **周四** | 后端微服务框架搭建 | 后端负责人 | 后端项目脚手架 | 微服务拆分过细 |
| **周五** | 基础设施部署验证 | 运维工程师 | Docker环境部署脚本 | 容器资源配置 |

**核心技术验证**：

```
技术栈验证
├── 前端技术栈
│   ├── Vue3 + Vite + Element Plus环境验证
│   ├── 路由权限控制验证
│   ├── 状态管理方案验证
│   └── 打包部署验证
├── 后端技术栈
│   ├── Spring Boot 3 + MyBatis Plus验证
│   ├── Redis缓存集成验证
│   ├── Elasticsearch集成验证
│   └── 微服务通信验证
├── AI技术栈
│   ├── Ollama本地部署验证
│   ├── Qwen3:32B模型加载验证
│   ├── 向量生成与检索验证
│   └── API服务封装验证
└── 集成技术栈
    ├── SSO集成方案验证
    ├── BPM集成方案验证
    ├── 数据同步方案验证
    └── 安全认证验证
```

#### 5.2.3 第3-4周：核心功能并行开发

**第3周目标**：完成基础业务模块开发

| 模块 | 负责人 | 主要功能 | 交付标准 |
|------|--------|----------|----------|
| **用户权限模块** | 后端工程师A | 用户管理、角色权限、组织架构 | CRUD接口+单元测试 |
| **科技成果模块** | 后端工程师B | 成果发布、审核、展示 | CRUD接口+ES索引 |
| **技术需求模块** | 后端工程师C | 需求发布、管理、状态跟踪 | CRUD接口+业务逻辑 |
| **前端基础页面** | 前端工程师A/B | 登录、首页、列表页面 | 页面组件+路由配置 |

**第4周目标**：AI模块与文件服务开发

| 模块 | 负责人 | 主要功能 | 交付标准 |
|------|--------|----------|----------|
| **AI语义服务** | AI工程师 | 文本嵌入、相似度计算、智能匹配 | AI接口服务+性能测试 |
| **向量数据库** | AI工程师 | Milvus集成、向量存储管理 | 向量CRUD+检索接口 |
| **文件服务** | 后端工程师A | MinIO集成、文件上传下载 | 文件管理接口 |
| **撮合服务** | 后端工程师B | 混合检索、匹配记录管理 | 匹配算法+评分逻辑 |

**并行开发协调**：

```
开发协调机制
├── 每日站会 (Daily Standup)
│   ├── 时间：每天上午9:30
│   ├── 参与：全体开发人员
│   ├── 内容：进展同步、问题讨论、依赖协调
│   └── 时长：15分钟
├── 接口联调会议
│   ├── 时间：每周三下午
│   ├── 参与：前后端负责人
│   ├── 内容：接口规范确认、数据格式约定
│   └── 输出：接口联调文档
├── 代码评审机制
│   ├── 工具：GitLab MR
│   ├── 规则：至少1人review
│   ├── 标准：功能正确性+代码规范
│   └── 合并：review通过后合并
└── 集成测试
    ├── 环境：dev环境
    ├── 频率：每天晚上自动构建
    ├── 内容：接口自动化测试
    └── 报告：测试结果邮件通知
```

#### 5.2.4 第5-6周：系统集成与优化

**第5周目标**：完成系统集成和前后端联调

| 工作内容 | 负责人 | 具体任务 | 完成标准 |
|----------|--------|----------|----------|
| **前后端联调** | 前后端团队 | 接口对接、数据流调通 | 主要页面功能正常 |
| **SSO集成** | 集成工程师 | 单点登录、用户信息同步 | 登录流程完整可用 |
| **BPM集成** | 集成工程师 | 审批流程对接、状态同步 | 审批流程可触发 |
| **AI服务集成** | AI工程师 | AI服务与业务系统对接 | 智能匹配功能可用 |

**第6周目标**：性能优化和安全加固

| 优化方向 | 具体措施 | 预期效果 |
|----------|----------|----------|
| **接口性能** | Redis缓存、SQL优化、索引优化 | 接口响应时间<500ms |
| **前端性能** | 代码分割、懒加载、CDN加速 | 页面加载时间<3s |
| **AI性能** | 向量缓存、批量处理、并发优化 | 匹配响应时间<2s |
| **安全加固** | HTTPS配置、权限校验、输入验证 | 通过安全扫描 |

**系统集成测试计划**：

```
集成测试范围
├── 用户认证流程
│   ├── SSO登录流程测试
│   ├── JWT Token验证测试
│   ├── 权限控制测试
│   └── 登出流程测试
├── 业务功能集成
│   ├── 成果发布到审核流程
│   ├── 需求发布到匹配流程
│   ├── 智能推荐算法测试
│   └── 撮合记录管理测试
├── 数据同步测试
│   ├── MySQL主从同步测试
│   ├── ES索引同步测试
│   ├── Redis缓存一致性测试
│   └── 向量库数据同步测试
└── 性能压力测试
    ├── 接口并发测试（1000 QPS）
    ├── 数据库连接池测试
    ├── AI服务并发测试
    └── 文件上传压力测试
```

#### 5.2.5 第7-8周：测试部署与项目交付

**第7周目标**：完成功能测试和部署优化

| 测试类型 | 测试内容 | 预期结果 | 责任人 |
|----------|----------|----------|--------|
| **功能测试** | 所有业务功能验证 | 功能覆盖率100% | 测试工程师 |
| **兼容性测试** | 主流浏览器兼容性 | Chrome/Edge/Firefox正常 | 前端工程师 |
| **安全测试** | 漏洞扫描、渗透测试 | 无高危漏洞 | 安全工程师 |
| **性能测试** | 压力测试、稳定性测试 | 满足性能指标 | 测试工程师 |

**第8周目标**：项目交付和文档完善

| 交付内容 | 具体要求 | 完成时间 |
|----------|----------|----------|
| **部署包** | Docker镜像+部署脚本+配置文件 | 周一 |
| **技术文档** | 架构设计+接口文档+运维手册 | 周三 |
| **用户文档** | 用户手册+管理员手册+培训材料 | 周四 |
| **验收演示** | 功能演示+性能展示+问题答疑 | 周五 |

### 5.3 资源配置与团队分工

#### 5.3.1 团队组织架构

```
项目团队架构 (10人团队)
├── 项目管理层
│   └── 项目经理 (1人) - 整体统筹、进度管理、风险控制
├── 技术架构层
│   ├── 系统架构师 (1人) - 技术架构、方案设计
│   └── 数据库设计师 (1人) - 数据建模、性能优化
├── 开发实施层
│   ├── 前端团队 (2人) - Vue3应用开发
│   ├── 后端团队 (3人) - Spring Boot微服务开发
│   ├── AI团队 (1人) - AI模型集成、向量服务
│   └── 集成团队 (1人) - SSO/BPM集成、第三方对接
└── 质量保障层
    └── 测试工程师 (1人) - 功能测试、性能测试、自动化测试
```

#### 5.3.2 技能要求矩阵

| 角色 | 核心技能 | 经验要求 | 关键职责 |
|------|----------|----------|----------|
| **项目经理** | 项目管理、沟通协调 | 5年以上政企项目经验 | 进度把控、风险管理、客户沟通 |
| **系统架构师** | 分布式架构、高并发设计 | 8年以上架构设计经验 | 技术选型、架构设计、技术评审 |
| **前端工程师** | Vue3、TypeScript、Element Plus | 3年以上前端开发经验 | 用户界面开发、交互优化 |
| **后端工程师** | Spring Boot、微服务、数据库 | 3年以上Java开发经验 | 业务逻辑实现、接口开发 |
| **AI工程师** | Python、NLP、向量数据库 | 2年以上AI项目经验 | AI模型集成、算法优化 |
| **测试工程师** | 自动化测试、性能测试 | 3年以上测试经验 | 质量保证、测试用例设计 |

### 5.4 风险管控与应急预案

#### 5.4.1 关键风险识别

| 风险级别 | 风险项 | 影响评估 | 发生概率 | 应对策略 |
|----------|--------|----------|----------|----------|
| **高风险** | 第三方系统集成失败 | 项目无法交付 | 30% | 提前对接、备用方案 |
| **高风险** | AI模型性能不达预期 | 核心功能受影响 | 25% | 多模型备选、性能调优 |
| **中风险** | 关键人员离职 | 进度延期 | 20% | 知识共享、人员备份 |
| **中风险** | 需求大幅变更 | 工期延长 | 35% | 需求锁定、变更流程 |
| **低风险** | 服务器资源不足 | 性能下降 | 15% | 资源监控、弹性扩容 |

#### 5.4.2 应急预案

```
风险应急响应机制
├── 风险监控
│   ├── 周报风险状态更新
│   ├── 关键节点风险评估
│   ├── 每日进度风险检查
│   └── 自动化监控告警
├── 快速响应
│   ├── 问题上报：2小时内
│   ├── 响应时间：4小时内
│   ├── 解决方案：24小时内
│   └── 状态更新：每日同步
├── 应急措施
│   ├── 人员调配：内部支援、外部协助
│   ├── 技术支持：专家顾问、技术攻坚
│   ├── 资源保障：优先级调整、资源倾斜
│   └── 方案调整：降低复杂度、分期交付
└── 预案执行
    ├── 方案评估与决策
    ├── 资源调配与执行
    ├── 进展跟踪与调整
    └── 经验总结与优化
```

### 5.5 质量保证体系

#### 5.5.1 代码质量标准

```
代码质量检查
├── 静态代码分析
│   ├── SonarQube质量门禁
│   ├── ESLint规范检查
│   ├── 单元测试覆盖率>80%
│   └── 代码复杂度控制
├── 代码评审机制
│   ├── Peer Review必选
│   ├── 架构师Review重点模块
│   ├── 安全评审敏感代码
│   └── 性能评审核心算法
├── 自动化测试
│   ├── 单元测试自动运行
│   ├── 集成测试自动执行
│   ├── API接口测试覆盖
│   └── UI自动化测试（关键路径）
└── 持续集成
    ├── Git提交触发构建
    ├── 自动化测试执行
    ├── 质量报告生成
    └── 部署候选版本构建
```

#### 5.2.2 项目交付标准

| 交付类别 | 具体标准 | 验收方式 |
|----------|----------|----------|
| **功能完整性** | 100%需求覆盖，核心功能可用 | 功能演示+测试报告 |
| **性能指标** | 响应时间<500ms，并发>1000 | 性能测试报告 |
| **安全合规** | 无高危漏洞，符合等保要求 | 安全扫描报告 |
| **代码质量** | 测试覆盖率>80%，无严重缺陷 | 代码质量报告 |
| **文档完整** | 技术文档+用户文档+运维文档 | 文档审查确认 |
| **部署可用** | 一键部署成功，服务正常运行 | 部署验证测试 |

**最终交付清单**：
- [ ] 完整源代码（前端+后端+AI服务）
- [ ] Docker镜像和部署脚本
- [ ] 数据库初始化脚本
- [ ] 系统架构设计文档
- [ ] API接口文档
- [ ] 用户操作手册
- [ ] 系统运维手册
- [ ] 测试报告和质量报告
- [ ] 培训材料和演示视频
- [ ] 项目验收报告

---

## 总结

本架构设计与实施方案基于ChatGPT-5的整体方案设计，结合实际项目需求，制定了完整的两个月交付计划。方案涵盖：

1. **技术架构**：前后端分离+轻量微服务+AI智能引擎
2. **功能模块**：8大业务模块+完整的数据模型设计
3. **AI实现**：本地Ollama+Qwen3:32B+向量检索+混合匹配
4. **系统集成**：SSO/BPM适配+容器化部署+一键安装
5. **实施计划**：8周详细计划+团队配置+风险管控+质量保证

该方案技术成熟、架构合理、计划可行，能够在两个月内高质量交付光明科学城科技成果转化平台，实现"成果可展示、需求可发布、对接可追踪、服务可落地"的全链条功能目标。