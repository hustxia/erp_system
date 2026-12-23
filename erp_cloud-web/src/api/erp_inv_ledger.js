import request, { toPageData } from '@/utils/request'

// 库存台账接口：erp_inv_ledger（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvLedgerList(params) {
  return request({
    url: '/api/demo/erp_inv_ledger/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvLedger(params) {
  return request({
    url: '/api/demo/erp_inv_ledger/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvLedgerDetail(id) {
  return request({
    url: `/api/demo/erp_inv_ledger/${id}`,
    method: 'get'
  })
}
export function createErpInvLedger(data) {
  return request({
    url: '/api/demo/erp_inv_ledger',
    method: 'post',
    data
  })
}
export function updateErpInvLedger(id, data) {
  return request({
    url: '/api/demo/erp_inv_ledger',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvLedger(id) {
  return request({
    url: `/api/demo/erp_inv_ledger/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
