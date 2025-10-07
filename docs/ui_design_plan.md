# 光明科学城科技成果转化平台UI设计方案

## 前言

本文档作为光明科学城科技成果转化平台的UI设计指导方案，旨在建立统一的视觉设计语言和前端实现标准。方案基于企业级设计理念，融合科技创新元素，确保平台既具备专业的政企级形象，又能提供优良的用户体验。

---

## 1. 设计理念与风格系统

### 1.1 设计原则

#### 1.1.1 核心设计理念

**科技创新引领**
- 以科技蓝为主色调，体现创新科技属性
- 运用几何线条和现代化元素强化科技感
- 通过数据可视化展现平台的智能化特征

**简洁专业高效**
- 采用极简设计语言，突出内容核心
- 遵循一致性原则，确保界面元素统一
- 优化信息层级，提升操作效率

**稳重可信赖**
- 符合政企级审美标准
- 注重视觉平衡与对称美感
- 建立权威性的品牌形象

#### 1.1.2 视觉风格定位

```
设计风格矩阵：
科技感     ████████████░░ 85%
专业性     █████████████░ 90%
现代感     ██████████████ 95%
亲和力     ████████░░░░░░ 65%
创新性     ███████████░░░ 80%
```

### 1.2 色彩系统

#### 1.2.1 主色彩方案

```scss
// 主色系 - 科技蓝系
$primary-100: #E3F2FD;    // 浅蓝背景
$primary-200: #BBDEFB;    // 浅蓝边框
$primary-300: #90CAF9;    // 浅蓝悬浮
$primary-400: #42A5F5;    // 常规蓝色
$primary-500: #1976D2;    // 主品牌蓝
$primary-600: #1565C0;    // 深品牌蓝
$primary-700: #0D47A1;    // 深蓝强调
$primary-800: #0A3A87;    // 极深蓝
$primary-900: #062E6D;    // 最深蓝

// 辅助色系
$success: #4CAF50;        // 成功绿
$warning: #FF9800;        // 警告橙  
$error: #F44336;          // 错误红
$info: #00BCD4;           // 信息青

// 中性色系
$gray-50: #FAFAFA;        // 背景白
$gray-100: #F5F5F5;      // 浅灰背景
$gray-200: #EEEEEE;      // 边框灰
$gray-300: #E0E0E0;      // 分割线
$gray-400: #BDBDBD;      // 占位符
$gray-500: #9E9E9E;      // 次要文字
$gray-600: #757575;      // 常规文字
$gray-700: #616161;      // 重要文字  
$gray-800: #424242;      // 标题文字
$gray-900: #212121;      // 主要文字
```

#### 1.2.2 渐变色彩应用

```scss
// 科技渐变 - 用于数据大屏和强调元素
$gradient-primary: linear-gradient(135deg, #1976D2 0%, #42A5F5 100%);
$gradient-tech: linear-gradient(135deg, #0D47A1 0%, #00BCD4 50%, #1976D2 100%);
$gradient-card: linear-gradient(135deg, rgba(25,118,210,0.05) 0%, rgba(66,165,245,0.02) 100%);

// 状态渐变
$gradient-success: linear-gradient(135deg, #4CAF50 0%, #8BC34A 100%);
$gradient-warning: linear-gradient(135deg, #FF9800 0%, #FFC107 100%);
$gradient-error: linear-gradient(135deg, #F44336 0%, #E57373 100%);
```

### 1.3 字体系统

#### 1.3.1 字体族定义

```scss
// 字体族
$font-family-primary: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', 'Helvetica Neue', Helvetica, Arial, sans-serif;
$font-family-mono: 'SFMono-Regular', Consolas, 'Liberation Mono', Menlo, Courier, monospace;
$font-family-number: 'DIN Alternate', 'Helvetica Neue', Arial, sans-serif;

// 字体权重
$font-weight-light: 300;
$font-weight-normal: 400;
$font-weight-medium: 500;
$font-weight-semibold: 600;
$font-weight-bold: 700;
```

#### 1.3.2 字号层级系统

```scss
// 字体大小层级
$font-size-xs: 12px;      // 辅助文字
$font-size-sm: 14px;      // 常规文字
$font-size-base: 16px;    // 基础文字
$font-size-lg: 18px;      // 重要文字
$font-size-xl: 20px;      // 小标题
$font-size-2xl: 24px;     // 中标题
$font-size-3xl: 28px;     // 大标题
$font-size-4xl: 32px;     // 主标题
$font-size-5xl: 40px;     // 特大标题

// 行高定义
$line-height-tight: 1.2;
$line-height-normal: 1.5;
$line-height-relaxed: 1.6;
$line-height-loose: 1.8;
```

### 1.4 间距与布局系统

#### 1.4.1 间距规范

```scss
// 间距系统 (8px基准)
$spacing-0: 0;
$spacing-1: 4px;
$spacing-2: 8px;
$spacing-3: 12px;
$spacing-4: 16px;
$spacing-5: 20px;
$spacing-6: 24px;
$spacing-8: 32px;
$spacing-10: 40px;
$spacing-12: 48px;
$spacing-16: 64px;
$spacing-20: 80px;
$spacing-24: 96px;

// 组件尺寸
$component-height-xs: 24px;
$component-height-sm: 32px;
$component-height-base: 40px;
$component-height-lg: 48px;
$component-height-xl: 56px;
```

#### 1.4.2 圆角与阴影

```scss
// 圆角规范
$border-radius-xs: 2px;
$border-radius-sm: 4px;
$border-radius-base: 6px;
$border-radius-lg: 8px;
$border-radius-xl: 12px;
$border-radius-2xl: 16px;
$border-radius-full: 50%;

// 阴影系统
$shadow-xs: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
$shadow-sm: 0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px 0 rgba(0, 0, 0, 0.06);
$shadow-base: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
$shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
$shadow-xl: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);

// 特殊阴影
$shadow-glow: 0 0 20px rgba(25, 118, 210, 0.3);
$shadow-card: 0 2px 8px rgba(0, 0, 0, 0.08);
$shadow-modal: 0 8px 32px rgba(0, 0, 0, 0.12);
```

---

## 2. 信息架构设计

### 2.1 导航结构

#### 2.1.1 顶部导航架构

```
顶部导航栏 (Header)
├── 左侧品牌区
│   ├── 深业集团Logo
│   ├── 平台名称：光明科学城科技成果转化平台
│   └── 版本标识
├── 中央搜索区
│   ├── 智能搜索框 (全局搜索)
│   ├── 搜索类型切换 (成果/需求/机构/专家)
│   └── 高级搜索入口
└── 右侧用户区
    ├── 消息通知
    ├── 用户头像下拉菜单
    │   ├── 个人中心
    │   ├── 我的收藏
    │   ├── 系统设置
    │   └── 退出登录
    └── 主题切换 (明/暗模式)
```

#### 2.1.2 侧边导航架构

```
主导航菜单 (Sidebar)
├── 首页概览
│   └── 平台数据概览
├── 科技资源
│   ├── 成果展示
│   ├── 专家库
│   ├── 专利库
│   └── 技术库
├── 需求中心  
│   ├── 需求广场
│   ├── 发布需求
│   ├── 我的需求
│   └── 匹配推荐
├── 生态机构
│   ├── 科研院所
│   ├── 高等院校
│   ├── 企业机构
│   └── 服务机构
├── 服务中心
│   ├── 在线咨询
│   ├── 专家对接
│   ├── 技术评估
│   └── 知识产权
├── 技术经纪
│   ├── 经纪人中心
│   ├── 撮合记录
│   ├── 进度跟踪
│   └── 成交统计
├── 活动中心
│   ├── 路演活动
│   ├── 论坛会议
│   ├── 培训课程
│   └── 展览展示
└── 资讯中心
    ├── 政策解读
    ├── 行业动态
    ├── 技术前沿
    └── 成果案例
```

### 2.2 页面布局规范

#### 2.2.1 标准页面布局

```html
<!-- 标准页面布局结构 -->
<div class="ljwx-layout">
  <!-- 顶部导航 -->
  <header class="ljwx-header">
    <div class="ljwx-header__brand">...</div>
    <div class="ljwx-header__search">...</div>
    <div class="ljwx-header__user">...</div>
  </header>
  
  <!-- 主体内容区 -->
  <div class="ljwx-main">
    <!-- 侧边导航 -->
    <aside class="ljwx-sidebar">...</aside>
    
    <!-- 内容区域 -->
    <main class="ljwx-content">
      <!-- 面包屑导航 -->
      <nav class="ljwx-breadcrumb">...</nav>
      
      <!-- 页面标题区 -->
      <header class="ljwx-page-header">...</header>
      
      <!-- 内容主体 -->
      <div class="ljwx-page-content">...</div>
    </main>
  </div>
</div>
```

