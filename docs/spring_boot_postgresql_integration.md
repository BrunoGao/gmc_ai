# Spring Boot PostgreSQL 集成配置

## 数据源配置更新

### application.yml 配置示例

```yaml
spring:
  application:
    name: gmc-platform
  
  # PostgreSQL 数据源配置
  datasource:
    type: com.zaxxer.hikari.HikariDataSource
    driver-class-name: org.postgresql.Driver
    url: jdbc:postgresql://localhost:5432/gmc_platform?useSSL=true&serverTimezone=Asia/Shanghai&allowMultiQueries=true
    username: gmc_app
    password: GMC@App!2024
    
    # HikariCP 连接池配置
    hikari:
      minimum-idle: 5
      maximum-pool-size: 50
      auto-commit: true
      idle-timeout: 30000
      pool-name: GMCHikariCP
      max-lifetime: 900000
      connection-timeout: 30000
      connection-test-query: SELECT 1
      leak-detection-threshold: 60000

  # JPA 配置
  jpa:
    database: postgresql
    database-platform: org.hibernate.dialect.PostgreSQLDialect
    hibernate:
      ddl-auto: validate
      naming:
        physical-strategy: org.hibernate.boot.model.naming.SnakeCasePhysicalNamingStrategy
    show-sql: false
    properties:
      hibernate:
        format_sql: true
        use_sql_comments: true
        jdbc:
          batch_size: 50
          batch_versioned_data: true
        order_inserts: true
        order_updates: true
        connection:
          provider_disables_autocommit: true

  # Redis 配置
  redis:
    host: localhost
    port: 6379
    database: 0
    timeout: 2000ms
    lettuce:
      pool:
        max-active: 200
        max-wait: -1ms
        max-idle: 10
        min-idle: 0

# 监控配置
management:
  endpoints:
    web:
      exposure:
        include: "*"
  endpoint:
    health:
      show-details: always
  metrics:
    export:
      prometheus:
        enabled: true

# 向量搜索配置
vector:
  search:
    enabled: true
    model: qwen3-32b-embed
    dimension: 4096
    similarity-threshold: 0.7
    batch-size: 100

# 全文检索配置
fulltext:
  search:
    enabled: true
    language: simple
    rank-threshold: 0.1

# AI 服务配置
ai:
  service:
    ollama:
      base-url: http://localhost:11434
      model: qwen3:32b
      timeout: 30000
      max-tokens: 4096

# 日志配置
logging:
  level:
    com.gmc: DEBUG
    org.springframework.web: INFO
    org.hibernate.SQL: DEBUG
    org.hibernate.type.descriptor.sql.BasicBinder: TRACE
  pattern:
    file: "%d{yyyy-MM-dd HH:mm:ss.SSS} [%thread] %-5level [%X{traceId}] %logger{36} - %msg%n"
    console: "%clr(%d{yyyy-MM-dd HH:mm:ss.SSS}){faint} %clr([%thread]){magenta} %clr(%-5level){blue} %clr([%X{traceId}]){yellow} %clr(%logger{36}){cyan} %clr(-){faint} %msg%n"
```

## 依赖配置更新

### pom.xml 依赖添加

```xml
<!-- PostgreSQL 驱动 -->
<dependency>
    <groupId>org.postgresql</groupId>
    <artifactId>postgresql</artifactId>
    <scope>runtime</scope>
</dependency>

<!-- 向量数据库支持 -->
<dependency>
    <groupId>com.pgvector</groupId>
    <artifactId>pgvector</artifactId>
    <version>0.1.4</version>
</dependency>

<!-- JSON 处理 -->
<dependency>
    <groupId>io.hypersistence</groupId>
    <artifactId>hypersistence-utils-hibernate-60</artifactId>
    <version>3.6.0</version>
</dependency>

<!-- 全文检索支持 -->
<dependency>
    <groupId>org.hibernate</groupId>
    <artifactId>hibernate-search-mapper-orm</artifactId>
    <version>6.2.2.Final</version>
</dependency>
```

