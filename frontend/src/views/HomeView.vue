<template>
  <div class="home-view">
    <header class="header">
      <div class="header-datetime">{{ currentTime }}</div>
      <h1>礼账管理系统</h1>
      <p class="subtitle">Gift Ledger Management</p>
    </header>

    <main class="main-content">
      <el-card class="search-card">
        <el-form :inline="true" :model="searchForm" class="search-form">
          <el-form-item label="姓名">
            <el-input v-model="searchForm.name" placeholder="搜索姓名" clearable style="width: 140px" />
          </el-form-item>
          <el-form-item label="类型">
            <el-select v-model="searchForm.type" placeholder="全部" clearable style="width: 120px">
              <el-option label="收礼" value="income" />
              <el-option label="送礼" value="expense" />
            </el-select>
          </el-form-item>
          <el-form-item label="日期范围">
            <el-date-picker
              v-model="searchForm.dateRange"
              type="daterange"
              range-separator="至"
              start-placeholder="开始日期"
              end-placeholder="结束日期"
              value-format="YYYY-MM-DD"
              style="width: 260px"
            />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" @click="loadData">查询</el-button>
            <el-button @click="resetSearch">重置</el-button>
          </el-form-item>
        </el-form>
      </el-card>

      <el-card class="table-card">
        <template #header>
          <div class="card-header">
            <span>礼账记录</span>
            <el-button type="primary" @click="openDialog()">
              <el-icon><Plus /></el-icon>
              新增记录
            </el-button>
          </div>
        </template>

        <el-table :data="records" stripe style="width: 100%" v-loading="loading">
          <el-table-column prop="recordDate" label="日期" width="120" />
          <el-table-column prop="name" label="姓名" width="100" />
          <el-table-column prop="relationship" label="关系" width="100" />
          <el-table-column prop="occasion" label="事由" width="120" />
          <el-table-column prop="amount" label="金额" width="120">
            <template #default="{ row }">
              <span :class="row.type === 'income' ? 'amount-income' : 'amount-expense'">
                {{ row.type === 'income' ? '+' : '-' }}¥{{ row.amount.toFixed(2) }}
              </span>
            </template>
          </el-table-column>
          <el-table-column prop="type" label="类型" width="80">
            <template #default="{ row }">
              <el-tag :type="row.type === 'income' ? 'success' : 'warning'" size="small">
                {{ row.type === 'income' ? '收礼' : '送礼' }}
              </el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="remark" label="备注" min-width="150" show-overflow-tooltip />
          <el-table-column label="操作" width="160" fixed="right">
            <template #default="{ row }">
              <el-button type="primary" link size="small" @click="openDialog(row)">编辑</el-button>
              <el-button type="danger" link size="small" @click="handleDelete(row)">删除</el-button>
            </template>
          </el-table-column>
        </el-table>

        <div class="pagination-wrap">
          <el-pagination
            v-model:current-page="pagination.page"
            v-model:page-size="pagination.size"
            :page-sizes="[10, 20, 50]"
            :total="pagination.total"
            layout="total, sizes, prev, pager, next"
            @size-change="loadData"
            @current-change="loadData"
          />
        </div>
      </el-card>

      <el-card class="summary-card" v-if="summaryVisible">
        <h3>统计汇总</h3>
        <p>所选日期范围内结余：<strong :class="summaryBalance >= 0 ? 'balance-positive' : 'balance-negative'">¥{{ summaryBalance.toFixed(2) }}</strong></p>
      </el-card>
    </main>

    <el-dialog v-model="dialogVisible" :title="editingId ? '编辑记录' : '新增记录'" width="500px" destroy-on-close @close="resetForm">
      <el-form ref="formRef" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="日期" prop="recordDate">
          <el-date-picker v-model="form.recordDate" type="date" placeholder="选择日期" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="姓名" prop="name">
          <el-input v-model="form.name" placeholder="请输入姓名" />
        </el-form-item>
        <el-form-item label="关系" prop="relationship">
          <el-input v-model="form.relationship" placeholder="如：亲戚、同事、朋友" />
        </el-form-item>
        <el-form-item label="事由" prop="occasion">
          <el-select v-model="form.occasion" placeholder="请选择或输入" filterable allow-create style="width: 100%">
            <el-option label="婚礼" value="婚礼" />
            <el-option label="丧事" value="丧事" />
            <el-option label="乔迁" value="乔迁" />
            <el-option label="生日" value="生日" />
            <el-option label="满月" value="满月" />
            <el-option label="升学" value="升学" />
            <el-option label="其他" value="其他" />
          </el-select>
        </el-form-item>
        <el-form-item label="类型" prop="type">
          <el-radio-group v-model="form.type">
            <el-radio value="income">收礼</el-radio>
            <el-radio value="expense">送礼</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="金额" prop="amount">
          <el-input-number v-model="form.amount" :min="0" :precision="2" style="width: 100%" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" :rows="3" placeholder="备注信息" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitForm">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, onUnmounted } from 'vue'
import { ElMessage, ElMessageBox, type FormInstance, type FormRules } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import { recordApi, type GiftRecord } from '@/api/record'
import dayjs from 'dayjs'

const loading = ref(false)
const records = ref<GiftRecord[]>([])
const dialogVisible = ref(false)
const editingId = ref<number | null>(null)
const formRef = ref<FormInstance>()

const searchForm = reactive<{
  name: string
  type: string
  dateRange: [string, string] | null
}>({
  name: '',
  type: '',
  dateRange: null,
})

