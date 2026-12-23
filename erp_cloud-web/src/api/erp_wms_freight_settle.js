import request, { toPageData } from '@/utils/request'

// 运费结算接口：erp_wms_freight_settle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsFreightSettleList(params) {
  return request({
    url: '/api/demo/erp_wms_freight_settle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsFreightSettle(params) {
  return request({
    url: '/api/demo/erp_wms_freight_settle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsFreightSettleDetail(id) {
  return request({
    url: `/api/demo/erp_wms_freight_settle/${id}`,
    method: 'get'
  })
}
export function createErpWmsFreightSettle(data) {
  return request({
    url: '/api/demo/erp_wms_freight_settle',
    method: 'post',
    data
  })
}
export function updateErpWmsFreightSettle(id, data) {
  return request({
    url: '/api/demo/erp_wms_freight_settle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsFreightSettle(id) {
  return request({
    url: `/api/demo/erp_wms_freight_settle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
