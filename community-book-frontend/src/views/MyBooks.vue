<template>
  <el-card>
    <template #header><span style="font-weight:700">我的图书管理</span></template>

    <el-tabs v-model="tab" @tab-change="load">
      <el-tab-pane label="我发布的" name="published">
        <el-empty v-if="published.length===0" description="暂无发布图书" />
        <el-table v-else :data="published" style="width:100%">
          <el-table-column label="封面" width="90">
            <template #default="{row}">
              <el-image :src="row.coverUrl" style="width:48px;height:64px;border-radius:6px" fit="cover" />
            </template>
          </el-table-column>
          <el-table-column prop="title" label="书名" />
          <el-table-column prop="mode" label="模式" width="110">
            <template #default="{row}">
              <el-tag :type="row.mode==='CIRCULATE'?'success':'warning'">{{ modeText(row.mode) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="status" label="状态" width="120">
            <template #default="{row}">
              <el-tag type="info">{{ bookStatusText(row.status) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="onShelf" label="上架" width="90">
            <template #default="{row}">
              <el-tag :type="row.onShelf===1?'success':'danger'">{{ row.onShelf===1?'是':'否' }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="操作" width="180">
            <template #default="{row}">
              <el-button size="small" @click="$router.push('/book/'+row.id)">详情</el-button>
              <el-button size="small" type="warning" v-if="row.onShelf===1" @click="shelf(row,false)">下架</el-button>
              <el-button size="small" type="success" v-else @click="shelf(row,true)">上架</el-button>
            </template>
          </el-table-column>
        </el-table>
      </el-tab-pane>

      <el-tab-pane label="我持有的" name="holding">
        <el-alert
          title="提示：归还/传递操作会根据你当前订单状态自动显示按钮"
          type="info"
          show-icon
          :closable="false"
          style="margin-bottom:12px"
        />
        <el-empty v-if="holding.length===0" description="当前没有持有图书" />
        <el-table v-else :data="holding" style="width:100%">
          <el-table-column label="封面" width="90">
            <template #default="{row}">
              <el-image :src="row.coverUrl" style="width:48px;height:64px;border-radius:6px" fit="cover" />
            </template>
          </el-table-column>
          <el-table-column prop="title" label="书名" />
          <el-table-column prop="mode" label="模式" width="110">
            <template #default="{row}">
              <el-tag :type="row.mode==='CIRCULATE'?'success':'warning'">{{ modeText(row.mode) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="status" label="状态" width="120">
            <template #default="{row}">
              <el-tag type="info">{{ bookStatusText(row.status) }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="当前订单" width="220">
            <template #default="{row}">
              <div v-if="activeOrderMap[row.id]">
                <div>订单ID：{{ activeOrderMap[row.id].id }}</div>
                <div>状态：{{ orderStatusText(activeOrderMap[row.id].status) }}</div>
              </div>
              <span v-else style="color:#999">无进行中订单</span>
            </template>
          </el-table-column>
          <el-table-column label="操作" width="260">
            <template #default="{row}">
              <el-button size="small" @click="$router.push('/book/'+row.id)">详情</el-button>

              <template v-if="activeOrderMap[row.id]">
                <el-button
                  v-if="activeOrderMap[row.id].mode==='CIRCULATE' && activeOrderMap[row.id].status==='IN_PROGRESS' && isMe(activeOrderMap[row.id].toUserId)"
                  size="small"
                  type="primary"
                  @click="applyReturn(activeOrderMap[row.id])"
                >发起归还</el-button>

                <el-button
                  v-if="activeOrderMap[row.id].mode==='DRIFT' && activeOrderMap[row.id].status==='IN_PROGRESS' && isMe(activeOrderMap[row.id].toUserId)"
                  size="small"
                  type="primary"
                  @click="finishDrift(activeOrderMap[row.id])"
                >传递结束</el-button>
              </template>
            </template>
          </el-table-column>
        </el-table>
      </el-tab-pane>
    </el-tabs>
  </el-card>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { ElMessage } from 'element-plus'
import request from '../utils/request'
import { modeText, bookStatusText, orderStatusText } from '../utils/labels'
import { useAuthStore } from '../store/auth'

const auth = useAuthStore()

const tab = ref('published')
const published = ref([])
const holding = ref([])

const activeOrderMap = ref({})

function isMe(uid) {
  return auth.user && auth.user.id === uid
}

async function load() {
  if (tab.value === 'published') {
    published.value = await request.get('/books/my/published')
  } else {
    holding.value = await request.get('/books/my/holding')
    const orders = await request.get('/orders/my')
    const map = {}
    for (const o of orders) {
      if (['APPLYING','WAIT_PICKUP','IN_PROGRESS','WAIT_RETURN'].includes(o.status)) {
        map[o.bookId] = o
      }
    }
    activeOrderMap.value = map
  }
}

async function shelf(row, on) {
  await request.put('/books/' + row.id + '/shelf', null, { params: { on } })
  ElMessage.success(on ? '已上架' : '已下架')
  await load()
}

async function applyReturn(order) {
  await request.post(`/orders/${order.id}/return/apply`)
  ElMessage.success('已发起归还，归还码已发送给原主，请线下归还并等待原主核销')
  await load()
}

async function finishDrift(order) {
  await request.post(`/orders/${order.id}/drift/finish`)
  ElMessage.success('已结束本轮漂流，书籍回到闲置状态')
  await load()
}

onMounted(load)
</script>
