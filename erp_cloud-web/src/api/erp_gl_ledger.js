import request, { toPageData } from '@/utils/request'

// 总账接口：erp_gl_ledger（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlLedgerList(params) {
  return request({
    url: '/api/demo/erp_gl_ledger/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlLedger(params) {
  return request({
    url: '/api/demo/erp_gl_ledger/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlLedgerDetail(id) {
  return request({
    url: `/api/demo/erp_gl_ledger/${id}`,
    method: 'get'
  })
}
export function createErpGlLedger(data) {
  return request({
    url: '/api/demo/erp_gl_ledger',
    method: 'post',
    data
  })
}
export function updateErpGlLedger(id, data) {
  return request({
    url: '/api/demo/erp_gl_ledger',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlLedger(id) {
  return request({
    url: `/api/demo/erp_gl_ledger/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
