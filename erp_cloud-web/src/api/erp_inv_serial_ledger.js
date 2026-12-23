import request, { toPageData } from '@/utils/request'

// 序列号台账接口：erp_inv_serial_ledger（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvSerialLedgerList(params) {
  return request({
    url: '/api/demo/erp_inv_serial_ledger/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvSerialLedger(params) {
  return request({
    url: '/api/demo/erp_inv_serial_ledger/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvSerialLedgerDetail(id) {
  return request({
    url: `/api/demo/erp_inv_serial_ledger/${id}`,
    method: 'get'
  })
}
export function createErpInvSerialLedger(data) {
  return request({
    url: '/api/demo/erp_inv_serial_ledger',
    method: 'post',
    data
  })
}
export function updateErpInvSerialLedger(id, data) {
  return request({
    url: '/api/demo/erp_inv_serial_ledger',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvSerialLedger(id) {
  return request({
    url: `/api/demo/erp_inv_serial_ledger/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