## 实体类更新示例

### 向量嵌入实体

```java
@Entity
@Table(name = "embedding", schema = "gmc")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class EmbeddingEntity {
    
    @EmbeddedId
    private EmbeddingId id;
    
    @Column(name = "dim", nullable = false)
    private Integer dimension;
    
    @Type(type = "com.pgvector.PGvector")
    @Column(name = "vec", nullable = false, columnDefinition = "vector")
    private PGvector vector;
    
    @Column(name = "updated_at")
    private OffsetDateTime updatedAt;
    
    @Embeddable
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class EmbeddingId implements Serializable {
        @Column(name = "biz_type")
        private Short bizType;
        
        @Column(name = "biz_id")
        private Long bizId;
        
        @Column(name = "model")
        private String model;
    }
}
```

### 科技成果实体更新

```java
@Entity
@Table(name = "tech_achievement", schema = "gmc")
@Data
@EqualsAndHashCode(callSuper = true)
public class TechAchievementEntity extends BaseEntity {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "title", length = 200, nullable = false)
    private String title;
    
    @Column(name = "abstract", length = 1000)
    private String abstractText;
    
    @Type(type = "com.vladmihalcea.hibernate.type.json.JsonType")
    @Column(name = "tech_fields", columnDefinition = "jsonb")
    private List<String> techFields;
    
    @Column(name = "keywords")
    private String keywords;
    
    // 全文检索向量
    @Column(name = "doc_tsvector", columnDefinition = "tsvector")
    private String docTsvector;
    
    @Column(name = "maturity_level")
    private Short maturityLevel;
    
    @Column(name = "status")
    private Short status;
    
    @Column(name = "audit_status")
    private Short auditStatus;
    
    // 关联向量嵌入
    @OneToMany(mappedBy = "id.bizId", fetch = FetchType.LAZY)
    @Where(clause = "biz_type = 1")
    private List<EmbeddingEntity> embeddings;
}
```

## 数据访问层实现

### 向量搜索 Repository

```java
@Repository
public interface VectorSearchRepository extends JpaRepository<EmbeddingEntity, EmbeddingEntity.EmbeddingId> {
    
    @Query(value = """
        SELECT e.biz_id as achievement_id,
               a.title,
               (1 - (e.vec <=> cast(:queryVector as vector))) as similarity_score
        FROM gmc.embedding e
        JOIN gmc.tech_achievement a ON a.id = e.biz_id
        WHERE e.biz_type = 1 
          AND e.model = :model
          AND a.status = 2 
          AND a.audit_status = 2
        ORDER BY e.vec <=> cast(:queryVector as vector)
        LIMIT :limit
        """, nativeQuery = true)
    List<Object[]> findSimilarAchievements(
        @Param("queryVector") String queryVector,
        @Param("model") String model,
        @Param("limit") int limit
    );
    
    @Query(value = """
        SELECT * FROM vector_search_with_filters(
            :requirementId, :model, :limit, :semanticWeight, 
            :fieldWeight, :maturityWeight, :timeWeight
        )
        """, nativeQuery = true)
    List<Object[]> vectorSearchWithFilters(
        @Param("requirementId") Long requirementId,
        @Param("model") String model,
        @Param("limit") Integer limit,
        @Param("semanticWeight") BigDecimal semanticWeight,
        @Param("fieldWeight") BigDecimal fieldWeight,
        @Param("maturityWeight") BigDecimal maturityWeight,
        @Param("timeWeight") BigDecimal timeWeight
    );
}
```

### 全文检索 Repository

