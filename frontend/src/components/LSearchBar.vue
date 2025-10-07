<!-- 统一搜索条组件 - 复用度最高的组件 -->
<template>
  <div class="l-search-bar">
    <el-form 
      ref="formRef" 
      :model="searchForm" 
      :inline="true" 
      class="search-form"
      @submit.prevent="handleSearch"
    >
      <template v-for="field in fields" :key="field.name">
        <!-- 文本输入框 -->
        <el-form-item 
          v-if="field.type === 'input'" 
          :label="field.label"
          :prop="field.name"
        >
          <el-input
            v-model="searchForm[field.name]"
            :placeholder="field.placeholder || `请输入${field.label}`"
            :clearable="field.clearable !== false"
            style="width: 200px"
            @keyup.enter="handleSearch"
          />
        </el-form-item>

        <!-- 选择器 -->
        <el-form-item 
          v-else-if="field.type === 'select'" 
          :label="field.label"
          :prop="field.name"
        >
          <el-select
            v-model="searchForm[field.name]"
            :placeholder="field.placeholder || `请选择${field.label}`"
            :clearable="field.clearable !== false"
            :multiple="field.multiple"
            style="width: 200px"
          >
            <el-option
              v-for="option in field.options"
              :key="option.value"
              :label="option.label"
              :value="option.value"
            />
          </el-select>
        </el-form-item>

        <!-- 日期选择器 -->
        <el-form-item 
          v-else-if="field.type === 'date'" 
          :label="field.label"
          :prop="field.name"
        >
          <el-date-picker
            v-model="searchForm[field.name]"
            :type="field.dateType || 'date'"
            :placeholder="field.placeholder || `请选择${field.label}`"
            :clearable="field.clearable !== false"
            style="width: 200px"
          />
        </el-form-item>

        <!-- 日期范围选择器 -->
        <el-form-item 
          v-else-if="field.type === 'daterange'" 
          :label="field.label"
          :prop="field.name"
        >
          <el-date-picker
            v-model="searchForm[field.name]"
            type="daterange"
            range-separator="至"
            start-placeholder="开始日期"
            end-placeholder="结束日期"
            :clearable="field.clearable !== false"
            style="width: 240px"
          />
        </el-form-item>

        <!-- 级联选择器 -->
        <el-form-item 
          v-else-if="field.type === 'cascader'" 
          :label="field.label"
          :prop="field.name"
        >
          <el-cascader
            v-model="searchForm[field.name]"
            :options="field.options"
            :props="field.cascaderProps"
            :placeholder="field.placeholder || `请选择${field.label}`"
            :clearable="field.clearable !== false"
            style="width: 200px"
          />
        </el-form-item>
      </template>

      <!-- 操作按钮 -->
      <el-form-item>
        <el-button type="primary" @click="handleSearch" :loading="loading">
          <el-icon><Search /></el-icon>
          搜索
        </el-button>
        <el-button @click="handleReset">
          <el-icon><Refresh /></el-icon>
          重置
        </el-button>
        <el-button 
          v-if="showAdvanced" 
          link 
          type="primary" 
          @click="toggleAdvanced"
        >
          {{ isAdvancedVisible ? '收起' : '展开' }}高级搜索
          <el-icon>
            <ArrowUp v-if="isAdvancedVisible" />
            <ArrowDown v-else />
          </el-icon>
        </el-button>
      </el-form-item>
    </el-form>

    <!-- 高级搜索面板 -->
    <div v-if="showAdvanced && isAdvancedVisible" class="advanced-panel">
      <el-form :model="searchForm" :inline="true">
        <template v-for="field in advancedFields" :key="`adv-${field.name}`">
          <!-- 重复上面的字段渲染逻辑 -->
          <el-form-item :label="field.label" :prop="field.name">
            <component 
              :is="getFieldComponent(field.type)"
              v-model="searchForm[field.name]"
              v-bind="getFieldProps(field)"
            />
          </el-form-item>
        </template>
      </el-form>
    </div>

    <!-- 搜索历史 -->
    <div v-if="showHistory && searchHistory.length" class="search-history">
      <div class="history-title">搜索历史</div>
      <el-tag
        v-for="(item, index) in searchHistory.slice(0, 5)"
        :key="index"
        closable
        @click="applyHistorySearch(item)"
        @close="removeHistory(index)"
        class="history-tag"
      >
        {{ item.keyword || '高级搜索' }}
      </el-tag>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, watch, onMounted } from 'vue'
import { Search, Refresh, ArrowUp, ArrowDown } from '@element-plus/icons-vue'
import type { FormInstance } from 'element-plus'

// 定义字段类型
interface SearchField {
  name: string
  label: string
  type: 'input' | 'select' | 'date' | 'daterange' | 'cascader'
  placeholder?: string
  clearable?: boolean
  multiple?: boolean
  options?: Array<{ label: string; value: any }>
  cascaderProps?: any
  dateType?: string
  [key: string]: any
}

// Props定义
interface Props {
  fields: SearchField[]
  advancedFields?: SearchField[]
  showAdvanced?: boolean
  showHistory?: boolean
  loading?: boolean
  defaultValues?: Record<string, any>
}

