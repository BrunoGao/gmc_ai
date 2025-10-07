import request from '@/utils/request'
import type { LoginRequest, ApiResponse, User } from '@/types'

export const login = (data: LoginRequest): Promise<ApiResponse<string>> => {
  return request.post('/api/user/auth/login', data)
}

export const logout = (): Promise<ApiResponse> => {
  return request.post('/api/user/auth/logout')
}

export const getCurrentUser = (): Promise<ApiResponse<User>> => {
  return request.get('/api/user/auth/current')
}