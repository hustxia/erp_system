import request, { toPageData } from '@/utils/request'

// 费用明细接口：erp_oa_expense_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaExpenseItemList(params) {
  return request({
    url: '/api/demo/erp_oa_expense_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaExpenseItem(params) {
  return request({
    url: '/api/demo/erp_oa_expense_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaExpenseItemDetail(id) {
  return request({
    url: `/api/demo/erp_oa_expense_item/${id}`,
    method: 'get'
  })
}
export function createErpOaExpenseItem(data) {
  return request({
    url: '/api/demo/erp_oa_expense_item',
    method: 'post',
    data
  })
}
export function updateErpOaExpenseItem(id, data) {
  return request({
    url: '/api/demo/erp_oa_expense_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaExpenseItem(id) {
  return request({
    url: `/api/demo/erp_oa_expense_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
