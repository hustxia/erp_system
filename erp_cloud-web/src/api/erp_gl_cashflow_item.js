import request, { toPageData } from '@/utils/request'

// 现金流量明细接口：erp_gl_cashflow_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlCashflowItemList(params) {
  return request({
    url: '/api/demo/erp_gl_cashflow_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlCashflowItem(params) {
  return request({
    url: '/api/demo/erp_gl_cashflow_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlCashflowItemDetail(id) {
  return request({
    url: `/api/demo/erp_gl_cashflow_item/${id}`,
    method: 'get'
  })
}
export function createErpGlCashflowItem(data) {
  return request({
    url: '/api/demo/erp_gl_cashflow_item',
    method: 'post',
    data
  })
}
export function updateErpGlCashflowItem(id, data) {
  return request({
    url: '/api/demo/erp_gl_cashflow_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlCashflowItem(id) {
  return request({
    url: `/api/demo/erp_gl_cashflow_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
