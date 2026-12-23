import request, { toPageData } from '@/utils/request'

// 供应商对账单接口：erp_ap_statement（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApStatementList(params) {
  return request({
    url: '/api/demo/erp_ap_statement/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApStatement(params) {
  return request({
    url: '/api/demo/erp_ap_statement/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApStatementDetail(id) {
  return request({
    url: `/api/demo/erp_ap_statement/${id}`,
    method: 'get'
  })
}
export function createErpApStatement(data) {
  return request({
    url: '/api/demo/erp_ap_statement',
    method: 'post',
    data
  })
}
export function updateErpApStatement(id, data) {
  return request({
    url: '/api/demo/erp_ap_statement',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApStatement(id) {
  return request({
    url: `/api/demo/erp_ap_statement/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
