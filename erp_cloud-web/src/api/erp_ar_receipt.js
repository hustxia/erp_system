import request, { toPageData } from '@/utils/request'

// 收款单接口：erp_ar_receipt（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArReceiptList(params) {
  return request({
    url: '/api/demo/erp_ar_receipt/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArReceipt(params) {
  return request({
    url: '/api/demo/erp_ar_receipt/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArReceiptDetail(id) {
  return request({
    url: `/api/demo/erp_ar_receipt/${id}`,
    method: 'get'
  })
}
export function createErpArReceipt(data) {
  return request({
    url: '/api/demo/erp_ar_receipt',
    method: 'post',
    data
  })
}
export function updateErpArReceipt(id, data) {
  return request({
    url: '/api/demo/erp_ar_receipt',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArReceipt(id) {
  return request({
    url: `/api/demo/erp_ar_receipt/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
