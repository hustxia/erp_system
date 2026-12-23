import request, { toPageData } from '@/utils/request'

// 工单条码接口：erp_wo_barcode（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoBarcodeList(params) {
  return request({
    url: '/api/demo/erp_wo_barcode/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoBarcode(params) {
  return request({
    url: '/api/demo/erp_wo_barcode/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoBarcodeDetail(id) {
  return request({
    url: `/api/demo/erp_wo_barcode/${id}`,
    method: 'get'
  })
}
export function createErpWoBarcode(data) {
  return request({
    url: '/api/demo/erp_wo_barcode',
    method: 'post',
    data
  })
}
export function updateErpWoBarcode(id, data) {
  return request({
    url: '/api/demo/erp_wo_barcode',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoBarcode(id) {
  return request({
    url: `/api/demo/erp_wo_barcode/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