#### 2.2.2 响应式断点

```scss
// 响应式断点定义
$breakpoint-xs: 576px;
$breakpoint-sm: 768px;
$breakpoint-md: 992px;
$breakpoint-lg: 1200px;
$breakpoint-xl: 1400px;
$breakpoint-xxl: 1600px;

// 响应式混合器
@mixin respond-to($breakpoint) {
  @if $breakpoint == xs {
    @media (max-width: #{$breakpoint-xs - 1px}) { @content; }
  }
  @if $breakpoint == sm {
    @media (min-width: #{$breakpoint-sm}) { @content; }
  }
  @if $breakpoint == md {
    @media (min-width: #{$breakpoint-md}) { @content; }
  }
  @if $breakpoint == lg {
    @media (min-width: #{$breakpoint-lg}) { @content; }
  }
  @if $breakpoint == xl {
    @media (min-width: #{$breakpoint-xl}) { @content; }
  }
}
```

---

## 3. 核心页面设计方案

### 3.1 首页设计

#### 3.1.1 首页布局结构

```
首页布局 (Home Layout)
├── Hero区域 (高度: 480px)
│   ├── 背景: 科技感渐变 + 几何元素
│   ├── 主标题: "智能连接科技创新，高效推动成果转化"
│   ├── 副标题: 平台功能描述
│   ├── 核心数据展示 (成果数量、需求数量、撮合成功数、注册用户数)
│   └── 快速搜索框 (全局智能搜索)
├── 功能导航区 (高度: 200px)
│   ├── 8个主功能模块图标导航
│   ├── 每个功能卡片: 图标 + 名称 + 描述
│   └── 悬浮动效: scale(1.05) + shadow增强
├── 数据看板区 (高度: 360px)
│   ├── 实时数据可视化
│   ├── 成果分布地图 (热力图)
│   ├── 行业分布饼图
│   ├── 月度成交趋势图
│   └── 活跃度统计柱状图
├── 推荐内容区 (高度: 600px)
│   ├── 热门成果推荐 (横向卡片滚动)
│   ├── 最新需求展示 (卡片网格)
│   ├── 成功案例展示 (图文混排)
│   └── 即将举行的活动
└── 底部信息区
    ├── 平台优势介绍
    ├── 合作伙伴展示
    ├── 联系方式
    └── 版权信息
```

#### 3.1.2 首页核心组件

```vue
<!-- 首页Hero组件 -->
<template>
  <section class="ljwx-hero">
    <div class="ljwx-hero__background">
      <div class="ljwx-hero__particles"></div>
    </div>
    
    <div class="ljwx-hero__content">
      <h1 class="ljwx-hero__title">
        智能连接科技创新，<br>
        高效推动成果转化
      </h1>
      <p class="ljwx-hero__subtitle">
        基于AI智能匹配的科技成果转化平台，让创新更快落地
      </p>
      
      <!-- 核心数据展示 -->
      <div class="ljwx-hero__stats">
        <div class="ljwx-stat-item" v-for="stat in stats" :key="stat.key">
          <div class="ljwx-stat-item__value">{{ stat.value }}</div>
          <div class="ljwx-stat-item__label">{{ stat.label }}</div>
        </div>
      </div>
      
      <!-- 搜索框 -->
      <div class="ljwx-hero__search">
        <LjwxSearchBar 
          v-model="searchQuery"
          :placeholder="'搜索成果、需求、专家、机构...'"
          :suggestions="searchSuggestions"
          @search="handleSearch"
        />
      </div>
    </div>
  </section>
</template>

<style lang="scss">
.ljwx-hero {
  position: relative;
  height: 480px;
  background: $gradient-tech;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  
  &__background {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    opacity: 0.1;
  }
  
  &__content {
    position: relative;
    z-index: 2;
    text-align: center;
    color: white;
    max-width: 1200px;
    padding: 0 $spacing-6;
  }
  
  &__title {
    font-size: $font-size-5xl;
    font-weight: $font-weight-bold;
    line-height: $line-height-tight;
    margin-bottom: $spacing-6;
    
    @include respond-to(md) {
      font-size: $font-size-4xl;
    }
  }
  
  &__subtitle {
    font-size: $font-size-xl;
    opacity: 0.9;
    margin-bottom: $spacing-10;
    line-height: $line-height-relaxed;
  }
  
  &__stats {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
    gap: $spacing-8;
    margin-bottom: $spacing-10;
    max-width: 800px;
    margin-left: auto;
    margin-right: auto;
  }
}

.ljwx-stat-item {
  text-align: center;
  
  &__value {
    font-size: $font-size-3xl;
    font-weight: $font-weight-bold;
    font-family: $font-family-number;
    color: #FFF;
    margin-bottom: $spacing-1;
  }
  
  &__label {
    font-size: $font-size-sm;
    opacity: 0.8;
    color: rgba(255, 255, 255, 0.8);
  }
}
</style>
```

### 3.2 科技资源模块设计

#### 3.2.1 成果展示页面布局

```
科技资源页面 (Resource Page)
├── 页面头部区 (高度: 120px)
│   ├── 面包屑导航
│   ├── 页面标题 + 统计数字
│   ├── 视图切换 (网格/列表)
│   └── 批量操作按钮组
├── 筛选区域 (高度: 80px)
│   ├── 快速筛选标签
│   ├── 高级筛选展开按钮
│   ├── 排序方式选择器
│   └── 搜索框 (局部搜索)
├── 高级筛选面板 (展开时显示)
│   ├── 技术领域多选
│   ├── 成熟度级别
│   ├── 所属机构
│   ├── 发布时间范围
│   ├── 投资规模范围
│   └── 合作方式
├── 内容展示区 (自适应高度)
│   ├── 成果卡片网格 (响应式)
│   ├── 每个卡片包含:
│   │   ├── 成果缩略图
│   │   ├── 成果标题
│   │   ├── 成果简介
│   │   ├── 技术标签
│   │   ├── 成熟度指示器
│   │   ├── 发布机构
│   │   ├── 发布时间
│   │   └── 操作按钮 (查看详情/收藏/对接)
│   └── 加载更多/分页组件
└── 右侧信息栏 (宽度: 320px)
    ├── AI智能推荐
    ├── 热门成果
    ├── 相关活动
    └── 统计信息
```

#### 3.2.2 成果卡片组件设计

