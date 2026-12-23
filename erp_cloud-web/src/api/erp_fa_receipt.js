import request, { toPageData } from '@/utils/request'

// 资产验收接口：erp_fa_receipt（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaReceiptList(params) {
  return request({
    url: '/api/demo/erp_fa_receipt/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaReceipt(params) {
  return request({
    url: '/api/demo/erp_fa_receipt/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaReceiptDetail(id) {
  return request({
    url: `/api/demo/erp_fa_receipt/${id}`,
    method: 'get'
  })
}
export function createErpFaReceipt(data) {
  return request({
    url: '/api/demo/erp_fa_receipt',
    method: 'post',
    data
  })
}
export function updateErpFaReceipt(id, data) {
  return request({
    url: '/api/demo/erp_fa_receipt',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaReceipt(id) {
  return request({
    url: `/api/demo/erp_fa_receipt/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
