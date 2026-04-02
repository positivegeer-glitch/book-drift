import { createRouter, createWebHistory } from 'vue-router'
import { useAuthStore } from '../store/auth'

const routes = [
  { path: '/login', component: () => import('../views/Login.vue') },

  {
    path: '/',
    component: () => import('../layout/Layout.vue'),
    children: [
      { path: '', component: () => import('../views/Home.vue') },
      { path: 'book/:id', component: () => import('../views/BookDetail.vue') },
      { path: 'publish', meta: { auth: true }, component: () => import('../views/Publish.vue') },
      { path: 'my/books', meta: { auth: true }, component: () => import('../views/MyBooks.vue') },
      { path: 'my/orders', meta: { auth: true }, component: () => import('../views/MyOrders.vue') },
      { path: 'notifications', meta: { auth: true }, component: () => import('../views/Notifications.vue') },
      { path: 'credit', meta: { auth: true }, component: () => import('../views/CreditRepair.vue') }
    ]
  },

  {
    path: '/admin',
    component: () => import('../layout/AdminLayout.vue'),
    meta: { auth: true, admin: true },
    children: [
      { path: 'dashboard', component: () => import('../views/admin/Dashboard.vue') },
      { path: 'users', component: () => import('../views/admin/Users.vue') },
      { path: 'books', component: () => import('../views/admin/Books.vue') },
      { path: 'orders', component: () => import('../views/admin/Orders.vue') },
      { path: 'announcements', component: () => import('../views/admin/Announcements.vue') },
      { path: 'quiz', component: () => import('../views/admin/Quiz.vue') }
    ]
  },

  { path: '/:pathMatch(.*)*', redirect: '/' }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to) => {
  const auth = useAuthStore()
  if (to.meta.auth && !auth.token) {
    return '/login'
  }
  if (to.meta.admin) {
    if (!auth.user || auth.user.role !== 'ADMIN') {
      return '/'
    }
  }
})

export default router