```vue
<!-- 成果卡片组件 -->
<template>
  <div class="ljwx-resource-card" @click="handleCardClick">
    <!-- 卡片头部图片 -->
    <div class="ljwx-resource-card__header">
      <img 
        :src="resource.thumbnail || defaultThumbnail" 
        :alt="resource.title"
        class="ljwx-resource-card__image"
      />
      <div class="ljwx-resource-card__overlay">
        <div class="ljwx-resource-card__tags">
          <LjwxTag 
            v-for="tag in resource.tags.slice(0, 2)" 
            :key="tag.id"
            :type="tag.type"
            size="small"
          >
            {{ tag.name }}
          </LjwxTag>
        </div>
        <div class="ljwx-resource-card__actions">
          <LjwxButton 
            type="primary" 
            size="small" 
            icon="view"
            @click.stop="viewDetail"
          >
            查看
          </LjwxButton>
          <LjwxButton 
            type="default" 
            size="small" 
            icon="favorite"
            @click.stop="toggleFavorite"
          >
            {{ resource.isFavorited ? '已收藏' : '收藏' }}
          </LjwxButton>
        </div>
      </div>
    </div>
    
    <!-- 卡片内容 -->
    <div class="ljwx-resource-card__content">
      <h3 class="ljwx-resource-card__title" :title="resource.title">
        {{ resource.title }}
      </h3>
      <p class="ljwx-resource-card__description">
        {{ resource.description }}
      </p>
      
      <!-- 成熟度指示器 -->
      <div class="ljwx-resource-card__maturity">
        <span class="ljwx-resource-card__maturity-label">成熟度:</span>
        <LjwxMaturityIndicator :level="resource.maturityLevel" />
      </div>
      
      <!-- 底部信息 -->
      <div class="ljwx-resource-card__footer">
        <div class="ljwx-resource-card__institution">
          <LjwxAvatar 
            :src="resource.institution.logo" 
            :name="resource.institution.name"
            size="small"
          />
          <span>{{ resource.institution.name }}</span>
        </div>
        <div class="ljwx-resource-card__meta">
          <time>{{ formatDate(resource.publishedAt) }}</time>
          <span class="ljwx-resource-card__views">
            {{ resource.viewCount }}次浏览
          </span>
        </div>
      </div>
    </div>
  </div>
</template>

<style lang="scss">
.ljwx-resource-card {
  background: #fff;
  border-radius: $border-radius-lg;
  overflow: hidden;
  box-shadow: $shadow-card;
  transition: all 0.3s ease;
  cursor: pointer;
  height: 100%;
  display: flex;
  flex-direction: column;
  
  &:hover {
    transform: translateY(-2px);
    box-shadow: $shadow-lg;
    
    .ljwx-resource-card__overlay {
      opacity: 1;
    }
  }
  
  &__header {
    position: relative;
    height: 200px;
    overflow: hidden;
  }
  
  &__image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.3s ease;
    
    .ljwx-resource-card:hover & {
      transform: scale(1.05);
    }
  }
  
  &__overlay {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(0, 0, 0, 0.7);
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    padding: $spacing-4;
    opacity: 0;
    transition: opacity 0.3s ease;
  }
  
  &__tags {
    display: flex;
    gap: $spacing-2;
    flex-wrap: wrap;
  }
  
  &__actions {
    display: flex;
    gap: $spacing-3;
    justify-content: center;
  }
  
  &__content {
    padding: $spacing-5;
    flex: 1;
    display: flex;
    flex-direction: column;
  }
  
  &__title {
    font-size: $font-size-lg;
    font-weight: $font-weight-semibold;
    color: $gray-800;
    margin-bottom: $spacing-3;
    line-height: $line-height-tight;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }
  
  &__description {
    color: $gray-600;
    line-height: $line-height-relaxed;
    margin-bottom: $spacing-4;
    display: -webkit-box;
    -webkit-line-clamp: 3;
    -webkit-box-orient: vertical;
    overflow: hidden;
    flex: 1;
  }
  
  &__maturity {
    display: flex;
    align-items: center;
    gap: $spacing-2;
    margin-bottom: $spacing-4;
    
    &-label {
      font-size: $font-size-sm;
      color: $gray-500;
    }
  }
  
  &__footer {
    border-top: 1px solid $gray-200;
    padding-top: $spacing-4;
  }
  
  &__institution {
    display: flex;
    align-items: center;
    gap: $spacing-2;
    margin-bottom: $spacing-2;
    
    span {
      font-size: $font-size-sm;
      color: $gray-700;
      font-weight: $font-weight-medium;
    }
  }
  
  &__meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: $font-size-xs;
    color: $gray-500;
  }
  
  &__views {
    &::before {
      content: '👁';
      margin-right: $spacing-1;
    }
  }
}
```

---

### 3.3 需求中心模块设计

#### 3.3.1 需求发布页面布局

```
需求发布页面 (Demand Publish)
├── 页面头部区
│   ├── 面包屑导航
│   ├── 页面标题: "发布技术需求"
│   ├── 操作提示: "AI智能匹配，精准找到合适成果"
│   └── 进度指示器 (步骤导航)
├── 表单主体区 (分步表单)
│   ├── 第一步: 基本信息
│   │   ├── 需求标题 (必填)
│   │   ├── 需求类型选择 (技术开发/技术咨询/技术转让/合作研发)
│   │   ├── 所属行业 (多级联动选择)
│   │   ├── 技术领域 (标签多选)
│   │   └── 紧急程度 (1-5星级)
│   ├── 第二步: 详细描述
│   │   ├── 需求详细描述 (富文本编辑器)
│   │   ├── 技术要求说明
│   │   ├── 预期效果描述
│   │   ├── 附件上传 (支持图片/文档)
│   │   └── 参考资料链接
│   ├── 第三步: 商务信息
│   │   ├── 预算范围 (区间选择)
│   │   ├── 项目周期 (时间范围)
│   │   ├── 合作方式 (多选)
│   │   ├── 地域要求 (地图选择)
│   │   └── 保密要求级别
│   └── 第四步: 联系信息
│       ├── 联系人姓名
│       ├── 联系电话
│       ├── 企业邮箱
│       ├── 所在机构
│       └── 职务说明
├── 智能推荐区 (右侧悬浮)
│   ├── AI实时分析提示
│   ├── 相似需求推荐
│   ├── 热门关键词推荐
│   └── 成功案例参考
└── 底部操作区
    ├── 保存草稿按钮
    ├── 预览按钮
    ├── 发布按钮
    └── 取消按钮
```

#### 3.3.2 需求匹配结果页面

```vue
<!-- 需求匹配结果组件 -->
<template>
  <div class="ljwx-match-results">
    <!-- 匹配概览 -->
    <div class="ljwx-match-overview">
      <div class="ljwx-match-overview__header">
        <h2>为您找到 {{ totalMatches }} 个匹配成果</h2>
        <div class="ljwx-match-overview__stats">
          <div class="ljwx-stat-item">
            <span class="ljwx-stat-item__value">{{ highMatchCount }}</span>
            <span class="ljwx-stat-item__label">高度匹配</span>
          </div>
          <div class="ljwx-stat-item">
            <span class="ljwx-stat-item__value">{{ mediumMatchCount }}</span>
            <span class="ljwx-stat-item__label">较好匹配</span>
          </div>
          <div class="ljwx-stat-item">
            <span class="ljwx-stat-item__value">{{ lowMatchCount }}</span>
            <span class="ljwx-stat-item__label">一般匹配</span>
          </div>
        </div>
      </div>
      
      <!-- AI匹配说明 -->
      <div class="ljwx-match-explanation">
        <div class="ljwx-match-explanation__icon">🤖</div>
        <div class="ljwx-match-explanation__content">
          <h4>AI智能分析</h4>
          <p>基于您的需求描述，我们重点匹配了以下关键词：
            <LjwxTag v-for="keyword in matchKeywords" :key="keyword" type="primary">
              {{ keyword }}
            </LjwxTag>
          </p>
        </div>
      </div>
    </div>
    
    <!-- 匹配结果列表 -->
    <div class="ljwx-match-list">
      <div 
        v-for="result in matchResults" 
        :key="result.id"
        class="ljwx-match-item"
        :class="`ljwx-match-item--${result.matchLevel}`"
      >
        <!-- 匹配度指示器 -->
        <div class="ljwx-match-item__score">
          <div class="ljwx-match-score">
            <div class="ljwx-match-score__circle">
              {{ Math.round(result.matchScore * 100) }}%
            </div>
            <div class="ljwx-match-score__label">匹配度</div>
          </div>
        </div>
        
        <!-- 成果信息 -->
        <div class="ljwx-match-item__content">
          <div class="ljwx-match-item__header">
            <h3 class="ljwx-match-item__title">{{ result.achievement.title }}</h3>
            <div class="ljwx-match-item__tags">
              <LjwxTag 
                v-for="tag in result.achievement.tags" 
                :key="tag" 
                size="small"
              >
                {{ tag }}
              </LjwxTag>
            </div>
          </div>
          
          <p class="ljwx-match-item__description">
            {{ result.achievement.description }}
          </p>
          
          <!-- 匹配原因 -->
          <div class="ljwx-match-reason">
            <strong>匹配原因：</strong>{{ result.matchReason }}
          </div>
          
          <div class="ljwx-match-item__meta">
            <span class="ljwx-match-item__institution">
              {{ result.achievement.institution }}
            </span>
            <span class="ljwx-match-item__maturity">
              成熟度：{{ result.achievement.maturityLevel }}/5
            </span>
            <time class="ljwx-match-item__date">
              {{ formatDate(result.achievement.publishedAt) }}
            </time>
          </div>
        </div>
        
        <!-- 操作按钮 -->
        <div class="ljwx-match-item__actions">
          <LjwxButton type="primary" @click="viewDetail(result.achievement.id)">
            查看详情
          </LjwxButton>
          <LjwxButton type="default" @click="contactOwner(result.achievement.id)">
            立即对接
          </LjwxButton>
          <LjwxButton type="text" @click="collectResult(result.achievement.id)">
            收藏
          </LjwxButton>
        </div>
      </div>
    </div>
  </div>
</template>

<style lang="scss">
.ljwx-match-results {
  max-width: 1200px;
  margin: 0 auto;
  padding: $spacing-6;
}

.ljwx-match-overview {
  background: linear-gradient(135deg, #f8fbff 0%, #f0f8ff 100%);
  border-radius: $border-radius-xl;
  padding: $spacing-8;
  margin-bottom: $spacing-8;
  border: 1px solid rgba($primary-500, 0.1);
  
  &__header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: $spacing-6;
    
    h2 {
      color: $primary-600;
      font-size: $font-size-2xl;
      font-weight: $font-weight-semibold;
      margin: 0;
    }
  }
  
  &__stats {
    display: flex;
    gap: $spacing-6;
  }
}

.ljwx-stat-item {
  text-align: center;
  
  &__value {
    display: block;
    font-size: $font-size-2xl;
    font-weight: $font-weight-bold;
    color: $primary-600;
    font-family: $font-family-number;
  }
  
  &__label {
    display: block;
    font-size: $font-size-sm;
    color: $gray-600;
    margin-top: $spacing-1;
  }
}

.ljwx-match-explanation {
  display: flex;
  align-items: flex-start;
  gap: $spacing-4;
  background: rgba($primary-500, 0.05);
  border-radius: $border-radius-lg;
  padding: $spacing-5;
  border-left: 4px solid $primary-500;
  
  &__icon {
    font-size: $font-size-2xl;
    line-height: 1;
  }
  
  &__content {
    flex: 1;
    
    h4 {
      margin: 0 0 $spacing-2;
      color: $primary-700;
      font-size: $font-size-lg;
    }
    
    p {
      margin: 0;
      color: $gray-700;
      display: flex;
      align-items: center;
      gap: $spacing-2;
      flex-wrap: wrap;
    }
  }
}

.ljwx-match-item {
  background: white;
  border-radius: $border-radius-lg;
  padding: $spacing-6;
  margin-bottom: $spacing-5;
  box-shadow: $shadow-card;
  border: 2px solid transparent;
  transition: all 0.3s ease;
  display: flex;
  gap: $spacing-6;
  
  &:hover {
    box-shadow: $shadow-lg;
    transform: translateY(-2px);
  }
  
  &--high {
    border-color: rgba($success, 0.3);
    background: linear-gradient(135deg, rgba($success, 0.02) 0%, rgba($success, 0.01) 100%);
  }
  
  &--medium {
    border-color: rgba($warning, 0.3);
    background: linear-gradient(135deg, rgba($warning, 0.02) 0%, rgba($warning, 0.01) 100%);
  }
  
  &--low {
    border-color: rgba($gray-400, 0.3);
  }
  
  &__score {
    flex-shrink: 0;
  }
  
  &__content {
    flex: 1;
  }
  
  &__header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: $spacing-3;
    gap: $spacing-4;
  }
  
  &__title {
    font-size: $font-size-xl;
    font-weight: $font-weight-semibold;
    color: $gray-800;
    margin: 0;
    line-height: $line-height-tight;
  }
  
  &__tags {
    display: flex;
    gap: $spacing-2;
    flex-wrap: wrap;
    flex-shrink: 0;
  }
  
  &__description {
    color: $gray-600;
    line-height: $line-height-relaxed;
    margin-bottom: $spacing-4;
  }
  
  &__meta {
    display: flex;
    gap: $spacing-4;
    font-size: $font-size-sm;
    color: $gray-500;
    margin-bottom: $spacing-4;
  }
  
  &__actions {
    display: flex;
    flex-direction: column;
    gap: $spacing-3;
    flex-shrink: 0;
  }
}

.ljwx-match-score {
  text-align: center;
  
  &__circle {
    width: 80px;
    height: 80px;
    border-radius: 50%;
    background: $gradient-primary;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: $font-size-lg;
    font-weight: $font-weight-bold;
    color: white;
    margin-bottom: $spacing-2;
    font-family: $font-family-number;
  }
  
  &__label {
    font-size: $font-size-sm;
    color: $gray-600;
  }
}

.ljwx-match-reason {
  background: rgba($info, 0.05);
  border-radius: $border-radius-base;
  padding: $spacing-3;
  margin-bottom: $spacing-4;
  font-size: $font-size-sm;
  color: $gray-700;
  border-left: 3px solid $info;
  
  strong {
    color: $info;
  }
}
</style>
```

