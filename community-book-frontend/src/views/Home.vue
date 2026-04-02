<template>
  <div>
    <el-card style="margin-bottom:16px">
      <el-carousel height="180px">
        <el-carousel-item v-for="(it,idx) in banners" :key="idx">
          <div class="banner" :style="{ backgroundImage: `url(${it.img})` }">
            <div class="banner-mask">
              <div class="banner-title">{{ it.title }}</div>
              <div class="banner-sub">{{ it.sub }}</div>
            </div>
          </div>
        </el-carousel-item>
      </el-carousel>
    </el-card>

    <el-row :gutter="16">
      <el-col :span="16">
        <el-card>
          <template #header>
            <div style="display:flex;align-items:center;justify-content:space-between">
              <span style="font-weight:700">公共书库</span>
              <div style="display:flex;gap:8px">
                <el-input v-model="q.keyword" placeholder="书名/作者关键字" style="width:220px" clearable />
                <el-button type="primary" @click="loadBooks">搜索</el-button>
              </div>
            </div>
          </template>

          <div style="display:flex;gap:10px;flex-wrap:wrap;margin-bottom:12px">
            <el-select v-model="q.categoryId" placeholder="分类" clearable style="width:160px" @change="loadBooks">
              <el-option v-for="c in categories" :key="c.id" :label="c.name" :value="c.id" />
            </el-select>

            <el-select v-model="q.mode" placeholder="模式" clearable style="width:160px" @change="loadBooks">
              <el-option label="循环借阅" value="CIRCULATE" />
              <el-option label="爱心漂流" value="DRIFT" />
            </el-select>

            <el-button @click="reset">重置</el-button>
          </div>

          <el-empty v-if="books.length===0" description="暂无图书" />

          <el-row v-else :gutter="12">
            <el-col v-for="b in books" :key="b.id" :span="12">
              <el-card class="book-card" @click="$router.push('/book/'+b.id)">
                <div style="display:flex;gap:12px">
                  <el-image
                    :src="fixCover(b.coverUrl)"
                    fit="cover"
                    style="width:92px;height:122px;border-radius:6px;background:#f2f2f2"
                  >
                    <template #error>
                      <div class="img-err">无封面</div>
                    </template>
                  </el-image>

                  <div style="flex:1;min-width:0">
                    <div class="title">{{ b.title }}</div>
                    <div class="meta">作者：{{ b.author }}</div>
                    <div class="meta">分类：{{ b.categoryName || '未分类' }}</div>
                    <div class="meta">
                      模式：
                      <el-tag size="small" :type="b.mode==='CIRCULATE'?'success':'warning'">
                        {{ b.mode==='CIRCULATE'?'循环借阅':'爱心漂流' }}
                      </el-tag>
                      <el-tag size="small" style="margin-left:6px">{{ conditionText(b.conditionLevel) }}</el-tag>
                    </div>
                    <div class="meta">当前持书人：{{ b.holderNickname }}</div>
                  </div>
                </div>
              </el-card>
            </el-col>
          </el-row>
        </el-card>
      </el-col>

      <el-col :span="8">
        <el-card>
          <template #header><span style="font-weight:700">公告栏</span></template>
          <el-empty v-if="announcements.length===0" description="暂无公告" />
          <el-timeline v-else>
            <el-timeline-item v-for="a in announcements" :key="a.id" :timestamp="a.createTime">
              <div style="font-weight:600">{{ a.title }}</div>
              <div style="color:#666;margin-top:4px;white-space:pre-wrap">{{ a.content }}</div>
            </el-timeline-item>
          </el-timeline>
        </el-card>

        <el-card style="margin-top:16px">
          <template #header><span style="font-weight:700">使用规则提示</span></template>
          <ol style="margin:0;padding-left:18px;color:#666;line-height:1.7">
            <li>循环借阅：到期必须归还原主。</li>
            <li>爱心漂流：30天内点击【传递】结束当前漂流，成为新持书人。</li>
            <li>信用分 &lt; 70 系统会拦截申请，请先去【信用修复】答题。</li>
          </ol>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import request from '../utils/request'
import { conditionText } from '../utils/labels'


// 🔴 修改部分：给每个对象添加 img 属性
const banners = [
  {
    title: '循环借阅',
    sub: 'A发布 → B借阅 → 归还给A（指定天数，到期必须归还）',
    // 图书馆氛围图
    img: 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=1200&q=80'
  },
  {
    title: '爱心漂流',
    sub: 'A发布 → B申请 → B成为新持书人 → C向B申请（固定30天，可继续传递）',
    // 传递/手手相传氛围图
    img: 'https://images.unsplash.com/photo-1582213782179-e0d53f98f2ca?auto=format&fit=crop&w=1200&q=80'
  },
  {
    title: '信用体系',
    sub: '初始90分；发布+5；答题+1；超期每天-3；低于70拦截申请',
    // 成长/植物氛围图
    img: 'https://images.unsplash.com/photo-1554224155-8d04cb21cd6c?auto=format&fit=crop&w=1200&q=80'
  }
]

const categories = ref([])
const announcements = ref([])
const books = ref([])

const q = reactive({ keyword: '', categoryId: null, mode: '' })

function fixCover(url) {
  if (!url) return ''
  // 后端返回 /files/xxx.jpg 或网络链接
  return url
}

async function loadInit() {
  categories.value = await request.get('/public/categories')
  announcements.value = await request.get('/public/announcements')
  await loadBooks()
}

async function loadBooks() {
  books.value = await request.get('/books', { params: q })
}

function reset() {
  q.keyword = ''
  q.categoryId = null
  q.mode = ''
  loadBooks()
}

onMounted(loadInit)
</script>

<style scoped>
/* 🔴 修改部分：更新样式以支持背景图和白色文字 */
.banner {
  height: 180px;
  /* 让图片铺满并居中 */
  background-size: cover;
  background-position: center;
  position: relative;
}

/* 新增：遮罩层，让文字更清晰 */
.banner-mask {
  width: 100%;
  height: 100%;
  /* 黑色半透明遮罩，0.4 可以根据图片深浅调整 */
  background: rgba(0, 0, 0, 0.4);
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
}

.banner-title {
  font-size: 26px; /*稍微加大一点*/
  font-weight: 800;
  margin-bottom: 8px;
  color: #fff; /* 文字改白色 */
  text-shadow: 0 2px 4px rgba(0,0,0,0.5); /* 增加文字阴影，更有质感 */
}

.banner-sub {
  color: #eee; /* 副标题改浅灰白色 */
  font-size: 14px;
  text-shadow: 0 1px 2px rgba(0,0,0,0.5);
}
.book-card{cursor:pointer;margin-bottom:12px;}
.title{font-weight:700;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}
.meta{color:#666;font-size:13px;margin-top:4px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}
.img-err{width:92px;height:122px;display:flex;align-items:center;justify-content:center;color:#999;}
</style>
