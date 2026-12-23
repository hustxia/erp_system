import request, { toPageData } from '@/utils/request'

// 资产台账接口：erp_fa_ledger（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaLedgerList(params) {
  return request({
    url: '/api/demo/erp_fa_ledger/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaLedger(params) {
  return request({
    url: '/api/demo/erp_fa_ledger/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaLedgerDetail(id) {
  return request({
    url: `/api/demo/erp_fa_ledger/${id}`,
    method: 'get'
  })
}
export function createErpFaLedger(data) {
  return request({
    url: '/api/demo/erp_fa_ledger',
    method: 'post',
    data
  })
}
export function updateErpFaLedger(id, data) {
  return request({
    url: '/api/demo/erp_fa_ledger',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaLedger(id) {
  return request({
    url: `/api/demo/erp_fa_ledger/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
