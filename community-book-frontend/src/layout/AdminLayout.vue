<template>
  <div class="admin-wrap">
    <div class="side">
      <div class="side-title">🛠️ 管理后台</div>
      <el-menu router default-active="/admin/dashboard">
        <el-menu-item index="/admin/dashboard">数据驾驶舱</el-menu-item>
        <el-menu-item index="/admin/users">用户管理</el-menu-item>
        <el-menu-item index="/admin/books">图书管理</el-menu-item>
        <el-menu-item index="/admin/orders">订单管理</el-menu-item>
        <el-menu-item index="/admin/announcements">公告运营</el-menu-item>
        <el-menu-item index="/admin/quiz">题库运营</el-menu-item>
      </el-menu>
      <div style="padding:12px">
        <el-button @click="$router.push('/')" style="width:100%">返回前台</el-button>
      </div>
    </div>

    <div class="main">
      <div class="main-inner">
        <router-view />
      </div>
    </div>
  </div>
</template>

<style scoped>
.admin-wrap{
  display:flex;
  min-height:100vh;
}
.side{
  width:220px;
  background:#fff;
  border-right:1px solid #eee;
}
.side-title{
  padding:16px;
  font-weight:700;
}
.main{
  flex:1;
}
.main-inner{
  padding:16px;
}
</style>
