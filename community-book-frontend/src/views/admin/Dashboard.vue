<template>
  <div>
    <el-row :gutter="16">
      <el-col :span="8">
        <el-card>
          <div class="kpi-title">用户总量</div>
          <div class="kpi-value">{{ data.userTotal }}</div>
        </el-card>
      </el-col>
      <el-col :span="8">
        <el-card>
          <div class="kpi-title">图书总量</div>
          <div class="kpi-value">{{ data.bookTotal }}</div>
        </el-card>
      </el-col>
      <el-col :span="8">
        <el-card>
          <div class="kpi-title">订单总量</div>
          <div class="kpi-value">{{ data.orderTotal }}</div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="16" style="margin-top:16px">
      <el-col :span="12">
        <el-card>
          <template #header><span style="font-weight:700">图书成色分布</span></template>
          <div id="pie" style="height:360px"></div>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card>
          <template #header><span style="font-weight:700">近7日活跃度趋势</span></template>
          <div id="line" style="height:360px"></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { onMounted, reactive } from 'vue'
import * as echarts from 'echarts'
import request from '../../utils/request'

const data = reactive({
  userTotal: 0,
  bookTotal: 0,
  orderTotal: 0,
  conditionPie: [],
  activeDays: [],
  activeCounts: []
})

async function load() {
  const res = await request.get('/admin/dashboard')
  Object.assign(data, res)

  // Pie
  const pie = echarts.init(document.getElementById('pie'))
  pie.setOption({
    tooltip: { trigger: 'item' },
    series: [
      {
        type: 'pie',
        radius: '60%',
        data: data.conditionPie
      }
    ]
  })

  // Line
  const line = echarts.init(document.getElementById('line'))
  line.setOption({
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: data.activeDays },
    yAxis: { type: 'value' },
    series: [{ type: 'line', data: data.activeCounts }]
  })
}

onMounted(load)
</script>

<style scoped>
.kpi-title{color:#666;font-size:13px}
.kpi-value{font-size:30px;font-weight:800;margin-top:6px}
</style>
