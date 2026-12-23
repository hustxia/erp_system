import request, { toPageData } from '@/utils/request'

// 设备台账接口：erp_em_ledger（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmLedgerList(params) {
  return request({
    url: '/api/demo/erp_em_ledger/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmLedger(params) {
  return request({
    url: '/api/demo/erp_em_ledger/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmLedgerDetail(id) {
  return request({
    url: `/api/demo/erp_em_ledger/${id}`,
    method: 'get'
  })
}
export function createErpEmLedger(data) {
  return request({
    url: '/api/demo/erp_em_ledger',
    method: 'post',
    data
  })
}
export function updateErpEmLedger(id, data) {
  return request({
    url: '/api/demo/erp_em_ledger',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmLedger(id) {
  return request({
    url: `/api/demo/erp_em_ledger/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
