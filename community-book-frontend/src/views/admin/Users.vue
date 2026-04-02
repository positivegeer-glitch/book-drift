<template>
  <el-card>
    <template #header>
      <div style="display:flex;align-items:center;justify-content:space-between">
        <span style="font-weight:700">用户管理</span>
        <div style="display:flex;gap:8px">
          <el-input v-model="keyword" placeholder="用户名/昵称/手机号" clearable style="width:240px" />
          <el-button type="primary" @click="load">搜索</el-button>
        </div>
      </div>
    </template>

    <el-table :data="list" style="width:100%">
      <el-table-column prop="id" label="编号" width="80" />
      <el-table-column prop="username" label="用户名" width="140" />
      <el-table-column prop="nickname" label="昵称" width="140" />
      <el-table-column prop="phone" label="手机号" width="140" />
      <el-table-column prop="creditScore" label="信用分" width="100" />
      <el-table-column prop="role" label="角色" width="100">
        <template #default="{row}">
          <el-tag type="info">{{ roleText(row.role) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="status" label="状态" width="110">
        <template #default="{row}">
          <el-tag :type="row.status==='NORMAL'?'success':'danger'">{{ userStatusText(row.status) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="180">
        <template #default="{row}">
          <el-button size="small" type="danger" v-if="row.status==='NORMAL'" @click="ban(row)">封号</el-button>
          <el-button size="small" type="success" v-else @click="unban(row)">解封</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import request from '../../utils/request'
import { roleText, userStatusText } from '../../utils/labels'

const keyword = ref('')
const list = ref([])

async function load() {
  list.value = await request.get('/admin/users', { params: { keyword: keyword.value } })
}

function ban(row) {
  ElMessageBox.confirm(`确定封禁用户 ${row.username} 吗？`, '提示', { type: 'warning' })
    .then(async () => {
      await request.post(`/admin/users/${row.id}/ban`)
      ElMessage.success('已封禁')
      await load()
    })
    .catch(() => {})
}

function unban(row) {
  ElMessageBox.confirm(`确定解封用户 ${row.username} 吗？`, '提示', { type: 'warning' })
    .then(async () => {
      await request.post(`/admin/users/${row.id}/unban`)
      ElMessage.success('已解封')
      await load()
    })
    .catch(() => {})
}

onMounted(load)
</script>