```java
@Repository
public interface AchievementSearchRepository extends JpaRepository<TechAchievementEntity, Long> {
    
    @Query(value = """
        SELECT * FROM search_achievements_fulltext(
            :keyword, :categoryId, :maturityMin, :maturityMax, :limit, :offset
        )
        """, nativeQuery = true)
    List<Object[]> fullTextSearch(
        @Param("keyword") String keyword,
        @Param("categoryId") Long categoryId,
        @Param("maturityMin") Integer maturityMin,
        @Param("maturityMax") Integer maturityMax,
        @Param("limit") Integer limit,
        @Param("offset") Integer offset
    );
    
    @Query(value = """
        SELECT * FROM search_achievements_fuzzy(:keyword, :threshold, :limit)
        """, nativeQuery = true)
    List<Object[]> fuzzySearch(
        @Param("keyword") String keyword,
        @Param("threshold") Double threshold,
        @Param("limit") Integer limit
    );
}
```

## 服务层实现

### 向量搜索服务

```java
@Service
@Slf4j
public class VectorSearchService {
    
    @Autowired
    private VectorSearchRepository vectorSearchRepository;
    
    @Autowired
    private AIService aiService;
    
    @Value("${vector.search.model}")
    private String defaultModel;
    
    @Value("${vector.search.similarity-threshold}")
    private double similarityThreshold;
    
    /**
     * 语义相似搜索
     */
    public List<AchievementSearchResult> semanticSearch(String queryText, int limit) {
        try {
            // 1. 生成查询向量
            PGvector queryVector = aiService.generateEmbedding(queryText, defaultModel);
            
            // 2. 执行向量搜索
            List<Object[]> results = vectorSearchRepository.findSimilarAchievements(
                queryVector.toString(), defaultModel, limit
            );
            
            // 3. 转换结果
            return results.stream()
                .filter(row -> ((Number) row[2]).doubleValue() >= similarityThreshold)
                .map(this::mapToSearchResult)
                .collect(Collectors.toList());
                
        } catch (Exception e) {
            log.error("语义搜索失败: {}", e.getMessage(), e);
            return Collections.emptyList();
        }
    }
    
    /**
     * 混合搜索（语义 + 结构化过滤）
     */
    public List<AchievementSearchResult> hybridSearch(HybridSearchRequest request) {
        try {
            List<Object[]> results = vectorSearchRepository.vectorSearchWithFilters(
                request.getRequirementId(),
                defaultModel,
                request.getLimit(),
                request.getSemanticWeight(),
                request.getFieldWeight(),
                request.getMaturityWeight(),
                request.getTimeWeight()
            );
            
            return results.stream()
                .map(this::mapToHybridSearchResult)
                .collect(Collectors.toList());
                
        } catch (Exception e) {
            log.error("混合搜索失败: {}", e.getMessage(), e);
            return Collections.emptyList();
        }
    }
    
    private AchievementSearchResult mapToSearchResult(Object[] row) {
        return AchievementSearchResult.builder()
            .achievementId(((Number) row[0]).longValue())
            .title((String) row[1])
            .similarityScore(((Number) row[2]).doubleValue())
            .build();
    }
    
    private AchievementSearchResult mapToHybridSearchResult(Object[] row) {
        return AchievementSearchResult.builder()
            .achievementId(((Number) row[0]).longValue())
            .title((String) row[1])
            .semanticScore(((Number) row[2]).doubleValue())
            .fieldMatchScore(((Number) row[3]).doubleValue())
            .maturityScore(((Number) row[4]).doubleValue())
            .timeScore(((Number) row[5]).doubleValue())
            .finalScore(((Number) row[6]).doubleValue())
            .build();
    }
}
```

### AI 服务集成

