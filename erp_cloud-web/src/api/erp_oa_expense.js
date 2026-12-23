import request, { toPageData } from '@/utils/request'

// 费用申请接口：erp_oa_expense（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaExpenseList(params) {
  return request({
    url: '/api/demo/erp_oa_expense/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaExpense(params) {
  return request({
    url: '/api/demo/erp_oa_expense/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaExpenseDetail(id) {
  return request({
    url: `/api/demo/erp_oa_expense/${id}`,
    method: 'get'
  })
}
export function createErpOaExpense(data) {
  return request({
    url: '/api/demo/erp_oa_expense',
    method: 'post',
    data
  })
}
export function updateErpOaExpense(id, data) {
  return request({
    url: '/api/demo/erp_oa_expense',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaExpense(id) {
  return request({
    url: `/api/demo/erp_oa_expense/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
