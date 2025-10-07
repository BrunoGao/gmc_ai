# GMC平台架构重构计划

## 重构目标
基于"高质量、少造轮子"理念，实现：
1. 成果转化全链条 + AI智能匹配
2. 深业SSO与流程引擎对接
3. 最大化复用成熟组件和最佳实践

## 一、架构对比分析

### 当前架构问题
- **过度工程化**: 微服务拆分过细，增加复杂度
- **AI集成困难**: Java环境下NLP能力受限
- **开发效率低**: 大量重复CRUD代码
- **集成风险高**: 与深业系统耦合过紧

### 新架构优势
- **三层四域**: 清晰分层，职责明确
- **适配器模式**: 降低集成风险
- **成熟组件**: 减少80%轮子制造
- **低代码**: JSON Schema驱动表单

## 二、重构策略

### 1. 渐进式重构
```
Phase 1: 基础设施重构（Week 1-2）
├── PostgreSQL + pgvector 环境
├── AI服务独立部署 (FastAPI)
├── 统一UI组件库搭建
└── 适配器接口设计

Phase 2: 核心模块重构（Week 3-6）  
├── 用户权限 → Casbin + SSO适配器
├── 成果管理 → CRUD模板 + JSON Schema
├── 需求管理 → 同上
└── AI匹配 → 向量+关键词混排

Phase 3: 高级功能（Week 7-8）
├── 智能推荐系统
├── 数据看板（ECharts模板）
├── BPM流程适配
└── 压测与优化
```

### 2. 技术栈映射
| 层级 | 当前技术 | 目标技术 | 迁移策略 |
|------|----------|----------|----------|
| 前端UI | Element Plus | Element Plus + @ljwx/ui | 二次封装组件库 |
| 表单 | 手写Vue组件 | JSON Schema + Formily | 表单配置化 |
| 后端 | Spring Boot | Spring Boot + CRUD模板 | 代码生成器 |
| 数据库 | MySQL | PostgreSQL + pgvector | 数据迁移脚本 |
| AI服务 | Java集成 | Python FastAPI | 独立AI服务 |
| 搜索 | Elasticsearch | ES + pgvector混排 | 混合检索 |
| 权限 | Spring Security | Casbin | 策略外置 |
| 集成 | 直接调用 | 适配器模式 | 风险隔离 |

## 三、核心组件实现

### 1. 统一前端组件库

```typescript
// @ljwx/ui 组件库结构
├── LSearchBar     // 统一搜索条
├── LCard          // 标准卡片
├── LTable         // 配置化表格  
├── LFormPro       // JSON Schema表单
├── LUpload        // 文件上传
├── LSelect        // 选择器增强
└── LDialog        // 对话框模板
```

### 2. JSON Schema驱动表单

```javascript
// 成果发布表单Schema
const achievementSchema = {
  type: "object",
  properties: {
    title: { type: "string", title: "成果名称", required: true },
    category: { 
      type: "string", 
      title: "技术领域",
      enum: ["AI", "生物技术", "新材料"],
      widget: "select"
    },
    description: { 
      type: "string", 
      title: "详细描述",
      widget: "textarea",
      maxLength: 2000
    },
    maturity: {
      type: "integer",
      title: "成熟度等级", 
      minimum: 1,
      maximum: 9,
      widget: "slider"
    }
  }
}

// 自动渲染表单，无需写Vue组件
<LFormPro :schema="achievementSchema" @submit="handleSubmit" />
```

### 3. AI服务架构

```python
# FastAPI AI服务
@app.post("/api/match/hybrid")
async def hybrid_match(request: MatchRequest):
    """混合匹配：向量 + 关键词 + 结构化"""
    
    # 1. 向量检索 (语义匹配)
    vector_results = await vector_search(
        query=request.requirement_text,
        top_k=100
    )
    
    # 2. 关键词检索 (精确匹配)  
    keyword_results = await es_search(
        query=request.requirement_text,
        filters=request.filters
    )
    
    # 3. 混排算法
    final_results = await rerank_results(
        vector_results, keyword_results,
        weights={"semantic": 0.6, "keyword": 0.2, "field": 0.15, "recency": 0.05}
    )
    
    return {"matches": final_results}

@app.post("/api/ai/explain")  
async def explain_match(requirement_id: int, achievement_id: int):
    """生成匹配解释"""
    explanation = await generate_explanation(
        requirement_id, achievement_id,
        template="为什么推荐这个成果：\n1. 技术匹配度：{tech_score}\n2. 应用场景：{scenario_match}\n3. 成熟度：{maturity_match}"
    )
    return {"explanation": explanation}
```

### 4. 适配器模式

```java
// SSO适配器接口
public interface SsoAdapter {
    UserInfo exchangeTicket(String ticket);
    boolean validateToken(String token);
    void logout(String token);
}

// 深业SSO适配器
@Component("shenyeSsoAdapter")
public class ShenyeSsoAdapter implements SsoAdapter {
    @Override
    public UserInfo exchangeTicket(String ticket) {
        // 调用深业SSO接口
        return shenyeSsoClient.validate(ticket);
    }
}

// Keycloak适配器（本地开发）
@Component("keycloakSsoAdapter") 
public class KeycloakSsoAdapter implements SsoAdapter {
    // 本地开发用Keycloak模拟
}

// 使用
@Autowired
@Qualifier("${sso.adapter.type:keycloak}SsoAdapter")
private SsoAdapter ssoAdapter;
```

## 四、实施计划

### Week 1-2: 基础重构
- [ ] PostgreSQL + pgvector环境搭建
- [ ] AI服务框架搭建（FastAPI）
- [ ] 前端组件库基础版本
- [ ] 适配器接口定义

### Week 3-4: 核心模块  
- [ ] 用户权限模块（Casbin + SSO适配器）
- [ ] CRUD代码生成器
- [ ] JSON Schema表单引擎
- [ ] 基础数据迁移

### Week 5-6: AI能力
- [ ] 向量数据库集成
- [ ] 混合检索算法
- [ ] 智能匹配接口
- [ ] 解释生成服务

### Week 7-8: 完善优化
- [ ] 数据看板（ECharts模板）
- [ ] BPM流程适配器
- [ ] 性能测试与优化
- [ ] 文档与交付

## 五、成功标准

### 开发效率提升
- 表单开发时间减少 70%（JSON Schema驱动）
- CRUD页面开发时间减少 60%（代码生成）
- 组件复用率提升到 80%

### 系统性能目标
- AI匹配响应时间 < 2秒
- 向量检索支持百万级数据  
- 混合检索准确率 > 85%
- 系统可用性 > 99.5%

### 集成风险控制
- SSO集成失败时自动降级
- BPM集成失败时使用内置流程
- AI服务故障时降级为规则匹配

## 六、风险预案

### 技术风险
1. **pgvector性能不达预期** → 降级为独立Milvus
2. **Ollama模型效果差** → 替换为ChatGLM或Claude API
3. **深业系统对接困难** → 使用Mock接口先开发

### 进度风险
1. **AI功能复杂度超预期** → 分期实现，先上规则匹配
2. **前端重构工作量大** → 保留现有页面，新功能用新组件
3. **数据迁移问题** → 双写方案，渐进式切换

通过这个重构计划，我们能够在保证质量的前提下，快速交付一个现代化的科技成果转化平台。