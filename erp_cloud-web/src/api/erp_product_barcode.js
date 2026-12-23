import request, { toPageData } from '@/utils/request'

// 产品条码接口：erp_product_barcode（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductBarcodeList(params) {
  return request({
    url: '/api/demo/erp_product_barcode/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductBarcode(params) {
  return request({
    url: '/api/demo/erp_product_barcode/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductBarcodeDetail(id) {
  return request({
    url: `/api/demo/erp_product_barcode/${id}`,
    method: 'get'
  })
}
export function createErpProductBarcode(data) {
  return request({
    url: '/api/demo/erp_product_barcode',
    method: 'post',
    data
  })
}
export function updateErpProductBarcode(id, data) {
  return request({
    url: '/api/demo/erp_product_barcode',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductBarcode(id) {
  return request({
    url: `/api/demo/erp_product_barcode/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