const pagination = reactive({
  page: 1,
  size: 10,
  total: 0,
})

const form = reactive<GiftRecord>({
  recordDate: dayjs().format('YYYY-MM-DD'),
  name: '',
  relationship: '',
  occasion: '',
  amount: 0,
  type: 'income',
  remark: '',
})

const rules: FormRules = {
  recordDate: [{ required: true, message: '请选择日期', trigger: 'change' }],
  name: [{ required: true, message: '请输入姓名', trigger: 'blur' }],
  amount: [{ required: true, message: '请输入金额', trigger: 'blur' }],
}

const summaryBalance = ref(0)
const summaryVisible = ref(false)

const currentTime = ref(dayjs().format('YYYY-MM-DD HH:mm:ss'))
let timeTimer: ReturnType<typeof setInterval> | null = null

const loadData = async () => {
  loading.value = true
  try {
    const params: Record<string, unknown> = {
      page: pagination.page - 1,
      size: pagination.size,
    }
    if (searchForm.name) params.name = searchForm.name
    if (searchForm.type) params.type = searchForm.type
    if (searchForm.dateRange?.length === 2) {
      params.startDate = searchForm.dateRange[0]
      params.endDate = searchForm.dateRange[1]
    }

    const res = await recordApi.getList(params)
    records.value = res.data.content
    pagination.total = res.data.totalElements

    if (searchForm.dateRange?.length === 2) {
      const summaryRes = await recordApi.getSummary(searchForm.dateRange[0], searchForm.dateRange[1])
      summaryBalance.value = summaryRes.data.balance
      summaryVisible.value = true
    } else {
      summaryVisible.value = false
    }
  } catch (err) {
    ElMessage.error('加载数据失败')
    console.error(err)
  } finally {
    loading.value = false
  }
}

const resetSearch = () => {
  searchForm.name = ''
  searchForm.type = ''
  searchForm.dateRange = null
  pagination.page = 1
  loadData()
}

const openDialog = (row?: GiftRecord) => {
  if (row) {
    editingId.value = row.id!
    Object.assign(form, {
      recordDate: row.recordDate,
      name: row.name,
      relationship: row.relationship || '',
      occasion: row.occasion || '',
      amount: row.amount,
      type: row.type,
      remark: row.remark || '',
    })
  } else {
    editingId.value = null
    resetForm()
  }
  dialogVisible.value = true
}

const resetForm = () => {
  form.recordDate = dayjs().format('YYYY-MM-DD')
  form.name = ''
  form.relationship = ''
  form.occasion = ''
  form.amount = 0
  form.type = 'income'
  form.remark = ''
}

const submitForm = async () => {
  if (!formRef.value) return
  await formRef.value.validate(async (valid) => {
    if (!valid) return
    try {
      const data: GiftRecord = {
        recordDate: form.recordDate,
        name: form.name.trim(),
        relationship: form.relationship?.trim() || '',
        occasion: form.occasion?.trim() || '',
        amount: Number(form.amount) || 0,
        type: form.type,
        remark: form.remark?.trim() || '',
      }
      if (editingId.value) {
        await recordApi.update(editingId.value, data)
        ElMessage.success('更新成功')
      } else {
        await recordApi.create(data)
        ElMessage.success('添加成功')
      }
      dialogVisible.value = false
      loadData()
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : '操作失败'
      ElMessage.error(msg)
      console.error(err)
    }
  })
}

const handleDelete = (row: GiftRecord) => {
  ElMessageBox.confirm(`确定要删除 "${row.name}" 的礼账记录吗？`, '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning',
  }).then(async () => {
    try {
      await recordApi.delete(row.id!)
      ElMessage.success('删除成功')
      loadData()
    } catch (err) {
      ElMessage.error('删除失败')
      console.error(err)
    }
  })
}

onMounted(() => {
  loadData()
  timeTimer = setInterval(() => {
    currentTime.value = dayjs().format('YYYY-MM-DD HH:mm:ss')
  }, 1000)
})

onUnmounted(() => {
  if (timeTimer) clearInterval(timeTimer)
})
</script>

<style scoped>
.home-view {
  max-width: 1200px;
  margin: 0 auto;
  padding: 24px;
}
.header {
  position: relative;
  text-align: center;
  padding: 32px 24px;
  color: #fff;
}
.header-datetime {
  position: absolute;
  top: 24px;
  right: 24px;
  font-size: 1rem;
  font-weight: 500;
  opacity: 0.95;
  letter-spacing: 1px;
}
.header h1 {
  font-size: 2rem;
  font-weight: 600;
  letter-spacing: 4px;
}
.subtitle {
  margin-top: 8px;
  opacity: 0.8;
  font-size: 0.9rem;
}
.main-content {
  display: flex;
  flex-direction: column;
  gap: 20px;
}
.search-card,
.table-card {
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
}
.search-form {
  margin-bottom: 0;
}
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
.pagination-wrap {
  margin-top: 16px;
  display: flex;
  justify-content: flex-end;
}
.amount-income {
  color: #67c23a;
  font-weight: 500;
}
.amount-expense {
  color: #e6a23c;
  font-weight: 500;
}
.summary-card {
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
}
.summary-card h3 {
  margin-bottom: 12px;
  font-size: 1rem;
}
.balance-positive {
  color: #67c23a;
  font-size: 1.2rem;
}
.balance-negative {
  color: #f56c6c;
  font-size: 1.2rem;
}
</style>
