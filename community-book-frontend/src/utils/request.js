import axios from 'axios'
import { ElMessage } from 'element-plus'

// ✅ 后端真实地址（你的 SpringBoot 8080）
const BACKEND_ORIGIN = "http://localhost:8080";

/**
 * 把后端返回的图片路径统一修正为后端可访问地址
 * 例如：/avatar_1.png  => http://localhost:8080/avatar_1.png
 *      /files/xxx.png  => http://localhost:8080/files/xxx.png
 */
function fixFileUrl(v) {
    if (!v) return v;
    if (typeof v !== "string") return v;
    if (v.startsWith("http://") || v.startsWith("https://")) return v;

    if (v.startsWith("/files/") || v.startsWith("/avatar_") || v.startsWith("/favicon.ico")) {
        return BACKEND_ORIGIN + v;
    }
    return v;
}

// 深度遍历，把对象里所有字符串字段都尝试修正（安全、通用）
function deepFix(obj) {
    if (!obj) return obj;
    if (Array.isArray(obj)) return obj.map(deepFix);
    if (typeof obj === "object") {
        for (const k of Object.keys(obj)) {
            const val = obj[k];
            if (typeof val === "string") obj[k] = fixFileUrl(val);
            else obj[k] = deepFix(val);
        }
    }
    return obj;
}


const request = axios.create({
  baseURL: '/api',
  timeout: 15000
})

request.interceptors.request.use((config) => {
  const token = localStorage.getItem('TOKEN')
  if (token) {
    config.headers.Authorization = 'Bearer ' + token
  }
  return config
})

request.interceptors.response.use(
    (resp) => {
        const data = resp.data

        // ✅ 关键：先把所有返回字段里的 /avatar_xxx /files/xxx 修正成 8080 绝对地址
        deepFix(data)

        // 兼容：有些接口不是 {code, data, msg} 结构，直接原样返回
        if (!data || typeof data.code === 'undefined') return data

        // 正常业务成功：返回 data.data（注意：deepFix 已经把 data.data 里也修过了）
        if (data.code === 0) return data.data

        // 统一错误提示
        ElMessage.error(data.msg || '请求失败')

        // 未登录/过期 -> 跳转登录
        if (data.code === 401) {
            localStorage.removeItem('TOKEN')
            localStorage.removeItem('USER')
            if (location.pathname !== '/login') {
                location.href = '/login'
            }
        }
        return Promise.reject(data)
    },
    (err) => {
        ElMessage.error(err?.message || '网络错误')
        return Promise.reject(err)
    }
)


export default request
