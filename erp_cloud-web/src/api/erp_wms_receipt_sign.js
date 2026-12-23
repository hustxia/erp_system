import request, { toPageData } from '@/utils/request'

// 签收回单接口：erp_wms_receipt_sign（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsReceiptSignList(params) {
  return request({
    url: '/api/demo/erp_wms_receipt_sign/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsReceiptSign(params) {
  return request({
    url: '/api/demo/erp_wms_receipt_sign/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsReceiptSignDetail(id) {
  return request({
    url: `/api/demo/erp_wms_receipt_sign/${id}`,
    method: 'get'
  })
}
export function createErpWmsReceiptSign(data) {
  return request({
    url: '/api/demo/erp_wms_receipt_sign',
    method: 'post',
    data
  })
}
export function updateErpWmsReceiptSign(id, data) {
  return request({
    url: '/api/demo/erp_wms_receipt_sign',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsReceiptSign(id) {
  return request({
    url: `/api/demo/erp_wms_receipt_sign/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
