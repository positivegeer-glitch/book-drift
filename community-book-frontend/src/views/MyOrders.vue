<template>
  <el-card>
    <template #header><span style="font-weight:700">我的订单</span></template>

    <el-table :data="orders" style="width:100%">
      <el-table-column label="图书" min-width="240">
        <template #default="{row}">
          <div style="display:flex;gap:10px;align-items:center">
            <el-image :src="row.bookCoverUrl" style="width:42px;height:56px;border-radius:6px" fit="cover" />
            <div style="min-width:0">
              <div style="font-weight:700;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">{{ row.bookTitle }}</div>
              <div style="color:#666;font-size:12px">订单ID：{{ row.id }}</div>
            </div>
          </div>
        </template>
      </el-table-column>

      <el-table-column prop="mode" label="模式" width="110">
        <template #default="{row}">
          <el-tag :type="row.mode==='CIRCULATE'?'success':'warning'">{{ modeText(row.mode) }}</el-tag>
        </template>
      </el-table-column>

      <el-table-column prop="status" label="状态" width="140">
        <template #default="{row}">
          <el-tag :type="statusType(row.status)">{{ orderStatusText(row.status) }}</el-tag>
        </template>
      </el-table-column>

      <el-table-column label="双方" min-width="160">
        <template #default="{row}">
          <div style="color:#666;font-size:12px">持书人：{{ row.fromNickname }}</div>
          <div style="color:#666;font-size:12px">申请人：{{ row.toNickname }}</div>
        </template>
      </el-table-column>

      <el-table-column label="期限" min-width="180">
        <template #default="{row}">
          <div v-if="row.dueTime">
            <div style="color:#666;font-size:12px">到期：{{ row.dueTime }}</div>
            <div :style="{color: dueColor(row)}" style="font-size:12px">
              {{ dueText(row) }}
            </div>
          </div>
          <span v-else style="color:#999">未开始计时</span>
        </template>
      </el-table-column>

      <el-table-column label="操作" min-width="320">
        <template #default="{row}">
          <el-button size="small" @click="$router.push('/book/'+row.bookId)">图书详情</el-button>

          <!-- 申请中：持书人可审批 -->
          <template v-if="row.status==='APPLYING' && isMe(row.fromUserId)">
            <el-button size="small" type="success" @click="approve(row)">通过</el-button>
            <el-button size="small" type="danger" @click="reject(row)">拒绝</el-button>
          </template>

          <!-- 等待取书：持书人核销取书码 -->
          <template v-if="row.status==='WAIT_PICKUP' && isMe(row.fromUserId)">
            <el-button size="small" type="primary" @click="openPickup(row)">核销取书码</el-button>
          </template>

          <!-- 借阅中：借阅者发起归还 -->
          <template v-if="row.status==='IN_PROGRESS' && row.mode==='CIRCULATE' && isMe(row.toUserId)">
            <el-button size="small" type="primary" @click="applyReturn(row)">发起归还</el-button>
          </template>

          <!-- 等待归还：借阅者核销归还码 -->
          <template v-if="row.status==='WAIT_RETURN' && isMe(row.toUserId)">
            <el-button size="small" type="primary" @click="openReturn(row)">核销归还码</el-button>
          </template>


          <!-- 漂流：持书人点击传递结束 -->
          <template v-if="row.status==='IN_PROGRESS' && row.mode==='DRIFT' && isMe(row.toUserId)">
            <el-button size="small" type="primary" @click="finishDrift(row)">传递结束</el-button>
          </template>

          <!-- 取消：申请人可取消（申请中/待取书） -->
          <template v-if="['APPLYING','WAIT_PICKUP'].includes(row.status) && isMe(row.toUserId)">
            <el-button size="small" type="warning" @click="cancel(row)">取消</el-button>
          </template>

          <el-tag v-if="row.pickupCode && isMe(row.toUserId)" size="small" style="margin-left:6px">取书码：{{ row.pickupCode }}</el-tag>
          <el-tag v-if="row.returnCode && isMe(row.fromUserId)" size="small" style="margin-left:6px">归还码：{{ row.returnCode }}</el-tag>
        </template>
      </el-table-column>
    </el-table>

    <el-empty v-if="orders.length===0" description="暂无订单" style="margin-top:16px" />
  </el-card>

  <!-- 取书码核销弹窗 -->
  <el-dialog v-model="pickupDlg" title="核销取书码（线下交接）" width="420px">
    <el-input v-model="pickupCode" placeholder="请输入对方出示的6位取书码" />
    <template #footer>
      <el-button @click="pickupDlg=false">取消</el-button>
      <el-button type="primary" @click="doVerifyPickup">确认核销</el-button>
    </template>
  </el-dialog>

  <!-- 归还码核销弹窗 -->
  <el-dialog v-model="returnDlg" title="核销归还码（线下归还）" width="420px">
    <el-input v-model="returnCode" placeholder="请输入借阅者出示的6位归还码" />
    <template #footer>
      <el-button @click="returnDlg=false">取消</el-button>
      <el-button type="primary" @click="doVerifyReturn">确认核销</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import request from '../utils/request'