```java
@Service
@Slf4j
public class AIService {
    
    @Value("${ai.service.ollama.base-url}")
    private String ollamaBaseUrl;
    
    @Value("${ai.service.ollama.timeout}")
    private int timeout;
    
    @Autowired
    private RestTemplate restTemplate;
    
    @Autowired
    private EmbeddingRepository embeddingRepository;
    
    /**
     * 生成文本向量嵌入
     */
    public PGvector generateEmbedding(String text, String model) {
        try {
            // 构建请求
            Map<String, Object> request = Map.of(
                "model", model,
                "prompt", text
            );
            
            // 调用 Ollama API
            String url = ollamaBaseUrl + "/api/embeddings";
            Map<String, Object> response = restTemplate.postForObject(url, request, Map.class);
            
            // 解析向量
            @SuppressWarnings("unchecked")
            List<Double> embedding = (List<Double>) response.get("embedding");
            
            // 转换为 PGvector
            float[] floatArray = embedding.stream()
                .map(Double::floatValue)
                .collect(Collectors.toList())
                .toArray(new Float[0]);
                
            return new PGvector(floatArray);
            
        } catch (Exception e) {
            log.error("生成向量嵌入失败: {}", e.getMessage(), e);
            throw new ServiceException("向量生成失败", e);
        }
    }
    
    /**
     * 批量保存向量嵌入
     */
    @Transactional
    public void saveEmbeddings(List<EmbeddingEntity> embeddings) {
        try {
            embeddingRepository.saveAll(embeddings);
            log.info("批量保存 {} 个向量嵌入", embeddings.size());
        } catch (Exception e) {
            log.error("保存向量嵌入失败: {}", e.getMessage(), e);
            throw new ServiceException("向量保存失败", e);
        }
    }
}
```

## 数据库健康检查

### 健康检查指示器

```java
@Component
public class PostgreSQLHealthIndicator implements HealthIndicator {
    
    @Autowired
    private DataSource dataSource;
    
    @Override
    public Health health() {
        try (Connection connection = dataSource.getConnection()) {
            // 检查数据库连接
            if (connection.isValid(3)) {
                // 检查 pgvector 扩展
                boolean pgvectorAvailable = checkPgVectorExtension(connection);
                
                // 检查业务表
                int tableCount = checkBusinessTables(connection);
                
                return Health.up()
                    .withDetail("database", "PostgreSQL")
                    .withDetail("pgvector", pgvectorAvailable ? "available" : "unavailable")
                    .withDetail("tables", tableCount)
                    .build();
            } else {
                return Health.down()
                    .withDetail("error", "Database connection invalid")
                    .build();
            }
        } catch (Exception e) {
            return Health.down()
                .withDetail("error", e.getMessage())
                .build();
        }
    }
    
    private boolean checkPgVectorExtension(Connection connection) throws SQLException {
        String sql = "SELECT 1 FROM pg_extension WHERE extname = 'vector'";
        try (PreparedStatement stmt = connection.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next();
        }
    }
    
    private int checkBusinessTables(Connection connection) throws SQLException {
        String sql = "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'gmc'";
        try (PreparedStatement stmt = connection.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }
}
```

## 配置类

### 数据源配置

```java
@Configuration
@EnableJpaRepositories(basePackages = "com.gmc.platform.repository")
@EnableTransactionManagement
public class DatabaseConfig {
    
    @Bean
    @Primary
    @ConfigurationProperties("spring.datasource.hikari")
    public HikariDataSource dataSource() {
        return DataSourceBuilder.create().type(HikariDataSource.class).build();
    }
    
    @Bean
    public PlatformTransactionManager transactionManager(EntityManagerFactory emf) {
        return new JpaTransactionManager(emf);
    }
    
    @Bean
    public RestTemplate restTemplate() {
        RestTemplate restTemplate = new RestTemplate();
        
        // 设置超时
        RequestConfig config = RequestConfig.custom()
            .setConnectTimeout(30000)
            .setSocketTimeout(30000)
            .build();
            
        HttpComponentsClientHttpRequestFactory factory = new HttpComponentsClientHttpRequestFactory();
        factory.setHttpClient(HttpClientBuilder.create().setDefaultRequestConfig(config).build());
        restTemplate.setRequestFactory(factory);
        
        return restTemplate;
    }
}
```

这套配置提供了完整的 Spring Boot 与 PostgreSQL + pgvector 的集成方案，包括向量搜索、全文检索、健康检查等功能。