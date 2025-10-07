import { createRouter, createWebHistory } from 'vue-router'
import type { RouteRecordRaw } from 'vue-router'
import { useAuthStore } from '@/stores/auth'

const routes: RouteRecordRaw[] = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/Login.vue'),
    meta: {
      title: '登录',
      requiresAuth: false
    }
  },
  {
    path: '/',
    redirect: '/dashboard'
  },
  {
    path: '/dashboard',
    component: () => import('@/layout/index.vue'),
    children: [
      {
        path: '',
        name: 'Dashboard',
        component: () => import('@/views/dashboard/index.vue'),
        meta: {
          title: '数据看板',
          requiresAuth: true
        }
      }
    ]
  },
  {
    path: '/achievement',
    component: () => import('@/layout/index.vue'),
    children: [
      {
        path: 'list',
        name: 'AchievementList',
        component: () => import('@/views/achievement/list.vue'),
        meta: {
          title: '成果展示',
          requiresAuth: true
        }
      },
      {
        path: 'publish',
        name: 'AchievementPublish',
        component: () => import('@/views/achievement/publish.vue'),
        meta: {
          title: '发布成果',
          requiresAuth: true
        }
      },
      {
        path: 'detail/:id',
        name: 'AchievementDetail',
        component: () => import('@/views/achievement/detail.vue'),
        meta: {
          title: '成果详情',
          requiresAuth: true
        }
      }
    ]
  },
  {
    path: '/requirement',
    component: () => import('@/layout/index.vue'),
    children: [
      {
        path: 'list',
        name: 'RequirementList',
        component: () => import('@/views/requirement/list.vue'),
        meta: {
          title: '需求广场',
          requiresAuth: true
        }
      },
      {
        path: 'publish',
        name: 'RequirementPublish',
        component: () => import('@/views/requirement/publish.vue'),
        meta: {
          title: '发布需求',
          requiresAuth: true
        }
      }
    ]
  },
  {
    path: '/matching',
    component: () => import('@/layout/index.vue'),
    children: [
      {
        path: 'record',
        name: 'MatchingRecord',
        component: () => import('@/views/matching/record.vue'),
        meta: {
          title: '撮合记录',
          requiresAuth: true
        }
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  const authStore = useAuthStore()
  
  if (to.meta.requiresAuth && !authStore.token) {
    next('/login')
  } else {
    next()
  }
})

export default router