---

## 4. 数据大屏与可视化设计

### 4.1 数据看板总体设计

#### 4.1.1 大屏布局架构

```
数据大屏布局 (Dashboard Layout - 1920x1080)
├── 顶部标题区 (高度: 80px)
│   ├── 平台Logo + 标题: "光明科学城科技成果转化数据中心"
│   ├── 实时时间显示
│   ├── 天气信息
│   └── 全屏切换按钮
├── 核心指标区 (高度: 120px)
│   ├── 总成果数量 (动态数字)
│   ├── 总需求数量 (动态数字)
│   ├── 撮合成功数 (动态数字)
│   ├── 月度成交额 (动态数字)
│   └── 活跃用户数 (动态数字)
├── 主要内容区 (高度: 720px)
│   ├── 左侧区域 (宽度: 33%)
│   │   ├── 成果分布地图 (热力图)
│   │   ├── 行业分布饼图
│   │   └── 活跃机构排行
│   ├── 中央区域 (宽度: 34%)
│   │   ├── 月度撮合趋势图
│   │   ├── 成交转化漏斗
│   │   └── 实时动态流
│   └── 右侧区域 (宽度: 33%)
│       ├── 技术领域热力图
│       ├── 地域合作网络图
│       └── 预警信息面板
└── 底部状态区 (高度: 60px)
    ├── 系统运行状态
    ├── 数据更新时间
    ├── 在线用户统计
    └── 版权信息
```

#### 4.1.2 核心指标卡片组件

```vue
<!-- 数据指标卡片组件 -->
<template>
  <div class="ljwx-stats-card" :class="`ljwx-stats-card--${type}`">
    <div class="ljwx-stats-card__icon">
      <component :is="iconComponent" />
    </div>
    
    <div class="ljwx-stats-card__content">
      <div class="ljwx-stats-card__value">
        <LjwxCountUp 
          :end="value" 
          :duration="2000"
          :separator="','"
        />
        <span class="ljwx-stats-card__unit">{{ unit }}</span>
      </div>
      
      <div class="ljwx-stats-card__label">{{ label }}</div>
      
      <!-- 变化趋势 -->
      <div class="ljwx-stats-card__trend" v-if="trend">
        <span 
          class="ljwx-stats-card__trend-value"
          :class="trend.type === 'up' ? 'is-up' : 'is-down'"
        >
          <i :class="trend.type === 'up' ? 'icon-arrow-up' : 'icon-arrow-down'"></i>
          {{ trend.value }}%
        </span>
        <span class="ljwx-stats-card__trend-label">{{ trend.period }}</span>
      </div>
    </div>
    
    <!-- 背景装饰 -->
    <div class="ljwx-stats-card__decoration">
      <div class="ljwx-stats-card__particles"></div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  type: 'primary' | 'success' | 'warning' | 'info' | 'purple';
  value: number;
  unit?: string;
  label: string;
  icon: string;
  trend?: {
    type: 'up' | 'down';
    value: number;
    period: string;
  };
}

const props = withDefaults(defineProps<Props>(), {
  unit: ''
});

const iconComponent = computed(() => {
  const iconMap = {
    'achievements': 'IconBulb',
    'demands': 'IconTarget', 
    'matches': 'IconConnection',
    'transactions': 'IconCoin',
    'users': 'IconUsers'
  };
  return iconMap[props.icon] || 'IconBulb';
});
</script>

<style lang="scss">
.ljwx-stats-card {
  position: relative;
  background: rgba(255, 255, 255, 0.02);
  backdrop-filter: blur(20px);
  border: 1px solid rgba(255, 255, 255, 0.1);
  border-radius: $border-radius-xl;
  padding: $spacing-6;
  height: 120px;
  display: flex;
  align-items: center;
  gap: $spacing-4;
  overflow: hidden;
  transition: all 0.3s ease;
  
  &:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 32px rgba(25, 118, 210, 0.2);
    border-color: rgba(25, 118, 210, 0.3);
  }
  
  // 不同类型的渐变背景
  &--primary {
    background: linear-gradient(135deg, rgba(25, 118, 210, 0.1) 0%, rgba(66, 165, 245, 0.05) 100%);
  }
  
  &--success {
    background: linear-gradient(135deg, rgba(76, 175, 80, 0.1) 0%, rgba(139, 195, 74, 0.05) 100%);
  }
  
  &--warning {
    background: linear-gradient(135deg, rgba(255, 152, 0, 0.1) 0%, rgba(255, 193, 7, 0.05) 100%);
  }
  
  &--info {
    background: linear-gradient(135deg, rgba(0, 188, 212, 0.1) 0%, rgba(77, 182, 172, 0.05) 100%);
  }
  
  &--purple {
    background: linear-gradient(135deg, rgba(156, 39, 176, 0.1) 0%, rgba(103, 58, 183, 0.05) 100%);
  }
  
  &__icon {
    flex-shrink: 0;
    width: 60px;
    height: 60px;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.1);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: $font-size-2xl;
    color: rgba(255, 255, 255, 0.9);
    
    .ljwx-stats-card--primary & {
      background: rgba(25, 118, 210, 0.2);
      color: #42A5F5;
    }
    
    .ljwx-stats-card--success & {
      background: rgba(76, 175, 80, 0.2);
      color: #81C784;
    }
    
    .ljwx-stats-card--warning & {
      background: rgba(255, 152, 0, 0.2);
      color: #FFB74D;
    }
    
    .ljwx-stats-card--info & {
      background: rgba(0, 188, 212, 0.2);
      color: #4DD0E1;
    }
    
    .ljwx-stats-card--purple & {
      background: rgba(156, 39, 176, 0.2);
      color: #BA68C8;
    }
  }
  
  &__content {
    flex: 1;
    color: white;
  }
  
  &__value {
    font-size: $font-size-3xl;
    font-weight: $font-weight-bold;
    font-family: $font-family-number;
    line-height: 1;
    margin-bottom: $spacing-2;
    display: flex;
    align-items: baseline;
    gap: $spacing-1;
  }
  
  &__unit {
    font-size: $font-size-lg;
    opacity: 0.8;
  }
  
  &__label {
    font-size: $font-size-base;
    opacity: 0.9;
    margin-bottom: $spacing-2;
  }
  
  &__trend {
    display: flex;
    align-items: center;
    gap: $spacing-2;
  }
  
  &__trend-value {
    font-size: $font-size-sm;
    font-weight: $font-weight-medium;
    display: flex;
    align-items: center;
    gap: $spacing-1;
    
    &.is-up {
      color: $success;
    }
    
    &.is-down {
      color: $error;
    }
  }
  
  &__trend-label {
    font-size: $font-size-xs;
    opacity: 0.7;
  }
  
  &__decoration {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    pointer-events: none;
    overflow: hidden;
    opacity: 0.1;
  }
  
  &__particles {
    position: absolute;
    width: 100%;
    height: 100%;
    background: radial-gradient(circle at 20% 20%, rgba(255, 255, 255, 0.2) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(255, 255, 255, 0.15) 0%, transparent 50%),
                radial-gradient(circle at 40% 70%, rgba(255, 255, 255, 0.1) 0%, transparent 50%);
    animation: particle-float 6s ease-in-out infinite;
  }
}

@keyframes particle-float {
  0%, 100% {
    transform: translate(0, 0) rotate(0deg);
  }
  33% {
    transform: translate(10px, -10px) rotate(120deg);
  }
  66% {
    transform: translate(-10px, 5px) rotate(240deg);
  }
}
</style>
```

