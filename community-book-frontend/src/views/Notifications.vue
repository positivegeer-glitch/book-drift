<template>
  <el-card>
    <template #header>
      <div style="display:flex;align-items:center;justify-content:space-between">
        <span style="font-weight:700">站内信通知</span>
        <el-button @click="readAll">一键已读</el-button>
      </div>
    </template>

    <el-empty v-if="list.length===0" description="暂无通知" />

    <el-timeline v-else>
      <el-timeline-item v-for="n in list" :key="n.id" :timestamp="n.createTime">
        <div style="display:flex;align-items:center;justify-content:space-between;gap:10px">
          <div>
            <el-tag size="small" :type="n.isRead===1?'info':'warning'">{{ n.isRead===1?'已读':'未读' }}</el-tag>
            <b style="margin-left:6px">{{ n.title }}</b>
          </div>
          <div style="display:flex;gap:6px">
            <el-button size="small" v-if="n.relatedBookId" @click="$router.push('/book/'+n.relatedBookId)">图书</el-button>
            <el-button size="small" type="primary" v-if="n.isRead===0" @click="readOne(n)">标记已读</el-button>
          </div>
        </div>
        <div style="color:#666;margin-top:6px;white-space:pre-wrap">{{ n.content }}</div>
      </el-timeline-item>
    </el-timeline>
  </el-card>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { ElMessage } from 'element-plus'
import request from '../utils/request'

const list = ref([])

async function load() {
  list.value = await request.get('/notifications')
}

async function readAll() {
  await request.post('/notifications/readAll')
  ElMessage.success('已全部标记已读')
  await load()
}

async function readOne(n) {
  await request.post(`/notifications/${n.id}/read`)
  ElMessage.success('已读')
  await load()
}

onMounted(load)
</script>
