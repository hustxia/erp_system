import request, { toPageData } from '@/utils/request'

// 承运商接口：erp_wms_carrier（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsCarrierList(params) {
  return request({
    url: '/api/demo/erp_wms_carrier/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsCarrier(params) {
  return request({
    url: '/api/demo/erp_wms_carrier/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsCarrierDetail(id) {
  return request({
    url: `/api/demo/erp_wms_carrier/${id}`,
    method: 'get'
  })
}
export function createErpWmsCarrier(data) {
  return request({
    url: '/api/demo/erp_wms_carrier',
    method: 'post',
    data
  })
}
export function updateErpWmsCarrier(id, data) {
  return request({
    url: '/api/demo/erp_wms_carrier',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsCarrier(id) {
  return request({
    url: `/api/demo/erp_wms_carrier/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
