<!-- JSON Schema驱动表单组件 -->
<template>
  <div class="l-form-pro">
    <FormProvider :form="form">
      <SchemaField :schema="schema" />
      
      <div v-if="!hideActions" class="form-actions">
        <el-button 
          type="primary" 
          :loading="loading"
          @click="handleSubmit"
        >
          {{ submitText }}
        </el-button>
        <el-button v-if="!hideReset" @click="handleReset">
          {{ resetText }}
        </el-button>
        <slot name="actions" :form="form" :values="form.values" />
      </div>
    </FormProvider>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watch } from 'vue'
import { createForm } from '@formily/core'
import { FormProvider, createSchemaField } from '@formily/vue'
import { 
  Input,
  Select,
  DatePicker,
  Cascader,
  Radio,
  Checkbox,
  Switch,
  Rate,
  Slider,
  Upload,
  FormItem,
  FormButtonGroup,
  Submit,
  Reset
} from '@formily/element-plus'

// 创建Schema字段组件
const SchemaField = createSchemaField({
  components: {
    Input,
    Select,
    DatePicker,
    Cascader,
    Radio,
    Checkbox,
    Switch,
    Rate,
    Slider,
    Upload,
    FormItem,
    FormButtonGroup,
    Submit,
    Reset
  }
})

interface Props {
  schema: any // JSON Schema
  defaultValues?: Record<string, any>
  loading?: boolean
  hideActions?: boolean
  hideReset?: boolean
  submitText?: string
  resetText?: string
  validateFirst?: boolean
}

const props = withDefaults(defineProps<Props>(), {
  defaultValues: () => ({}),
  loading: false,
  hideActions: false,
  hideReset: false,
  submitText: '提交',
  resetText: '重置',
  validateFirst: true
})

interface Emits {
  submit: [values: any]
  change: [values: any]
  validate: [errors: any[]]
}

const emit = defineEmits<Emits>()

// 创建表单实例
const form = createForm({
  initialValues: props.defaultValues,
  validateFirst: props.validateFirst
})

// 提交处理
const handleSubmit = async () => {
  try {
    const values = await form.submit()
    emit('submit', values)
  } catch (errors) {
    emit('validate', errors)
  }
}

// 重置处理
const handleReset = () => {
  form.reset()
}

// 监听表单变化
form.onValuesChange((values) => {
  emit('change', values)
})

// 监听默认值变化
watch(() => props.defaultValues, (newValues) => {
  form.setInitialValues(newValues, 'overwrite')
}, { deep: true })

// 暴露表单实例和方法
defineExpose({
  form,
  submit: handleSubmit,
  reset: handleReset,
  validate: () => form.validate(),
  setValues: (values: any) => form.setValues(values),
  getValues: () => form.values
})
</script>

<style scoped lang="scss">
.l-form-pro {
  .form-actions {
    margin-top: 24px;
    text-align: center;

    .el-button {
      margin: 0 8px;
    }
  }
}
</style>