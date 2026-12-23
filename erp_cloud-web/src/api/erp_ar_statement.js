import request, { toPageData } from '@/utils/request'

// 对账单接口：erp_ar_statement（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArStatementList(params) {
  return request({
    url: '/api/demo/erp_ar_statement/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArStatement(params) {
  return request({
    url: '/api/demo/erp_ar_statement/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArStatementDetail(id) {
  return request({
    url: `/api/demo/erp_ar_statement/${id}`,
    method: 'get'
  })
}
export function createErpArStatement(data) {
  return request({
    url: '/api/demo/erp_ar_statement',
    method: 'post',
    data
  })
}
export function updateErpArStatement(id, data) {
  return request({
    url: '/api/demo/erp_ar_statement',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArStatement(id) {
  return request({
    url: `/api/demo/erp_ar_statement/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
