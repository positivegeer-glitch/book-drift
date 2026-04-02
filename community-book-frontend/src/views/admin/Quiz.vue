<template>
  <el-card>
    <template #header>
      <div style="display:flex;align-items:center;justify-content:space-between">
        <span style="font-weight:700">题库运营</span>
        <el-button type="primary" @click="dlg=true">新增题目</el-button>
      </div>
    </template>

    <el-table :data="list" style="width:100%">
      <el-table-column prop="id" label="编号" width="80" />
      <el-table-column prop="type" label="类型" width="110">
        <template #default="{row}">
          <el-tag type="info">{{ quizTypeText(row.type) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="question" label="题干" />
      <el-table-column prop="answer" label="答案" width="100" />
      <el-table-column label="操作" width="120">
        <template #default="{row}">
          <el-button size="small" type="danger" @click="del(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>

  <el-dialog v-model="dlg" title="新增题目" width="640px">
    <el-form label-width="90px">
      <el-form-item label="题型">
        <el-select v-model="form.type" style="width:200px">
          <el-option label="单选题" value="SINGLE" />
          <el-option label="判断题" value="TRUEFALSE" />
        </el-select>
      </el-form-item>

      <el-form-item label="题干">
        <el-input v-model="form.question" type="textarea" :rows="2" maxlength="300" show-word-limit />
      </el-form-item>

      <el-form-item label="选项A">
        <el-input v-model="form.optionA" maxlength="200" />
      </el-form-item>
      <el-form-item label="选项B">
        <el-input v-model="form.optionB" maxlength="200" />
      </el-form-item>
      <el-form-item label="选项C" v-if="form.type==='SINGLE'">
        <el-input v-model="form.optionC" maxlength="200" />
      </el-form-item>
      <el-form-item label="选项D" v-if="form.type==='SINGLE'">
        <el-input v-model="form.optionD" maxlength="200" />
      </el-form-item>

      <el-form-item label="答案">
        <el-select v-model="form.answer" style="width:200px">
          <template v-if="form.type==='SINGLE'">
            <el-option label="A" value="A" />
            <el-option label="B" value="B" />
            <el-option label="C" value="C" />
            <el-option label="D" value="D" />
          </template>
          <template v-else>
            <el-option label="对" value="T" />
            <el-option label="错" value="F" />
          </template>
        </el-select>
      </el-form-item>
    </el-form>

    <template #footer>
      <el-button @click="dlg=false">取消</el-button>
      <el-button type="primary" @click="add">保存</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { onMounted, reactive, ref, watch } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import request from '../../utils/request'
import { quizTypeText } from '../../utils/labels'

const list = ref([])
const dlg = ref(false)

const form = reactive({
  type: 'SINGLE',
  question: '',
  optionA: '',
  optionB: '',
  optionC: '',
  optionD: '',
  answer: 'A'
})

watch(() => form.type, (t) => {
  if (t === 'TRUEFALSE') {
    form.optionA = '对'
    form.optionB = '错'
    form.optionC = ''
    form.optionD = ''
    form.answer = 'T'
  } else {
    form.answer = 'A'
  }
})

async function load() {
  list.value = await request.get('/admin/quiz/questions')
}

async function add() {
  if (!form.question.trim()) { ElMessage.warning('请填写题干'); return }
  if (!form.optionA.trim() || !form.optionB.trim()) { ElMessage.warning('至少填写A/B'); return }
  await request.post('/admin/quiz/questions', form)
  ElMessage.success('新增成功')
  dlg.value = false
  form.type = 'SINGLE'
  form.question = ''
  form.optionA = ''
  form.optionB = ''
  form.optionC = ''
  form.optionD = ''
  form.answer = 'A'
  await load()
}

function del(row) {
  ElMessageBox.confirm('确定删除该题目吗？', '提示', { type: 'warning' })
    .then(async () => {
      await request.delete('/admin/quiz/questions/' + row.id)
      ElMessage.success('已删除')
      await load()
    })
    .catch(() => {})
}

onMounted(load)
</script>