### 4.2 地图热力图组件

#### 4.2.1 成果分布地图设计

```vue
<!-- 地图热力图组件 -->
<template>
  <div class="ljwx-heat-map">
    <div class="ljwx-heat-map__header">
      <h3 class="ljwx-heat-map__title">成果地域分布</h3>
      <div class="ljwx-heat-map__controls">
        <LjwxSelect v-model="selectedRegion" size="small">
          <LjwxOption value="all">全国</LjwxOption>
          <LjwxOption value="guangdong">广东省</LjwxOption>
          <LjwxOption value="shenzhen">深圳市</LjwxOption>
        </LjwxSelect>
      </div>
    </div>
    
    <div class="ljwx-heat-map__container">
      <!-- 地图容器 -->
      <div ref="mapContainer" class="ljwx-heat-map__canvas"></div>
      
      <!-- 图例 -->
      <div class="ljwx-heat-map__legend">
        <div class="ljwx-heat-map__legend-title">成果数量</div>
        <div class="ljwx-heat-map__legend-scale">
          <div 
            v-for="(color, index) in legendColors" 
            :key="index"
            class="ljwx-heat-map__legend-item"
            :style="{ background: color }"
          ></div>
        </div>
        <div class="ljwx-heat-map__legend-labels">
          <span>0</span>
          <span>{{ maxValue }}</span>
        </div>
      </div>
      
      <!-- 区域统计面板 -->
      <div class="ljwx-heat-map__stats" v-if="hoveredRegion">
        <div class="ljwx-heat-map__stats-title">{{ hoveredRegion.name }}</div>
        <div class="ljwx-heat-map__stats-list">
          <div class="ljwx-heat-map__stats-item">
            <span class="label">科技成果:</span>
            <span class="value">{{ hoveredRegion.achievements }}</span>
          </div>
          <div class="ljwx-heat-map__stats-item">
            <span class="label">技术需求:</span>
            <span class="value">{{ hoveredRegion.demands }}</span>
          </div>
          <div class="ljwx-heat-map__stats-item">
            <span class="label">成功撮合:</span>
            <span class="value">{{ hoveredRegion.matches }}</span>
          </div>
          <div class="ljwx-heat-map__stats-item">
            <span class="label">参与机构:</span>
            <span class="value">{{ hoveredRegion.institutions }}</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import * as echarts from 'echarts';
import 'echarts/extension/bmap/bmap';

interface RegionData {
  name: string;
  value: number;
  achievements: number;
  demands: number;
  matches: number;
  institutions: number;
}

const mapContainer = ref<HTMLElement>();
const selectedRegion = ref('all');
const hoveredRegion = ref<RegionData | null>(null);
let mapChart: echarts.ECharts;

const legendColors = [
  'rgba(25, 118, 210, 0.1)',
  'rgba(25, 118, 210, 0.3)',
  'rgba(25, 118, 210, 0.5)',
  'rgba(25, 118, 210, 0.7)',
  'rgba(25, 118, 210, 0.9)'
];

const maxValue = computed(() => {
  return Math.max(...mapData.value.map(item => item.value));
});

const mapData = ref<RegionData[]>([
  { name: '深圳市', value: 1250, achievements: 1250, demands: 890, matches: 340, institutions: 156 },
  { name: '广州市', value: 980, achievements: 980, demands: 720, matches: 280, institutions: 124 },
  { name: '东莞市', value: 650, achievements: 650, demands: 480, matches: 190, institutions: 89 },
  { name: '佛山市', value: 520, achievements: 520, demands: 380, matches: 150, institutions: 67 },
  { name: '珠海市', value: 380, achievements: 380, demands: 290, matches: 110, institutions: 45 }
]);

onMounted(() => {
  initMap();
});

const initMap = () => {
  if (!mapContainer.value) return;
  
  mapChart = echarts.init(mapContainer.value);
  
  const option = {
    backgroundColor: 'transparent',
    tooltip: {
      trigger: 'item',
      formatter: (params: any) => {
        const data = params.data;
        return `
          <div style="padding: 10px; background: rgba(0,0,0,0.8); border-radius: 6px; color: white; font-size: 12px;">
            <div style="font-weight: bold; margin-bottom: 5px;">${data.name}</div>
            <div>科技成果: ${data.achievements}</div>
            <div>技术需求: ${data.demands}</div>
            <div>成功撮合: ${data.matches}</div>
            <div>参与机构: ${data.institutions}</div>
          </div>
        `;
      }
    },
    visualMap: {
      min: 0,
      max: maxValue.value,
      left: 'left',
      top: 'bottom',
      text: ['高', '低'],
      textStyle: { color: 'rgba(255,255,255,0.8)' },
      inRange: {
        color: legendColors
      },
      show: false
    },
    geo: {
      map: 'guangdong',
      roam: true,
      scaleLimit: {
        min: 1,
        max: 3
      },
      zoom: 1.2,
      center: [113.9, 22.9],
      itemStyle: {
        normal: {
          areaColor: 'rgba(25, 118, 210, 0.1)',
          borderColor: 'rgba(25, 118, 210, 0.3)',
          borderWidth: 1
        },
        emphasis: {
          areaColor: 'rgba(25, 118, 210, 0.3)',
          borderColor: 'rgba(25, 118, 210, 0.6)',
          borderWidth: 2
        }
      },
      label: {
        normal: {
          show: true,
          color: 'rgba(255,255,255,0.8)',
          fontSize: 10
        },
        emphasis: {
          show: true,
          color: '#fff',
          fontSize: 12
        }
      }
    },
    series: [
      {
        name: '科技成果分布',
        type: 'map',
        geoIndex: 0,
        data: mapData.value
      },
      {
        name: '成果标点',
        type: 'scatter',
        coordinateSystem: 'geo',
        data: [
          { name: '深圳市', value: [114.0579, 22.5431, 1250] },
          { name: '广州市', value: [113.2644, 23.1291, 980] },
          { name: '东莞市', value: [113.7518, 23.0489, 650] },
          { name: '佛山市', value: [113.1262, 23.0291, 520] },
          { name: '珠海市', value: [113.5765, 22.2707, 380] }
        ],
        symbolSize: (val: number[]) => Math.sqrt(val[2]) / 10,
        itemStyle: {
          color: 'rgba(255, 206, 84, 0.8)',
          borderColor: 'rgba(255, 206, 84, 1)',
          borderWidth: 2
        },
        emphasis: {
          itemStyle: {
            color: 'rgba(255, 206, 84, 1)'
          }
        }
      }
    ]
  };
  
  mapChart.setOption(option);
  
  // 鼠标悬浮事件
  mapChart.on('mouseover', (params: any) => {
    if (params.componentType === 'series' && params.data) {
      hoveredRegion.value = params.data;
    }
  });
  
  mapChart.on('mouseout', () => {
    hoveredRegion.value = null;
  });
};

watch(selectedRegion, () => {
  updateMapRegion();
});

const updateMapRegion = () => {
  // 根据选择的区域更新地图数据
  // 这里可以加载不同区域的数据
};

onUnmounted(() => {
  if (mapChart) {
    mapChart.dispose();
  }
});
</script>

<style lang="scss">
.ljwx-heat-map {
  height: 100%;
  background: rgba(255, 255, 255, 0.02);
  border-radius: $border-radius-lg;
  border: 1px solid rgba(255, 255, 255, 0.1);
  padding: $spacing-4;
  position: relative;
  
  &__header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: $spacing-4;
  }
  
  &__title {
    color: rgba(255, 255, 255, 0.9);
    font-size: $font-size-lg;
    font-weight: $font-weight-medium;
    margin: 0;
  }
  
  &__container {
    height: calc(100% - 60px);
    position: relative;
  }
  
  &__canvas {
    width: 100%;
    height: 100%;
  }
  
  &__legend {
    position: absolute;
    bottom: $spacing-4;
    left: $spacing-4;
    background: rgba(0, 0, 0, 0.6);
    border-radius: $border-radius-base;
    padding: $spacing-3;
    min-width: 120px;
  }
  
  &__legend-title {
    color: rgba(255, 255, 255, 0.9);
    font-size: $font-size-sm;
    margin-bottom: $spacing-2;
    text-align: center;
  }
  
  &__legend-scale {
    display: flex;
    height: 12px;
    border-radius: 6px;
    overflow: hidden;
    margin-bottom: $spacing-1;
  }
  
  &__legend-item {
    flex: 1;
    height: 100%;
  }
  
  &__legend-labels {
    display: flex;
    justify-content: space-between;
    font-size: $font-size-xs;
    color: rgba(255, 255, 255, 0.7);
  }
  
  &__stats {
    position: absolute;
    top: $spacing-4;
    right: $spacing-4;
    background: rgba(0, 0, 0, 0.8);
    border-radius: $border-radius-lg;
    padding: $spacing-4;
    min-width: 200px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.1);
  }
  
  &__stats-title {
    color: white;
    font-size: $font-size-base;
    font-weight: $font-weight-semibold;
    margin-bottom: $spacing-3;
    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
    padding-bottom: $spacing-2;
  }
  
  &__stats-list {
    space-y: $spacing-2;
  }
  
  &__stats-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: $font-size-sm;
    
    .label {
      color: rgba(255, 255, 255, 0.7);
    }
    
    .value {
      color: #42A5F5;
      font-weight: $font-weight-medium;
      font-family: $font-family-number;
    }
  }
}
</style>
```

