# 社区图书漂流与共享管理系统 - 前端（Vue3 + Vite + Element Plus）

## 启动
```bash
npm install
npm run dev
```

浏览器访问：
- http://localhost:5173

## 接口代理
`vite.config.js` 已将：
- `/api` 代理到 `http://localhost:8080`
- `/files` 代理到 `http://localhost:8080`

因此前端不需要手动配置跨域地址。
