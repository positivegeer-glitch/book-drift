import { defineStore } from 'pinia'

export const useAuthStore = defineStore('auth', {
  state: () => ({
    token: localStorage.getItem('TOKEN') || '',
    user: localStorage.getItem('USER') ? JSON.parse(localStorage.getItem('USER')) : null
  }),
  actions: {
    setLogin(token, user) {
      this.token = token
      this.user = user
      localStorage.setItem('TOKEN', token)
      localStorage.setItem('USER', JSON.stringify(user))
    },
    logout() {
      this.token = ''
      this.user = null
      localStorage.removeItem('TOKEN')
      localStorage.removeItem('USER')
    },
    updateUser(user) {
      this.user = user
      localStorage.setItem('USER', JSON.stringify(user))
    }
  }
})
