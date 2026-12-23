import request, { toPageData } from '@/utils/request'

// 日记账接口：erp_gl_journal（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlJournalList(params) {
  return request({
    url: '/api/demo/erp_gl_journal/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlJournal(params) {
  return request({
    url: '/api/demo/erp_gl_journal/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlJournalDetail(id) {
  return request({
    url: `/api/demo/erp_gl_journal/${id}`,
    method: 'get'
  })
}
export function createErpGlJournal(data) {
  return request({
    url: '/api/demo/erp_gl_journal',
    method: 'post',
    data
  })
}
export function updateErpGlJournal(id, data) {
  return request({
    url: '/api/demo/erp_gl_journal',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlJournal(id) {
  return request({
    url: `/api/demo/erp_gl_journal/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
