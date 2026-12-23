import request, { toPageData } from '@/utils/request'

// 运费单接口：erp_wms_freight（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsFreightList(params) {
  return request({
    url: '/api/demo/erp_wms_freight/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsFreight(params) {
  return request({
    url: '/api/demo/erp_wms_freight/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsFreightDetail(id) {
  return request({
    url: `/api/demo/erp_wms_freight/${id}`,
    method: 'get'
  })
}
export function createErpWmsFreight(data) {
  return request({
    url: '/api/demo/erp_wms_freight',
    method: 'post',
    data
  })
}
export function updateErpWmsFreight(id, data) {
  return request({
    url: '/api/demo/erp_wms_freight',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsFreight(id) {
  return request({
    url: `/api/demo/erp_wms_freight/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