import { modeText, orderStatusText } from '../utils/labels'
import { useAuthStore } from '../store/auth'

const auth = useAuthStore()
const orders = ref([])

const pickupDlg = ref(false)
const pickupOrderId = ref(null)
const pickupCode = ref('')

const returnDlg = ref(false)
const returnOrderId = ref(null)
const returnCode = ref('')

function isMe(uid) {
  return auth.user && auth.user.id === uid
}

function statusType(s) {
  if (s === 'APPLYING') return 'info'
  if (s === 'WAIT_PICKUP' || s === 'WAIT_RETURN') return 'warning'
  if (s === 'IN_PROGRESS') return 'success'
  if (s === 'FINISHED') return 'success'
  if (s === 'REJECTED' || s === 'CANCELED') return 'danger'
  return ''
}

function dueText(row) {
  const due = new Date(row.dueTime)
  const now = new Date()
  const diff = Math.floor((due - now) / (24*3600*1000))
  if (diff >= 0) return `剩余 ${diff} 天`
  return `已超期 ${-diff} 天`
}
function dueColor(row) {
  const due = new Date(row.dueTime)
  const now = new Date()
  const diff = Math.floor((due - now) / (24*3600*1000))
  if (diff >= 2) return '#67c23a'
  if (diff >= 0) return '#e6a23c'
  return '#f56c6c'
}

async function load() {
  orders.value = await request.get('/orders/my')
}

async function approve(row) {
  await request.post(`/orders/${row.id}/approve`)
  ElMessage.success('已通过，取书码已生成并通知对方')
  await load()
}
async function reject(row) {
  await ElMessageBox.prompt('请输入拒绝原因（可选）', '拒绝申请', { confirmButtonText: '确定', cancelButtonText: '取消' })
    .then(async ({ value }) => {
      await request.post(`/orders/${row.id}/reject`, { remark: value || '拒绝' })
      ElMessage.success('已拒绝')
      await load()
    })
    .catch(() => {})
}

function openPickup(row) {
  pickupOrderId.value = row.id
  pickupCode.value = ''
  pickupDlg.value = true
}
async function doVerifyPickup() {
  await request.post(`/orders/${pickupOrderId.value}/pickup/verify`, { code: pickupCode.value })
  ElMessage.success('核销成功，交接完成')
  pickupDlg.value = false
  await load()
}

async function applyReturn(row) {
  await request.post(`/orders/${row.id}/return/apply`)
  ElMessage.success('已发起归还，归还码已发送给原主，请线下归还后等待原主核销')
  await load()
}

function openReturn(row) {
  returnOrderId.value = row.id
  returnCode.value = ''
  returnDlg.value = true
}
async function doVerifyReturn() {
  await request.post(`/orders/${returnOrderId.value}/return/verify`, { code: returnCode.value })
  ElMessage.success('核销成功，订单结束')
  returnDlg.value = false
  await load()
}

async function finishDrift(row) {
  await request.post(`/orders/${row.id}/drift/finish`)
  ElMessage.success('已结束本轮漂流')
  await load()
}

async function cancel(row) {
  await ElMessageBox.confirm('确定取消该申请吗？', '提示', { type: 'warning' })
    .then(async () => {
      await request.post(`/orders/${row.id}/cancel`, { remark: '申请人取消' })
      ElMessage.success('已取消')
      await load()
    })
    .catch(() => {})
}

onMounted(load)
</script>
