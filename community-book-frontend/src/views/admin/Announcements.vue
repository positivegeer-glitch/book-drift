<template>
  <el-card>
    <template #header>
      <div style="display:flex;align-items:center;justify-content:space-between">
        <span style="font-weight:700">公告运营</span>
        <el-button type="primary" @click="dlg=true">发布公告</el-button>
      </div>
    </template>

    <el-table :data="list" style="width:100%">
      <el-table-column prop="id" label="编号" width="80" />
      <el-table-column prop="title" label="标题" width="200" />
      <el-table-column prop="content" label="内容" />
      <el-table-column prop="isEnabled" label="启用" width="90">
        <template #default="{row}">
          <el-tag :type="row.isEnabled===1?'success':'info'">{{ row.isEnabled===1?'是':'否' }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="createTime" label="时间" width="180" />
      <el-table-column label="操作" width="120">
        <template #default="{row}">
          <el-button size="small" type="danger" @click="del(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>

  <el-dialog v-model="dlg" title="发布公告" width="520px">
    <el-form label-width="70px">
      <el-form-item label="标题">
        <el-input v-model="form.title" maxlength="100" />
      </el-form-item>
      <el-form-item label="内容">
        <el-input v-model="form.content" type="textarea" :rows="4" maxlength="500" show-word-limit />
      </el-form-item>
      <el-form-item label="启用">
        <el-switch v-model="enabled" />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="dlg=false">取消</el-button>
      <el-button type="primary" @click="add">发布</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import request from '../../utils/request'

const list = ref([])
const dlg = ref(false)
const enabled = ref(true)
const form = reactive({ title: '', content: '' })

async function load() {
  list.value = await request.get('/admin/announcements')
}

async function add() {
  await request.post('/admin/announcements', { ...form, isEnabled: enabled.value ? 1 : 0 })
  ElMessage.success('发布成功')
  dlg.value = false
  form.title = ''
  form.content = ''
  enabled.value = true
  await load()
}

function del(row) {
  ElMessageBox.confirm(`确定删除公告【${row.title}】吗？`, '提示', { type: 'warning' })
    .then(async () => {
      await request.delete('/admin/announcements/' + row.id)
      ElMessage.success('已删除')
      await load()
    })
    .catch(() => {})
}

onMounted(load)
</script>
