<template>
  <el-card>
    <template #header><span style="font-weight:700">发布图书</span></template>

    <el-form label-width="90px" style="max-width:720px">
      <el-form-item label="书名">
        <el-input v-model="form.title" maxlength="100" />
      </el-form-item>
      <el-form-item label="作者">
        <el-input v-model="form.author" maxlength="100" />
      </el-form-item>
      <el-form-item label="ISBN">
        <el-input v-model="form.isbn" />
      </el-form-item>
      <el-form-item label="分类">
        <el-select v-model="form.categoryId" clearable placeholder="选择分类" style="width:260px">
          <el-option v-for="c in categories" :key="c.id" :label="c.name" :value="c.id" />
        </el-select>
      </el-form-item>

      <el-form-item label="成色">
        <el-radio-group v-model="form.conditionLevel">
          <el-radio-button label="NEW">全新</el-radio-button>
          <el-radio-button label="GOOD">良好</el-radio-button>
          <el-radio-button label="FAIR">一般</el-radio-button>
          <el-radio-button label="POOR">较差</el-radio-button>
        </el-radio-group>
      </el-form-item>

      <el-form-item label="流转模式">
        <el-radio-group v-model="form.mode">
          <el-radio-button label="CIRCULATE">循环借阅</el-radio-button>
          <el-radio-button label="DRIFT">爱心漂流</el-radio-button>
        </el-radio-group>
      </el-form-item>

      <el-form-item label="封面">
        <div style="display:flex;flex-direction:column;gap:8px;width:100%">
          <el-input v-model="form.coverUrl" placeholder="可粘贴网络图片链接，或上传后自动填入" />
          <div style="display:flex;gap:8px;align-items:center">
            <el-upload :show-file-list="false" :http-request="uploadCover">
              <el-button>上传封面图片</el-button>
            </el-upload>
            <el-image v-if="form.coverUrl" :src="form.coverUrl" style="width:60px;height:80px;border-radius:6px" fit="cover" />
          </div>
        </div>
      </el-form-item>

      <el-form-item label="主人寄语">
        <el-input v-model="form.ownerMessage" maxlength="255" show-word-limit />
      </el-form-item>

      <el-form-item label="简介">
        <el-input v-model="form.description" type="textarea" :rows="4" />
      </el-form-item>

      <el-form-item>
        <el-button type="primary" @click="submit">提交发布</el-button>
      </el-form-item>
    </el-form>

    <el-alert
      title="发布成功会增加信用分 +5（封顶100）"
      type="success"
      show-icon
      :closable="false"
    />
  </el-card>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage } from 'element-plus'
import request from '../utils/request'
import { useAuthStore } from '../store/auth'

const auth = useAuthStore()

const categories = ref([])
const form = reactive({
  title: '',
  author: '',
  isbn: '',
  categoryId: null,
  conditionLevel: 'GOOD',
  mode: 'CIRCULATE',
  coverUrl: '',
  ownerMessage: '',
  description: ''
})

async function loadCategories() {
  categories.value = await request.get('/public/categories')
}

async function uploadCover({ file }) {
  const fd = new FormData()
  fd.append('file', file)
  const res = await request.post('/files/upload', fd, { headers: { 'Content-Type': 'multipart/form-data' } })
  form.coverUrl = res.url
  ElMessage.success('上传成功')
}

async function submit() {
  if (!form.title.trim() || !form.author.trim()) {
    ElMessage.warning('请填写书名和作者')
    return
  }
  const res = await request.post('/books', form)
  ElMessage.success('发布成功，图书ID：' + res.id)

  // 更新本地信用分（后端会发通知，这里简单 +5 显示）
  if (auth.user) {
    auth.updateUser({ ...auth.user, creditScore: Math.min(100, (auth.user.creditScore || 0) + 5) })
  }

  // 清空
  form.title = ''
  form.author = ''
  form.isbn = ''
  form.categoryId = null
  form.coverUrl = ''
  form.ownerMessage = ''
  form.description = ''
}

onMounted(loadCategories)
</script>
