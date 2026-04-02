<template>
  <el-card>
    <template #header>
      <div style="display:flex;align-items:center;justify-content:space-between;gap:10px">
        <span style="font-weight:700">订单管理</span>
        <div style="display:flex;gap:8px;align-items:center;flex-wrap:wrap">
          <el-input v-model="keyword" placeholder="书名/用户昵称关键字" clearable style="width:220px" />
          <el-select v-model="status" placeholder="状态" clearable style="width:160px">
            <el-option label="申请中" value="APPLYING" />
            <el-option label="待取书" value="WAIT_PICKUP" />
            <el-option label="进行中" value="IN_PROGRESS" />
            <el-option label="待归还" value="WAIT_RETURN" />
            <el-option label="已完成" value="FINISHED" />
            <el-option label="已拒绝" value="REJECTED" />
            <el-option label="已取消" value="CANCELED" />
          </el-select>
          <el-select v-model="mode" placeholder="模式" clearable style="width:140px">
            <el-option label="循环借阅" value="CIRCULATE" />
            <el-option label="爱心漂流" value="DRIFT" />
          </el-select>
          <el-button type="primary" @click="load">查询</el-button>
        </div>
      </div>
    </template>

    <el-table :data="list" style="width:100%">
      <el-table-column prop="id" label="订单ID" width="90" />
      <el-table-column prop="bookTitle" label="图书" min-width="200" />
      <el-table-column prop="mode" label="模式" width="110">
        <template #default="{row}">
          <el-tag :type="row.mode==='CIRCULATE'?'success':'warning'">{{ modeText(row.mode) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="status" label="状态" width="140">
        <template #default="{row}">
          <el-tag type="info">{{ orderStatusText(row.status) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="双方" min-width="160">
        <template #default="{row}">
          <div style="color:#666;font-size:12px">持书人：{{ row.fromNickname }}</div>
          <div style="color:#666;font-size:12px">申请人：{{ row.toNickname }}</div>
        </template>
      </el-table-column>
      <el-table-column prop="dueTime" label="到期" width="180" />
      <el-table-column label="操作" width="240">
        <template #default="{row}">
          <el-button size="small" @click="$router.push('/book/'+row.bookId)">图书</el-button>
          <el-button size="small" type="warning" v-if="['APPLYING','WAIT_PICKUP'].includes(row.status)" @click="forceCancel(row)">强制取消</el-button>
          <el-button size="small" type="danger" v-if="row.status==='IN_PROGRESS'" @click="forceFinish(row)">强制结束</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import request from '../../utils/request'
import { modeText, orderStatusText } from '../../utils/labels'

const keyword = ref('')
const status = ref('')
const mode = ref('')
const list = ref([])

async function load() {
  list.value = await request.get('/admin/orders', { params: { keyword: keyword.value, status: status.value, mode: mode.value } })
}

function forceCancel(row) {
  ElMessageBox.confirm(`确定强制取消订单 ${row.id} 吗？`, '提示', { type: 'warning' })
    .then(async () => {
      await request.post(`/admin/orders/${row.id}/forceCancel`)
      ElMessage.success('已取消')
      await load()
    })
    .catch(() => {})
}

function forceFinish(row) {
  ElMessageBox.confirm(`确定强制结束订单 ${row.id} 吗？`, '提示', { type: 'warning' })
    .then(async () => {
      await request.post(`/admin/orders/${row.id}/forceFinish`)
      ElMessage.success('已结束')
      await load()
    })
    .catch(() => {})
}

onMounted(load)
</script>
