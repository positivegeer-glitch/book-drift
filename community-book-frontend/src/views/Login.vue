<template>
  <div class="login-container">
    <div class="bg-overlay"></div>

    <div class="login-content">
      <div class="login-header">
        <h1 class="system-title">社区图书漂流</h1>
        <p class="system-sub">共享阅读 · 传递知识 · 诚信漂流</p>
      </div>

      <el-card class="auth-card" shadow="never">
        <el-tabs v-model="activeTab" stretch class="custom-tabs">

          <el-tab-pane label="登录" name="login">
            <el-form :model="form" class="auth-form" size="large" @submit.prevent>
              <el-form-item>
                <el-input
                    v-model="form.username"
                    placeholder="请输入用户名"
                    :prefix-icon="User"
                />
              </el-form-item>

              <el-form-item>
                <el-input
                    v-model="form.password"
                    type="password"
                    placeholder="请输入密码"
                    show-password
                    :prefix-icon="Lock"
                    @keyup.enter="doLogin"
                />
              </el-form-item>

              <el-button type="primary" class="submit-btn" @click="doLogin" :loading="loading">
                进入系统
              </el-button>
            </el-form>
          </el-tab-pane>

          <el-tab-pane label="注册" name="register">
            <el-form :model="regForm" class="auth-form" size="large" @submit.prevent>
              <el-form-item>
                <el-input
                    v-model="regForm.username"
                    placeholder="设置用户名"
                    :prefix-icon="User"
                />
              </el-form-item>

              <el-form-item>
                <el-input
                    v-model="regForm.password"
                    type="password"
                    placeholder="设置密码"
                    show-password
                    :prefix-icon="Lock"
                />
              </el-form-item>

              <el-form-item>
                <el-input
                    v-model="regForm.phone"
                    placeholder="手机号 (方便联系)"
                    :prefix-icon="Iphone"
                />
              </el-form-item>

              <el-form-item>
                <el-input
                    v-model="regForm.nickname"
                    placeholder="用户昵称"
                    :prefix-icon="Postcard"
                />
              </el-form-item>

              <el-button type="success" class="submit-btn" @click="doRegister" :loading="loading">
                立即注册
              </el-button>
            </el-form>
          </el-tab-pane>
        </el-tabs>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, Lock, Postcard, Iphone } from '@element-plus/icons-vue' // 引入图标
import request from '../utils/request'
import { useAuthStore } from '../store/auth'

const router = useRouter()
const auth = useAuthStore()

const activeTab = ref('login')
const loading = ref(false)

// 登录表单
const form = reactive({
  username: '',
  password: ''
})

// 注册表单 - 严格对应您的4个字段
const regForm = reactive({
  username: '',
  password: '',
  phone: '',
  nickname: ''
})

// 登录逻辑
async function doLogin() {
  if (!form.username || !form.password) return ElMessage.warning('请输入账号密码')

  loading.value = true
  try {
    const res = await request.post('/auth/login', form)
    auth.setLogin(res.token, res.user)
    ElMessage.success('登录成功')

    if (res.user.role === 'ADMIN') {
      router.push('/admin/dashboard')
    } else {
      router.push('/')
    }
  } catch (e) {
    // 错误处理
  } finally {
    loading.value = false
  }
}

// 注册逻辑
async function doRegister() {
  // 简单校验
  if (!regForm.username || !regForm.password || !regForm.phone || !regForm.nickname) {
    return ElMessage.warning('请填写完整注册信息')
  }

  loading.value = true
  try {
    // 直接发送这4个字段给后端
    await request.post('/auth/register', regForm)
    ElMessage.success('注册成功，请登录')

    // 注册成功后自动切回登录 Tab，并填入用户名
    activeTab.value = 'login'
    form.username = regForm.username
    form.password = ''
  } catch (e) {
    // 错误处理
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
/* 容器：全屏背景 */
.login-container {
  height: 100vh;
  width: 100vw;
  /* 背景图：深色书架氛围 */
  background: url('https://images.unsplash.com/photo-1481627834876-b7833e8f5570?auto=format&fit=crop&w=1920&q=80') no-repeat center center;
  background-size: cover;
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
}

/* 遮罩 */
.bg-overlay {
  position: absolute;
  top: 0; left: 0; right: 0; bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  z-index: 0;
}

.login-content {
  position: relative;
  z-index: 1;
  text-align: center;
  animation: fadeInDown 0.8s ease-out;
}

.login-header {
  margin-bottom: 30px;
  color: #fff;
  text-shadow: 0 4px 12px rgba(0,0,0,0.5);
}

.system-title {
  font-size: 32px;
  font-weight: 700;
  margin: 0;
  letter-spacing: 2px;
}

.system-sub {
  font-size: 14px;
  margin-top: 8px;
  opacity: 0.9;
  font-weight: 300;
  letter-spacing: 4px;
}

/* 毛玻璃卡片 */
.auth-card {
  width: 400px;
  background: rgba(255, 255, 255, 0.15); /* 微透白 */
  backdrop-filter: blur(20px); /* 模糊 */
  -webkit-backdrop-filter: blur(20px);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 16px;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
  overflow: hidden;
}

.auth-form {
  padding: 20px 10px 10px;
}

/* 输入框样式优化 */
:deep(.el-input__wrapper) {
  background-color: rgba(255, 255, 255, 0.8) !important;
  border-radius: 8px;
  box-shadow: none !important;
  border: 1px solid transparent;
  transition: all 0.3s;
}

:deep(.el-input__wrapper.is-focus) {
  background-color: #fff !important;
  border-color: #409eff;
  box-shadow: 0 0 0 1px #409eff !important;
}

/* 按钮样式 */
.submit-btn {
  width: 100%;
  height: 44px;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  letter-spacing: 1px;
  margin-top: 10px;
  transition: transform 0.1s;
}
.submit-btn:active {
  transform: scale(0.98);
}

/* Tabs 样式优化 */
:deep(.el-tabs__item) {
  color: rgba(255, 255, 255, 0.7) !important;
  font-size: 16px;
}
:deep(.el-tabs__item.is-active) {
  color: #fff !important;
  font-weight: 700;
  text-shadow: 0 0 10px rgba(255,255,255,0.5);
}
:deep(.el-tabs__nav-wrap::after) {
  background-color: rgba(255, 255, 255, 0.1);
}
:deep(.el-tabs__active-bar) {
  background-color: #fff;
  height: 3px;
  border-radius: 2px;
}

/* 动画 */
@keyframes fadeInDown {
  from { opacity: 0; transform: translateY(-20px); }
  to { opacity: 1; transform: translateY(0); }
}
</style>