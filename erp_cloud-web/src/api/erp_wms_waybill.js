import request, { toPageData } from '@/utils/request'

// 运单接口：erp_wms_waybill（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsWaybillList(params) {
  return request({
    url: '/api/demo/erp_wms_waybill/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsWaybill(params) {
  return request({
    url: '/api/demo/erp_wms_waybill/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsWaybillDetail(id) {
  return request({
    url: `/api/demo/erp_wms_waybill/${id}`,
    method: 'get'
  })
}
export function createErpWmsWaybill(data) {
  return request({
    url: '/api/demo/erp_wms_waybill',
    method: 'post',
    data
  })
}
export function updateErpWmsWaybill(id, data) {
  return request({
    url: '/api/demo/erp_wms_waybill',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsWaybill(id) {
  return request({
    url: `/api/demo/erp_wms_waybill/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
