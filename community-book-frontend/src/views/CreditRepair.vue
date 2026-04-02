<template>
  <el-card>
    <template #header><span style="font-weight:700">信用修复答题（10题）</span></template>

    <el-alert
      title="当信用分低于70时，系统会拦截借阅/漂流申请。答对题目可恢复信用分（每题+1）。"
      type="info"
      show-icon
      :closable="false"
      style="margin-bottom:12px"
    />

    <div v-if="!session.sessionId">
      <el-button type="primary" @click="start">开始答题</el-button>
    </div>

    <div v-else>
      <el-form>
        <el-card v-for="(q,idx) in session.questions" :key="q.id" style="margin-bottom:12px" shadow="never">
          <div style="font-weight:700;margin-bottom:10px">{{ idx+1 }}. {{ q.question }}</div>

          <el-radio-group v-model="answers[q.id]">
            <el-radio
              v-if="q.optionA"
              :label="q.type==='TRUEFALSE' ? 'T' : 'A'"
            >{{ labelText(q, 'A') }}</el-radio>

            <el-radio
              v-if="q.optionB"
              :label="q.type==='TRUEFALSE' ? 'F' : 'B'"
            >{{ labelText(q, 'B') }}</el-radio>

            <el-radio v-if="q.optionC" label="C">{{ labelText(q, 'C') }}</el-radio>
            <el-radio v-if="q.optionD" label="D">{{ labelText(q, 'D') }}</el-radio>
          </el-radio-group>
        </el-card>

        <el-button type="primary" @click="submit">提交</el-button>
        <el-button @click="reset">重新开始</el-button>
      </el-form>
    </div>
  </el-card>
</template>

<script setup>
import { reactive } from 'vue'
import { ElMessage } from 'element-plus'
import request from '../utils/request'
import { useAuthStore } from '../store/auth'

const auth = useAuthStore()

const session = reactive({ sessionId: '', questions: [] })
const answers = reactive({})

function labelText(q, opt) {
  if (opt === 'A') return `A. ${q.optionA}`
  if (opt === 'B') return `B. ${q.optionB}`
  if (opt === 'C') return `C. ${q.optionC}`
  if (opt === 'D') return `D. ${q.optionD}`
  return ''
}

async function start() {
  const res = await request.get('/quiz/start')
  session.sessionId = res.sessionId
  session.questions = res.questions

  // 初始化答案
  for (const q of res.questions) {
    answers[q.id] = ''
  }
}

async function submit() {
  const payload = {
    sessionId: session.sessionId,
    answers: session.questions.map(q => ({
      questionId: q.id,
      answer: answers[q.id]
    }))
  }
  if (payload.answers.some(a => !a.answer)) {
    ElMessage.warning('请先完成全部题目再提交')
    return
  }

  // 发送请求
  const res = await request.post('/quiz/submit', payload)

  // 提示成功
  ElMessage.success(`答对 ${res.correct}/${res.total}，本次 +${res.addedScore} 分，当前信用分：${res.newCreditScore}`)

  // 更新本地用户信息
  if (auth.user) {
    auth.updateUser({ ...auth.user, creditScore: res.newCreditScore })
  }

  // 🔴 新增这一行：重置状态，让页面回到初始样子
  reset()
}

function reset() {
  session.sessionId = ''
  session.questions = []
  for (const k in answers) delete answers[k]
}
</script>
