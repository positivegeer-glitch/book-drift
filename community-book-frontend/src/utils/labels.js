// 统一的“码值 → 中文显示”映射（只改显示，不改数据库/接口返回的 code）
// 你在页面上看到的 CIRCULATE / DRIFT / NEW / APPLYING 等英文，就是这些 code。

export const MODE_LABEL = {
  CIRCULATE: '循环借阅',
  DRIFT: '爱心漂流'
}

export const CONDITION_LABEL = {
  NEW: '全新',
  GOOD: '良好',
  FAIR: '一般',
  POOR: '较差'
}

// 图书状态（Book.status）
export const BOOK_STATUS_LABEL = {
  IDLE: '闲置',
  APPLYING: '申请中',
  IN_PROGRESS: '流转中',
  OFF_SHELF: '已下架'
}

// 订单状态（Order.status）
export const ORDER_STATUS_LABEL = {
  APPLYING: '申请中',
  REJECTED: '已拒绝',
  WAIT_PICKUP: '待取书',
  IN_PROGRESS: '进行中',
  WAIT_RETURN: '待归还',
  FINISHED: '已完成',
  CANCELED: '已取消'
}

export const USER_STATUS_LABEL = {
  NORMAL: '正常',
  BANNED: '已封禁'
}

export const ROLE_LABEL = {
  USER: '普通用户',
  ADMIN: '管理员'
}

export const QUIZ_TYPE_LABEL = {
  SINGLE: '单选题',
  TRUEFALSE: '判断题'
}

export function labelOf(map, key) {
  if (key === null || key === undefined) return ''
  return map[key] || key
}

export const modeText = (v) => labelOf(MODE_LABEL, v)
export const conditionText = (v) => labelOf(CONDITION_LABEL, v)
export const bookStatusText = (v) => labelOf(BOOK_STATUS_LABEL, v)
export const orderStatusText = (v) => labelOf(ORDER_STATUS_LABEL, v)
export const userStatusText = (v) => labelOf(USER_STATUS_LABEL, v)
export const roleText = (v) => labelOf(ROLE_LABEL, v)
export const quizTypeText = (v) => labelOf(QUIZ_TYPE_LABEL, v)
