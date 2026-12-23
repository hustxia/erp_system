import request, { toPageData } from '@/utils/request'

// 收款明细接口：erp_ar_receipt_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArReceiptItemList(params) {
  return request({
    url: '/api/demo/erp_ar_receipt_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArReceiptItem(params) {
  return request({
    url: '/api/demo/erp_ar_receipt_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArReceiptItemDetail(id) {
  return request({
    url: `/api/demo/erp_ar_receipt_item/${id}`,
    method: 'get'
  })
}
export function createErpArReceiptItem(data) {
  return request({
    url: '/api/demo/erp_ar_receipt_item',
    method: 'post',
    data
  })
}
export function updateErpArReceiptItem(id, data) {
  return request({
    url: '/api/demo/erp_ar_receipt_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArReceiptItem(id) {
  return request({
    url: `/api/demo/erp_ar_receipt_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