const props = withDefaults(defineProps<Props>(), {
  advancedFields: () => [],
  showAdvanced: false,
  showHistory: true,
  loading: false,
  defaultValues: () => ({})
})

// Emits定义
interface Emits {
  search: [params: Record<string, any>]
  reset: []
  change: [params: Record<string, any>]
}

const emit = defineEmits<Emits>()

// 响应式数据
const formRef = ref<FormInstance>()
const searchForm = reactive<Record<string, any>>({})
const isAdvancedVisible = ref(false)
const searchHistory = ref<Array<Record<string, any>>>([])

// 计算属性
const allFields = computed(() => [...props.fields, ...props.advancedFields])

// 初始化表单数据
const initFormData = () => {
  allFields.value.forEach(field => {
    if (props.defaultValues[field.name] !== undefined) {
      searchForm[field.name] = props.defaultValues[field.name]
    } else {
      searchForm[field.name] = field.multiple ? [] : ''
    }
  })
}

// 获取字段组件
const getFieldComponent = (type: string) => {
  const componentMap = {
    input: 'el-input',
    select: 'el-select',
    date: 'el-date-picker',
    daterange: 'el-date-picker',
    cascader: 'el-cascader'
  }
  return componentMap[type] || 'el-input'
}

// 获取字段属性
const getFieldProps = (field: SearchField) => {
  const baseProps = {
    placeholder: field.placeholder || `请输入${field.label}`,
    clearable: field.clearable !== false,
    style: 'width: 200px'
  }

  if (field.type === 'select') {
    return {
      ...baseProps,
      multiple: field.multiple
    }
  }

  if (field.type === 'date') {
    return {
      ...baseProps,
      type: field.dateType || 'date'
    }
  }

  if (field.type === 'daterange') {
    return {
      ...baseProps,
      type: 'daterange',
      rangeSeparator: '至',
      startPlaceholder: '开始日期',
      endPlaceholder: '结束日期',
      style: 'width: 240px'
    }
  }

  if (field.type === 'cascader') {
    return {
      ...baseProps,
      options: field.options,
      props: field.cascaderProps
    }
  }

  return baseProps
}

// 搜索处理
const handleSearch = () => {
  // 过滤空值
  const params = Object.entries(searchForm).reduce((acc, [key, value]) => {
    if (value !== '' && value !== null && value !== undefined && 
        !(Array.isArray(value) && value.length === 0)) {
      acc[key] = value
    }
    return acc
  }, {} as Record<string, any>)

  // 保存搜索历史
  saveSearchHistory(params)
  
  emit('search', params)
}

// 重置处理
const handleReset = () => {
  formRef.value?.resetFields()
  initFormData()
  emit('reset')
  emit('search', {})
}

// 切换高级搜索
const toggleAdvanced = () => {
  isAdvancedVisible.value = !isAdvancedVisible.value
}

// 搜索历史管理
const saveSearchHistory = (params: Record<string, any>) => {
  if (Object.keys(params).length === 0) return

  const historyKey = 'gmc_search_history'
  const history = JSON.parse(localStorage.getItem(historyKey) || '[]')
  
  // 去重并添加到开头
  const newHistory = [params, ...history.filter(item => 
    JSON.stringify(item) !== JSON.stringify(params)
  )].slice(0, 10) // 只保留最近10条

  localStorage.setItem(historyKey, JSON.stringify(newHistory))
  searchHistory.value = newHistory
}

const loadSearchHistory = () => {
  const historyKey = 'gmc_search_history'
  const history = JSON.parse(localStorage.getItem(historyKey) || '[]')
  searchHistory.value = history
}

const applyHistorySearch = (historyItem: Record<string, any>) => {
  Object.assign(searchForm, historyItem)
  handleSearch()
}

const removeHistory = (index: number) => {
  searchHistory.value.splice(index, 1)
  const historyKey = 'gmc_search_history'
  localStorage.setItem(historyKey, JSON.stringify(searchHistory.value))
}

// 监听表单变化
watch(searchForm, (newVal) => {
  emit('change', newVal)
}, { deep: true })

// 生命周期
onMounted(() => {
  initFormData()
  if (props.showHistory) {
    loadSearchHistory()
  }
})

// 暴露方法
defineExpose({
  search: handleSearch,
  reset: handleReset,
  getFormData: () => searchForm
})
</script>

<style scoped lang="scss">
.l-search-bar {
  .search-form {
    background: #fff;
    padding: 16px;
    border-radius: 8px;
    margin-bottom: 16px;

    .el-form-item {
      margin-bottom: 16px;
    }
  }

  .advanced-panel {
    background: #f8f9fa;
    padding: 16px;
    border-radius: 8px;
    margin-top: -16px;
    margin-bottom: 16px;
    border-top: 1px solid #e9ecef;
  }

  .search-history {
    .history-title {
      font-size: 12px;
      color: #999;
      margin-bottom: 8px;
    }

    .history-tag {
      margin-right: 8px;
      margin-bottom: 4px;
      cursor: pointer;

      &:hover {
        opacity: 0.8;
      }
    }
  }
}
</style>