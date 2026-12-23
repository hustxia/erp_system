import request, { toPageData } from '@/utils/request'

// 预算检查接口：erp_po_budget_check（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoBudgetCheckList(params) {
  return request({
    url: '/api/demo/erp_po_budget_check/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoBudgetCheck(params) {
  return request({
    url: '/api/demo/erp_po_budget_check/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoBudgetCheckDetail(id) {
  return request({
    url: `/api/demo/erp_po_budget_check/${id}`,
    method: 'get'
  })
}
export function createErpPoBudgetCheck(data) {
  return request({
    url: '/api/demo/erp_po_budget_check',
    method: 'post',
    data
  })
}
export function updateErpPoBudgetCheck(id, data) {
  return request({
    url: '/api/demo/erp_po_budget_check',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoBudgetCheck(id) {
  return request({
    url: `/api/demo/erp_po_budget_check/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