---

## 5. 通用组件库设计

### 5.1 ljwx-ui 组件库架构

#### 5.1.1 组件库设计原则

**设计目标**：
- 基于Element Plus二次封装，保持API一致性
- 融入光明科学城科技特色设计语言
- 支持主题定制和深浅色模式切换
- 提供完整的TypeScript类型支持

**命名规范**：
```
组件前缀：ljwx- (光明科学城拼音首字母)
样式类名：BEM命名规范
文件组织：模块化目录结构
```

#### 5.1.2 核心组件清单

| 组件名称 | 功能描述 | 业务场景 | 优先级 |
|----------|----------|----------|--------|
| LjwxCard | 成果展示卡片 | 科技资源、需求展示 | 高 |
| LjwxSearchBar | 智能搜索栏 | 全局搜索、模块内搜索 | 高 |
| LjwxTagSelector | 标签选择器 | 分类筛选、技术标签 | 高 |
| LjwxTimeline | 进度时间轴 | 撮合进度、项目流程 | 中 |
| LjwxDataPanel | 数据面板 | 统计展示、看板 | 中 |
| LjwxFormPro | 配置式表单 | 成果发布、需求录入 | 中 |
| LjwxUpload | 文件上传 | 附件管理、图片上传 | 低 |
| LjwxTable | 数据表格 | 后台管理、列表展示 | 低 |

### 5.2 核心组件详细设计

#### 5.2.1 LjwxCard 成果展示卡片

**设计规格**：
```vue
<!-- 成果卡片组件 -->
<template>
  <div class="ljwx-card" :class="cardClasses">
    <!-- 卡片头部 -->
    <div class="ljwx-card__header" v-if="showHeader">
      <div class="ljwx-card__image-wrapper">
        <img 
          :src="imageUrl || defaultImage" 
          :alt="title"
          class="ljwx-card__image"
          @error="handleImageError"
        />
        <div class="ljwx-card__overlay" v-if="overlayActions">
          <div class="ljwx-card__actions">
            <LjwxButton 
              v-for="action in actions" 
              :key="action.key"
              :type="action.type"
              size="small"
              @click="handleAction(action)"
            >
              <LjwxIcon :name="action.icon" />
              {{ action.label }}
            </LjwxButton>
          </div>
        </div>
      </div>
      <div class="ljwx-card__tags" v-if="tags && tags.length">
        <LjwxTag 
          v-for="tag in tags.slice(0, 3)" 
          :key="tag.id"
          :type="tag.type"
          size="small"
        >
          {{ tag.name }}
        </LjwxTag>
      </div>
    </div>
    
    <!-- 卡片内容 -->
    <div class="ljwx-card__body">
      <h3 class="ljwx-card__title" :title="title">
        {{ title }}
      </h3>
      <p class="ljwx-card__description" v-if="description">
        {{ description }}
      </p>
      
      <!-- 元信息 -->
      <div class="ljwx-card__meta" v-if="showMeta">
        <div class="ljwx-card__institution">
          <LjwxIcon name="institution" />
          <span>{{ institution }}</span>
        </div>
        <div class="ljwx-card__maturity" v-if="maturityLevel">
          <span class="ljwx-card__maturity-label">成熟度:</span>
          <LjwxRating :value="maturityLevel" readonly size="small" />
        </div>
      </div>
    </div>
    
    <!-- 卡片底部 -->
    <div class="ljwx-card__footer" v-if="showFooter">
      <div class="ljwx-card__stats">
        <span class="ljwx-card__stat-item">
          <LjwxIcon name="view" />
          {{ viewCount }}次浏览
        </span>
        <span class="ljwx-card__stat-item" v-if="matchCount">
          <LjwxIcon name="match" />
          {{ matchCount }}次匹配
        </span>
      </div>
      <div class="ljwx-card__time">
        {{ formatTime(updateTime) }}
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface CardAction {
  key: string;
  label: string;
  icon: string;
  type: 'primary' | 'default' | 'success';
}

interface Tag {
  id: string | number;
  name: string;
  type: 'primary' | 'success' | 'warning' | 'info';
}

interface Props {
  // 基础信息
  title: string;
  description?: string;
  imageUrl?: string;
  institution?: string;
  
  // 评级信息
  maturityLevel?: number;
  viewCount?: number;
  matchCount?: number;
  updateTime?: string | Date;
  
  // 标签与操作
  tags?: Tag[];
  actions?: CardAction[];
  
  // 显示控制
  showHeader?: boolean;
  showMeta?: boolean;
  showFooter?: boolean;
  overlayActions?: boolean;
  
  // 样式控制
  size?: 'small' | 'medium' | 'large';
  shadow?: 'never' | 'hover' | 'always';
  hoverable?: boolean;
}

const props = withDefaults(defineProps<Props>(), {
  showHeader: true,
  showMeta: true,
  showFooter: true,
  overlayActions: true,
  size: 'medium',
  shadow: 'hover',
  hoverable: true
});

const emit = defineEmits<{
  action: [action: CardAction];
  click: [event: MouseEvent];
}>();

const cardClasses = computed(() => [
  `ljwx-card--${props.size}`,
  `ljwx-card--${props.shadow}`,
  {
    'ljwx-card--hoverable': props.hoverable
  }
]);

const defaultImage = '/images/placeholder/achievement.png';

const handleAction = (action: CardAction) => {
  emit('action', action);
};

const handleImageError = (event: Event) => {
  const img = event.target as HTMLImageElement;
  img.src = defaultImage;
};

const formatTime = (time: string | Date) => {
  // 时间格式化逻辑
  return new Date(time).toLocaleDateString('zh-CN');
};
</script>

<style lang="scss">
.ljwx-card {
  background: #fff;
  border-radius: $border-radius-lg;
  box-shadow: $shadow-card;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  overflow: hidden;
  display: flex;
  flex-direction: column;
  height: 100%;
  
  &--hoverable:hover {
    transform: translateY(-4px);
    box-shadow: $shadow-xl;
  }
  
  &--small {
    .ljwx-card__title {
      font-size: $font-size-base;
    }
  }
  
  &--large {
    .ljwx-card__title {
      font-size: $font-size-xl;
    }
  }
  
  &--never {
    box-shadow: none;
    border: 1px solid $gray-200;
  }
  
  &--always {
    box-shadow: $shadow-lg;
  }
  
  &__header {
    position: relative;
    overflow: hidden;
  }
  
  &__image-wrapper {
    position: relative;
    height: 200px;
    overflow: hidden;
  }
  
  &__image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.3s ease;
    
    .ljwx-card:hover & {
      transform: scale(1.05);
    }
  }
  
  &__overlay {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(0, 0, 0, 0.7);
    display: flex;
    align-items: center;
    justify-content: center;
    opacity: 0;
    transition: opacity 0.3s ease;
    
    .ljwx-card:hover & {
      opacity: 1;
    }
  }
  
  &__actions {
    display: flex;
    gap: $spacing-3;
  }
  
  &__tags {
    position: absolute;
    top: $spacing-3;
    left: $spacing-3;
    display: flex;
    gap: $spacing-2;
    flex-wrap: wrap;
  }
  
  &__body {
    padding: $spacing-5;
    flex: 1;
    display: flex;
    flex-direction: column;
  }
  
  &__title {
    font-size: $font-size-lg;
    font-weight: $font-weight-semibold;
    color: $gray-900;
    line-height: $line-height-tight;
    margin: 0 0 $spacing-3;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }
  
  &__description {
    color: $gray-600;
    line-height: $line-height-relaxed;
    margin: 0 0 $spacing-4;
    flex: 1;
    display: -webkit-box;
    -webkit-line-clamp: 3;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }
  
  &__meta {
    margin-bottom: $spacing-4;
    
    > * + * {
      margin-top: $spacing-2;
    }
  }
  
  &__institution {
    display: flex;
    align-items: center;
    gap: $spacing-2;
    font-size: $font-size-sm;
    color: $gray-700;
    
    .ljwx-icon {
      color: $primary-500;
    }
  }
  
  &__maturity {
    display: flex;
    align-items: center;
    gap: $spacing-2;
    
    &-label {
      font-size: $font-size-sm;
      color: $gray-500;
    }
  }
  
  &__footer {
    padding: $spacing-4 $spacing-5;
    border-top: 1px solid $gray-100;
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: $font-size-xs;
    color: $gray-500;
    background: $gray-50;
  }
  
  &__stats {
    display: flex;
    gap: $spacing-4;
  }
  
  &__stat-item {
    display: flex;
    align-items: center;
    gap: $spacing-1;
    
    .ljwx-icon {
      font-size: 12px;
    }
  }
}
</style>
```

