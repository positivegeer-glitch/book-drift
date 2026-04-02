<template>
  <el-card>
    <div style="display:flex;gap:16px">
      <el-image :src="book.coverUrl" fit="cover" style="width:160px;height:220px;border-radius:8px;background:#f2f2f2">
        <template #error>
          <div class="img-err">无封面</div>
        </template>
      </el-image>

      <div style="flex:1;min-width:0">
        <div style="display:flex;align-items:center;justify-content:space-between;gap:10px">
          <h2 style="margin:0">{{ book.title }}</h2>
          <div>
            <el-tag :type="book.mode==='CIRCULATE'?'success':'warning'">
              {{ book.mode==='CIRCULATE'?'循环借阅':'爱心漂流' }}
            </el-tag>
            <el-tag style="margin-left:8px">{{ conditionText(book.conditionLevel) }}</el-tag>
          </div>
        </div>

        <div class="meta">作者：{{ book.author }}</div>
        <div class="meta" v-if="book.isbn">ISBN：{{ book.isbn }}</div>
        <div class="meta">分类：{{ book.categoryName || '未分类' }}</div>
        <div class="meta">发布者：{{ book.ownerNickname }}</div>
        <div class="meta">当前持书人：{{ book.holderNickname }}</div>
        <div class="meta" v-if="book.holderPhone">持书人手机号：{{ book.holderPhone }}</div>
        <div class="meta" v-else style="color:#999">持书人手机号：登录后可见</div>

        <div class="meta" v-if="book.ownerMessage">
          主人寄语：<span style="color:#333">{{ book.ownerMessage }}</span>
        </div>

        <div style="margin-top:10px;color:#666;white-space:pre-wrap">{{ book.description }}</div>

        <div style="margin-top:12px;display:flex;gap:10px;align-items:center;flex-wrap:wrap">
          <template v-if="book.status==='IDLE' && book.onShelf===1">
            <el-input-number
              v-if="book.mode==='CIRCULATE'"
              v-model="borrowDays"
              :min="1"
              :max="60"
              controls-position="right"
            />
            <el-button type="primary" @click="apply">申请{{ book.mode==='CIRCULATE'?'借阅':'漂流' }}</el-button>
          </template>
          <template v-else>
            <el-tag type="info">当前状态：{{ bookStatusText(book.status) }}</el-tag>
            <el-tag v-if="book.onShelf===0" type="danger">已下架</el-tag>
          </template>

          <el-rate v-model="avgRating" disabled show-score score-template="{value} 分" />
          <span style="color:#666">({{ book.commentCount || 0 }}条评论)</span>
        </div>
      </div>
    </div>
  </el-card>

  <el-row :gutter="16" style="margin-top:16px">
    <el-col :span="12">
      <el-card>
        <template #header><span style="font-weight:700">漂流护照（流转记录）</span></template>
        <el-empty v-if="passport.length===0" description="暂无流转记录" />
        <el-timeline v-else>
          <el-timeline-item
            v-for="p in passport"
            :key="p.orderId"
            :timestamp="p.pickupTime"
          >
            <div>
              <b>{{ p.fromNickname }}</b>
              →
              <b>{{ p.toNickname }}</b>
              <el-tag size="small" style="margin-left:6px">{{ modeText(p.mode) }}</el-tag>
              <el-tag size="small" style="margin-left:6px" type="info">{{ orderStatusText(p.status) }}</el-tag>
            </div>
            <div style="color:#666;margin-top:4px">结束时间：{{ p.finishTime || '进行中/未结束' }}</div>
          </el-timeline-item>
        </el-timeline>
      </el-card>
    </el-col>

    <el-col :span="12">
      <el-card>
        <template #header><span style="font-weight:700">评论与评分</span></template>

        <div v-if="auth.token" style="margin-bottom:12px">
          <el-form label-width="70px">
            <el-form-item label="评分">
              <el-rate v-model="newComment.rating" />
            </el-form-item>
            <el-form-item label="评论">
              <el-input v-model="newComment.content" type="textarea" :rows="3" maxlength="500" show-word-limit />
            </el-form-item>
            <el-form-item>
              <el-button type="primary" @click="submitComment">提交评论</el-button>
            </el-form-item>
          </el-form>
        </div>
        <el-alert v-else title="登录后可评论" type="info" show-icon :closable="false" style="margin-bottom:12px"/>

        <el-empty v-if="comments.length===0" description="暂无评论" />
        <div v-else style="display:flex;flex-direction:column;gap:10px">
          <el-card v-for="c in comments" :key="c.id" shadow="never">
            <div style="display:flex;gap:10px">
              <el-avatar :src="c.avatarUrl || undefined">{{ c.nickname?.slice(0,1) }}</el-avatar>
              <div style="flex:1">
                <div style="display:flex;align-items:center;justify-content:space-between">
                  <div><b>{{ c.nickname }}</b></div>
                  <div style="color:#999">{{ c.createTime }}</div>
                </div>
                <el-rate :model-value="c.rating" disabled style="margin:4px 0" />
                <div style="color:#333;white-space:pre-wrap">{{ c.content }}</div>
              </div>
            </div>
          </el-card>
        </div>
      </el-card>
    </el-col>
  </el-row>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage } from 'element-plus'
import { useRoute } from 'vue-router'
import request from '../utils/request'
import { conditionText, modeText, bookStatusText, orderStatusText } from '../utils/labels'
import { useAuthStore } from '../store/auth'

const auth = useAuthStore()
const route = useRoute()
const id = route.params.id

const book = reactive({
  id: null, title: '', author: '',isbn: '', mode: '', conditionLevel: '',
  coverUrl: '', categoryName: '', ownerNickname: '', holderNickname: '',
  holderPhone: null, ownerMessage: '', description: '', status: '', onShelf: 1,
  commentCount: 0
})

const passport = ref([])
const comments = ref([])

const borrowDays = ref(14)
const avgRating = ref(0)

const newComment = reactive({ rating: 5, content: '' })

async function load() {
  const d = await request.get('/books/' + id)
  Object.assign(book, d)
  avgRating.value = d.avgRating || 0
  passport.value = await request.get('/passport/' + id)
  comments.value = await request.get('/comments', { params: { bookId: id } })
}

async function apply() {
  const payload = { bookId: Number(id) }
  if (book.mode === 'CIRCULATE') payload.borrowDays = borrowDays.value
  await request.post('/orders/apply', payload)
  ElMessage.success('申请成功，等待持书人审批')
  await load()
}

async function submitComment() {
  if (!newComment.content.trim()) {
    ElMessage.warning('请输入评论内容')
    return
  }
  await request.post('/comments', { bookId: Number(id), rating: newComment.rating, content: newComment.content })
  ElMessage.success('评论成功')
  newComment.content = ''
  await load()
}

onMounted(load)
</script>

<style scoped>
.meta{margin-top:6px;color:#666}
.img-err{width:160px;height:220px;display:flex;align-items:center;justify-content:center;color:#999;}
</style>
