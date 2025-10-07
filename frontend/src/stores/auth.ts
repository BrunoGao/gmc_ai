import { defineStore } from 'pinia'
import { ref } from 'vue'
import type { User } from '@/types'
import { login as loginApi, logout as logoutApi, getCurrentUser } from '@/api/auth'

export const useAuthStore = defineStore(
  'auth',
  () => {
    const token = ref<string>('')
    const user = ref<User | null>(null)

    const login = async (username: string, password: string) => {
      try {
        const result = await loginApi({ username, password })
        token.value = result.data
        await fetchUser()
        return true
      } catch (error) {
        console.error('Login failed:', error)
        throw error
      }
    }

    const logout = async () => {
      try {
        await logoutApi()
      } catch (error) {
        console.error('Logout failed:', error)
      } finally {
        token.value = ''
        user.value = null
      }
    }

    const fetchUser = async () => {
      if (!token.value) return
      
      try {
        const result = await getCurrentUser()
        user.value = result.data
      } catch (error) {
        console.error('Fetch user failed:', error)
        token.value = ''
        user.value = null
      }
    }

    return {
      token,
      user,
      login,
      logout,
      fetchUser
    }
  },
  {
    persist: {
      storage: localStorage,
      paths: ['token']
    }
  }
)