#### 5.2.2 LjwxSearchBar 智能搜索栏

**设计规格**：
```vue
<!-- 智能搜索组件 -->
<template>
  <div class="ljwx-search-bar" :class="searchBarClasses">
    <div class="ljwx-search-bar__wrapper">
      <!-- 搜索类型选择 -->
      <div class="ljwx-search-bar__type-selector" v-if="showTypeSelector">
        <el-select 
          v-model="currentSearchType" 
          class="ljwx-search-bar__type-select"
          @change="handleTypeChange"
        >
          <el-option 
            v-for="type in searchTypes" 
            :key="type.value"
            :label="type.label" 
            :value="type.value"
          >
            <LjwxIcon :name="type.icon" />
            <span>{{ type.label }}</span>
          </el-option>
        </el-select>
      </div>
      
      <!-- 主搜索框 -->
      <div class="ljwx-search-bar__input-wrapper">
        <el-input
          ref="searchInput"
          v-model="searchQuery"
          :placeholder="currentPlaceholder"
          class="ljwx-search-bar__input"
          clearable
          @input="handleInput"
          @keydown.enter="handleSearch"
          @focus="handleFocus"
          @blur="handleBlur"
        >
          <template #prefix>
            <LjwxIcon name="search" />
          </template>
          <template #suffix>
            <div class="ljwx-search-bar__suffix">
              <!-- AI智能提示 -->
              <el-tooltip content="AI智能匹配" v-if="aiEnabled">
                <LjwxIcon 
                  name="ai" 
                  class="ljwx-search-bar__ai-icon"
                  :class="{ 'is-active': aiActive }"
                />
              </el-tooltip>
              
              <!-- 高级搜索按钮 -->
              <el-button 
                type="text" 
                class="ljwx-search-bar__advanced-btn"
                @click="toggleAdvancedSearch"
              >
                高级搜索
              </el-button>
            </div>
          </template>
        </el-input>
        
        <!-- 搜索建议下拉 -->
        <div 
          class="ljwx-search-bar__suggestions" 
          v-show="showSuggestions && suggestions.length"
        >
          <div class="ljwx-search-bar__suggestions-header">
            <span>搜索建议</span>
            <LjwxIcon name="ai" class="text-primary" />
          </div>
          <ul class="ljwx-search-bar__suggestions-list">
            <li 
              v-for="(suggestion, index) in suggestions" 
              :key="index"
              class="ljwx-search-bar__suggestion-item"
              :class="{ 'is-active': index === activeSuggestionIndex }"
              @click="handleSuggestionClick(suggestion)"
            >
              <LjwxIcon :name="suggestion.icon" />
              <span>{{ suggestion.text }}</span>
              <span class="ljwx-search-bar__suggestion-type">
                {{ suggestion.type }}
              </span>
            </li>
          </ul>
        </div>
      </div>
      
      <!-- 搜索按钮 -->
      <el-button 
        type="primary" 
        class="ljwx-search-bar__search-btn"
        :loading="searching"
        @click="handleSearch"
      >
        <LjwxIcon name="search" />
        <span v-if="!compact">搜索</span>
      </el-button>
    </div>
    
    <!-- 高级搜索面板 -->
    <div 
      class="ljwx-search-bar__advanced-panel" 
      v-show="showAdvancedPanel"
    >
      <div class="ljwx-search-bar__advanced-content">
        <!-- 搜索范围 -->
        <div class="ljwx-search-bar__advanced-group">
          <label>搜索范围:</label>
          <el-checkbox-group v-model="advancedFilters.scope">
            <el-checkbox label="title">标题</el-checkbox>
            <el-checkbox label="description">描述</el-checkbox>
            <el-checkbox label="keywords">关键词</el-checkbox>
            <el-checkbox label="institution">机构</el-checkbox>
          </el-checkbox-group>
        </div>
        
        <!-- 技术领域 -->
        <div class="ljwx-search-bar__advanced-group">
          <label>技术领域:</label>
          <LjwxTagSelector 
            v-model="advancedFilters.categories"
            :options="categoryOptions"
            multiple
          />
        </div>
        
        <!-- 成熟度 -->
        <div class="ljwx-search-bar__advanced-group" v-if="searchType === 'achievement'">
          <label>成熟度:</label>
          <el-slider 
            v-model="advancedFilters.maturityRange"
            range
            :min="1"
            :max="5"
            :marks="{ 1: '研发中', 3: '小试', 5: '产业化' }"
          />
        </div>
        
        <!-- 时间范围 -->
        <div class="ljwx-search-bar__advanced-group">
          <label>发布时间:</label>
          <el-date-picker
            v-model="advancedFilters.dateRange"
            type="daterange"
            range-separator="至"
            start-placeholder="开始日期"
            end-placeholder="结束日期"
          />
        </div>
        
        <!-- 操作按钮 -->
        <div class="ljwx-search-bar__advanced-actions">
          <el-button @click="resetAdvancedFilters">重置</el-button>
          <el-button type="primary" @click="applyAdvancedSearch">
            应用筛选
          </el-button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface SearchType {
  value: string;
  label: string;
  icon: string;
  placeholder: string;
}

interface Suggestion {
  text: string;
  type: string;
  icon: string;
  data?: any;
}

interface Props {
  modelValue?: string;
  searchTypes?: SearchType[];
  defaultSearchType?: string;
  placeholder?: string;
  aiEnabled?: boolean;
  showTypeSelector?: boolean;
  compact?: boolean;
  size?: 'small' | 'default' | 'large';
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: '',
  searchTypes: () => [
    { value: 'all', label: '全部', icon: 'search', placeholder: '搜索成果、需求、机构...' },
    { value: 'achievement', label: '科技成果', icon: 'achievement', placeholder: '搜索科技成果...' },
    { value: 'demand', label: '技术需求', icon: 'demand', placeholder: '搜索技术需求...' },
    { value: 'institution', label: '机构', icon: 'institution', placeholder: '搜索机构...' },
  ],
  defaultSearchType: 'all',
  aiEnabled: true,
  showTypeSelector: true,
  compact: false,
  size: 'default'
});

const emit = defineEmits<{
  'update:modelValue': [value: string];
  search: [query: string, filters: any];
  'type-change': [type: string];
}>();

const searchQuery = ref(props.modelValue);
const currentSearchType = ref(props.defaultSearchType);
const suggestions = ref<Suggestion[]>([]);
const showSuggestions = ref(false);
const activeSuggestionIndex = ref(-1);
const searching = ref(false);
const aiActive = ref(false);
const showAdvancedPanel = ref(false);

// 高级搜索筛选条件
const advancedFilters = ref({
  scope: ['title', 'description'],
  categories: [],
  maturityRange: [1, 5],
  dateRange: null as [Date, Date] | null
});

const searchBarClasses = computed(() => [
  `ljwx-search-bar--${props.size}`,
  {
    'ljwx-search-bar--compact': props.compact,
    'ljwx-search-bar--advanced-open': showAdvancedPanel.value
  }
]);

const currentPlaceholder = computed(() => {
  const type = props.searchTypes.find(t => t.value === currentSearchType.value);
  return props.placeholder || type?.placeholder || '请输入搜索关键词...';
});

watch(() => props.modelValue, (val) => {
  searchQuery.value = val;
});

watch(searchQuery, (val) => {
  emit('update:modelValue', val);
});

// 输入处理
const handleInput = debounce((value: string) => {
  if (value && value.length >= 2) {
    fetchSuggestions(value);
  } else {
    showSuggestions.value = false;
  }
}, 300);

// 获取AI搜索建议
const fetchSuggestions = async (query: string) => {
  try {
    aiActive.value = true;
    // 调用AI接口获取智能建议
    const response = await api.getSearchSuggestions({
      query,
      type: currentSearchType.value
    });
    
    suggestions.value = response.data;
    showSuggestions.value = true;
  } catch (error) {
    console.error('获取搜索建议失败:', error);
  } finally {
    aiActive.value = false;
  }
};

const handleSearch = () => {
  if (!searchQuery.value.trim()) return;
  
  searching.value = true;
  showSuggestions.value = false;
  
  const filters = showAdvancedPanel.value ? advancedFilters.value : {};
  
  emit('search', searchQuery.value, {
    type: currentSearchType.value,
    ...filters
  });
  
  setTimeout(() => {
    searching.value = false;
  }, 1000);
};

const handleTypeChange = (type: string) => {
  currentSearchType.value = type;
  emit('type-change', type);
};

const toggleAdvancedSearch = () => {
  showAdvancedPanel.value = !showAdvancedPanel.value;
};

const handleSuggestionClick = (suggestion: Suggestion) => {
  searchQuery.value = suggestion.text;
  showSuggestions.value = false;
  handleSearch();
};

const applyAdvancedSearch = () => {
  handleSearch();
  showAdvancedPanel.value = false;
};

const resetAdvancedFilters = () => {
  advancedFilters.value = {
    scope: ['title', 'description'],
    categories: [],
    maturityRange: [1, 5],
    dateRange: null
  };
};

// 键盘导航
const handleFocus = () => {
  if (suggestions.value.length) {
    showSuggestions.value = true;
  }
};

const handleBlur = () => {
  setTimeout(() => {
    showSuggestions.value = false;
  }, 200);
};
</script>

<style lang="scss">
.ljwx-search-bar {
  position: relative;
  
  &--small {
    .ljwx-search-bar__input {
      .el-input__inner {
        height: 32px;
      }
    }
  }
  
  &--large {
    .ljwx-search-bar__input {
      .el-input__inner {
        height: 48px;
        font-size: $font-size-lg;
      }
    }
  }
  
  &--compact {
    .ljwx-search-bar__type-selector {
      display: none;
    }
    
    .ljwx-search-bar__search-btn {
      padding: 0 $spacing-3;
    }
  }
  
  &__wrapper {
    display: flex;
    align-items: center;
    gap: $spacing-3;
    background: white;
    border-radius: $border-radius-lg;
    padding: $spacing-2;
    box-shadow: $shadow-card;
    transition: box-shadow 0.3s ease;
    
    &:focus-within {
      box-shadow: $shadow-lg;
    }
  }
  
  &__type-selector {
    flex-shrink: 0;
  }
  
  &__type-select {
    width: 120px;
    
    .el-select__wrapper {
      border: none;
      box-shadow: none;
    }
  }
  
  &__input-wrapper {
    position: relative;
    flex: 1;
  }
  
  &__input {
    .el-input__wrapper {
      border: none;
      box-shadow: none;
      background: transparent;
    }
    
    .el-input__inner {
      font-size: $font-size-base;
      color: $gray-800;
      
      &::placeholder {
        color: $gray-400;
      }
    }
  }
  
  &__suffix {
    display: flex;
    align-items: center;
    gap: $spacing-2;
  }
  
  &__ai-icon {
    color: $gray-400;
    transition: color 0.3s ease;
    
    &.is-active {
      color: $primary-500;
      animation: pulse 1s infinite;
    }
  }
  
  &__advanced-btn {
    color: $primary-500;
    font-size: $font-size-sm;
  }
  
  &__search-btn {
    flex-shrink: 0;
    height: 40px;
    border-radius: $border-radius-lg;
  }
  
  // 搜索建议样式
  &__suggestions {
    position: absolute;
    top: 100%;
    left: 0;
    right: 0;
    background: white;
    border-radius: $border-radius-lg;
    box-shadow: $shadow-lg;
    z-index: 1000;
    margin-top: $spacing-2;
    overflow: hidden;
  }
  
  &__suggestions-header {
    padding: $spacing-3 $spacing-4;
    background: $gray-50;
    border-bottom: 1px solid $gray-200;
    display: flex;
    align-items: center;
    justify-content: space-between;
    font-size: $font-size-sm;
    font-weight: $font-weight-medium;
    color: $gray-600;
  }
  
  &__suggestions-list {
    max-height: 300px;
    overflow-y: auto;
    margin: 0;
    padding: 0;
    list-style: none;
  }
  
  &__suggestion-item {
    display: flex;
    align-items: center;
    gap: $spacing-3;
    padding: $spacing-3 $spacing-4;
    cursor: pointer;
    transition: background-color 0.2s ease;
    
    &:hover,
    &.is-active {
      background: $primary-50;
    }
    
    .ljwx-icon {
      color: $primary-500;
      font-size: 16px;
    }
    
    > span:first-of-type {
      flex: 1;
      color: $gray-800;
    }
  }
  
  &__suggestion-type {
    font-size: $font-size-xs;
    color: $gray-500;
    background: $gray-100;
    padding: 2px $spacing-2;
    border-radius: $border-radius-sm;
  }
  
  // 高级搜索面板
  &__advanced-panel {
    position: absolute;
    top: 100%;
    left: 0;
    right: 0;
    background: white;
    border-radius: $border-radius-lg;
    box-shadow: $shadow-lg;
    z-index: 999;
    margin-top: $spacing-2;
    animation: slideDown 0.3s ease;
  }
  
  &__advanced-content {
    padding: $spacing-6;
  }
  
  &__advanced-group {
    margin-bottom: $spacing-5;
    
    label {
      display: block;
      font-weight: $font-weight-medium;
      color: $gray-700;
      margin-bottom: $spacing-2;
    }
  }
  
  &__advanced-actions {
    display: flex;
    justify-content: flex-end;
    gap: $spacing-3;
    border-top: 1px solid $gray-200;
    padding-top: $spacing-4;
    margin-top: $spacing-6;
  }
}

@keyframes slideDown {
  from {
    opacity: 0;
    transform: translateY(-10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}
</style>
```

**暂停输出 - 请输入"继续"查看更多组件设计**