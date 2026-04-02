<template>
  <div>
    <el-header height="56px" class="header">
      <div class="header-inner">
        <div class="logo" @click="$router.push('/')">📚 社区图书漂流与共享</div>

        <el-menu mode="horizontal" :ellipsis="false" class="menu" router>
          <el-menu-item index="/">首页</el-menu-item>
          <el-menu-item index="/publish">发布图书</el-menu-item>
          <el-menu-item index="/my/books">我的图书</el-menu-item>
          <el-menu-item index="/my/orders">我的订单</el-menu-item>
          <el-menu-item index="/notifications">站内信</el-menu-item>
          <el-menu-item index="/credit">信用修复</el-menu-item>
          <el-menu-item v-if="auth.user?.role==='ADMIN'" index="/admin/dashboard">管理后台</el-menu-item>
        </el-menu>

        <div class="right">
          <template v-if="auth.token">
            <el-dropdown>
              <span class="user">
                <el-avatar :size="28" :src="auth.user?.avatarUrl || undefined">{{ auth.user?.nickname?.slice(0,1) }}</el-avatar>
                <span style="margin-left:8px">{{ auth.user?.nickname }}</span>
                <span class="score">信用分：{{ auth.user?.creditScore }}</span>
              </span>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item @click="openProfile">个人资料</el-dropdown-item>
                  <el-dropdown-item divided @click="doLogout">退出登录</el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </template>
          <template v-else>
            <el-button type="primary" @click="$router.push('/login')">登录 / 注册</el-button>
          </template>
        </div>
      </div>
    </el-header>

    <div class="container">
      <router-view />
    </div>

    <!-- 个人资料弹窗 -->
    <el-dialog v-model="profileVisible" title="个人资料" width="520px">
      <el-form label-width="90px">
        <el-form-item label="昵称">
          <el-input v-model="profile.nickname" />
        </el-form-item>
        <el-form-item label="手机号">
          <el-input v-model="profile.phone" />
        </el-form-item>
        <el-form-item label="头像">
          <div style="display:flex;gap:10px;align-items:center">
            <el-avatar :size="48" :src="profile.avatarUrl || undefined">{{ profile.nickname?.slice(0,1) }}</el-avatar>
            <el-input v-model="profile.avatarUrl" placeholder="可填预设URL或上传后URL" />
          </div>
          <div style="margin-top:8px">
            <el-upload :show-file-list="false" :http-request="uploadAvatar">
              <el-button>上传头像</el-button>
            </el-upload>
          </div>
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="profileVisible=false">取消</el-button>
        <el-button type="primary" @click="saveProfile">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import request from '../utils/request'
import { useAuthStore } from '../store/auth'

const auth = useAuthStore()

const profileVisible = ref(false)
const profile = reactive({ nickname: '', phone: '', avatarUrl: '' })

function openProfile() {
  if (!auth.user) return
  profile.nickname = auth.user.nickname
  profile.phone = auth.user.phone
  profile.avatarUrl = auth.user.avatarUrl || ''
  profileVisible.value = true
}

async function saveProfile() {
  await request.put('/users/profile', profile)
  ElMessage.success('保存成功')
  // 拉取最新 me（简单起见直接本地更新）
  auth.updateUser({ ...auth.user, ...profile })
  profileVisible.value = false
}

async function uploadAvatar({ file }) {
  const fd = new FormData()
  fd.append('file', file)
  const res = await request.post('/files/upload', fd, { headers: { 'Content-Type': 'multipart/form-data' } })
  profile.avatarUrl = res.url
  ElMessage.success('上传成功（记得点保存）')
}

function doLogout() {
  ElMessageBox.confirm('确定退出登录吗？', '提示', { type: 'warning' })
    .then(() => {
      auth.logout()
      location.href = '/'
    })
    .catch(() => {})
}
</script>

<style scoped>
.header {
  background: #fff;
  border-bottom: 1px solid #eee;
}
.header-inner {
  height: 56px;
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 0 16px;
}
.logo {
  font-weight: 700;
  cursor: pointer;
  white-space: nowrap;
}
.menu {
  flex: 1;
}
.right {
  white-space: nowrap;
}
.user {
  display: inline-flex;
  align-items: center;
  cursor: pointer;
}
.score {
  margin-left: 10px;
  color: #666;
  font-size: 12px;
}
</style>
