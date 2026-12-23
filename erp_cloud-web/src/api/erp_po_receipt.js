import request, { toPageData } from '@/utils/request'

// 采购收货接口：erp_po_receipt（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoReceiptList(params) {
  return request({
    url: '/api/demo/erp_po_receipt/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoReceipt(params) {
  return request({
    url: '/api/demo/erp_po_receipt/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoReceiptDetail(id) {
  return request({
    url: `/api/demo/erp_po_receipt/${id}`,
    method: 'get'
  })
}
export function createErpPoReceipt(data) {
  return request({
    url: '/api/demo/erp_po_receipt',
    method: 'post',
    data
  })
}
export function updateErpPoReceipt(id, data) {
  return request({
    url: '/api/demo/erp_po_receipt',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoReceipt(id) {
  return request({
    url: `/api/demo/erp_po_receipt/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
