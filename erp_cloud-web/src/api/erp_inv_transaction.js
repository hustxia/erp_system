import request, { toPageData } from '@/utils/request'

// 库存流水接口：erp_inv_transaction（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvTransactionList(params) {
  return request({
    url: '/api/demo/erp_inv_transaction/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvTransaction(params) {
  return request({
    url: '/api/demo/erp_inv_transaction/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvTransactionDetail(id) {
  return request({
    url: `/api/demo/erp_inv_transaction/${id}`,
    method: 'get'
  })
}
export function createErpInvTransaction(data) {
  return request({
    url: '/api/demo/erp_inv_transaction',
    method: 'post',
    data
  })
}
export function updateErpInvTransaction(id, data) {
  return request({
    url: '/api/demo/erp_inv_transaction',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvTransaction(id) {
  return request({
    url: `/api/demo/erp_inv_transaction/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
