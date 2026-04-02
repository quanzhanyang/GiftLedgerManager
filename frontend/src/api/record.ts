import axios from 'axios'

export interface GiftRecord {
  id?: number
  recordDate: string
  name: string
  relationship?: string
  occasion?: string
  amount: number
  type: 'income' | 'expense'
  remark?: string
}

export interface PageResponse<T> {
  content: T[]
  totalElements: number
  totalPages: number
  currentPage: number
  size: number
}

const api = axios.create({
  baseURL: '/api',
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json',
  },
})

api.interceptors.response.use(
  (res) => res,
  (err) => {
    const data = err.response?.data
    let msg = data?.message || data?.error || err.message
    if (typeof data === 'object' && Array.isArray(data.errors)) {
      msg = data.errors.map((e: { defaultMessage?: string }) => e.defaultMessage).join('; ')
    }
    if (err.code === 'ECONNREFUSED') {
      msg = '无法连接后端，请确认后端已启动 (端口 8080)'
    }
    return Promise.reject(new Error(msg || '请求失败'))
  }
)

export const recordApi = {
  getList(params: {
    page?: number
    size?: number
    name?: string
    type?: string
    startDate?: string
    endDate?: string
  }) {
    return api.get<PageResponse<GiftRecord>>('/records', { params })
  },

  getById(id: number) {
    return api.get<GiftRecord>(`/records/${id}`)
  },

  create(data: GiftRecord) {
    return api.post<GiftRecord>('/records', data)
  },

  update(id: number, data: GiftRecord) {
    return api.put<GiftRecord>(`/records/${id}`, data)
  },

  delete(id: number) {
    return api.delete(`/records/${id}`)
  },

  getSummary(startDate: string, endDate: string) {
    return api.get<{ balance: number }>('/records/summary', {
      params: { startDate, endDate },
    })
  },
}
