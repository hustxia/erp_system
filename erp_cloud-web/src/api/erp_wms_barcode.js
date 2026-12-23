import request, { toPageData } from '@/utils/request'

// 条码规则接口：erp_wms_barcode（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsBarcodeList(params) {
  return request({
    url: '/api/demo/erp_wms_barcode/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsBarcode(params) {
  return request({
    url: '/api/demo/erp_wms_barcode/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsBarcodeDetail(id) {
  return request({
    url: `/api/demo/erp_wms_barcode/${id}`,
    method: 'get'
  })
}
export function createErpWmsBarcode(data) {
  return request({
    url: '/api/demo/erp_wms_barcode',
    method: 'post',
    data
  })
}
export function updateErpWmsBarcode(id, data) {
  return request({
    url: '/api/demo/erp_wms_barcode',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsBarcode(id) {
  return request({
    url: `/api/demo/erp_wms_barcode/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
