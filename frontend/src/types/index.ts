export interface User {
  id: number
  username: string
  realName: string
  email?: string
  phone?: string
  avatar?: string
  userType: number
  status: number
}

export interface LoginRequest {
  username: string
  password: string
}

export interface ApiResponse<T = any> {
  code: number
  message: string
  data: T
  timestamp: number
}

export interface Achievement {
  id: number
  title: string
  subtitle?: string
  abstractText?: string
  description?: string
  categoryId?: number
  subCategoryId?: number
  keywords?: string
  maturityLevel?: number
  institutionId: number
  contactPerson?: string
  contactPhone?: string
  contactEmail?: string
  coverImage?: string
  status: number
  auditStatus: number
  viewCount: number
  createdAt: string
}

export interface Requirement {
  id: number
  title: string
  description: string
  categoryId?: number
  urgencyLevel: number
  budgetMin?: number
  budgetMax?: number
  contactPerson: string
  contactPhone: string
  status: number
  createdAt: string
}