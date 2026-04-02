<template>
  <el-card>
    <template #header>
      <div style="display:flex;align-items:center;justify-content:space-between">
        <span style="font-weight:700">图书管理</span>
        <div style="display:flex;gap:8px;align-items:center">
          <el-input v-model="keyword" placeholder="书名/作者关键字" clearable style="width:220px" />
          <el-select v-model="onShelf" placeholder="上架状态" clearable style="width:140px">
            <el-option label="上架" :value="1" />
            <el-option label="下架" :value="0" />
          </el-select>
          <el-button type="primary" @click="load">搜索</el-button>
        </div>
      </div>
    </template>

    <el-table :data="list" style="width:100%">
      <el-table-column prop="id" label="编号" width="80" />
      <el-table-column label="封面" width="90">
        <template #default="{row}">
          <el-image :src="row.coverUrl" style="width:48px;height:64px;border-radius:6px" fit="cover" />
        </template>
      </el-table-column>
      <el-table-column prop="title" label="书名" min-width="200" />
      <el-table-column prop="author" label="作者" width="140" />

      <el-table-column prop="holderNickname" label="当前持书人" width="120">
        <template #default="{row}">
          <el-tag type="warning" effect="plain" v-if="row.holderNickname">
            {{ row.holderNickname }}
          </el-tag>
          <span v-else>-</span>
        </template>
      </el-table-column>

      <el-table-column prop="mode" label="模式" width="110">
        <template #default="{row}">
          <el-tag :type="row.mode==='CIRCULATE'?'success':'warning'">{{ modeText(row.mode) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="status" label="状态" width="130">
        <template #default="{row}">
          <el-tag type="info">{{ bookStatusText(row.status) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="onShelf" label="上架" width="90">
        <template #default="{row}">
          <el-tag :type="row.onShelf===1?'success':'danger'">{{ row.onShelf===1?'是':'否' }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="220">
        <template #default="{row}">
          <el-button size="small" @click="$router.push('/book/'+row.id)">详情</el-button>
          <el-button size="small" type="danger" v-if="row.onShelf===1" @click="disableBook(row)">强制下架</el-button>
          <el-button size="small" type="success" v-else @click="enableBook(row)">恢复上架</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import request from '../../utils/request'
import { modeText, bookStatusText } from '../../utils/labels'

const keyword = ref('')
const onShelf = ref(null)
const list = ref([])

async function load() {
  list.value = await request.get('/admin/books', { params: { keyword: keyword.value, onShelf: onShelf.value } })
}

function disableBook(row) {
  ElMessageBox.confirm(`确定强制下架《${row.title}》吗？`, '提示', { type: 'warning' })
    .then(async () => {
      await request.post(`/admin/books/${row.id}/disable`)
      ElMessage.success('已下架')
      await load()
    })
    .catch(() => {})
}

function enableBook(row) {
  ElMessageBox.confirm(`确定恢复上架《${row.title}》吗？`, '提示', { type: 'warning' })
    .then(async () => {
      await request.post(`/admin/books/${row.id}/enable`)
      ElMessage.success('已恢复')
      await load()
    })
    .catch(() => {})
}

onMounted(load)
</script>
