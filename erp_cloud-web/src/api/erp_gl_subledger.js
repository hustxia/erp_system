import request, { toPageData } from '@/utils/request'

// 明细账接口：erp_gl_subledger（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlSubledgerList(params) {
  return request({
    url: '/api/demo/erp_gl_subledger/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlSubledger(params) {
  return request({
    url: '/api/demo/erp_gl_subledger/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlSubledgerDetail(id) {
  return request({
    url: `/api/demo/erp_gl_subledger/${id}`,
    method: 'get'
  })
}
export function createErpGlSubledger(data) {
  return request({
    url: '/api/demo/erp_gl_subledger',
    method: 'post',
    data
  })
}
export function updateErpGlSubledger(id, data) {
  return request({
    url: '/api/demo/erp_gl_subledger',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlSubledger(id) {
  return request({
    url: `/api/demo/erp_gl_subledger/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
