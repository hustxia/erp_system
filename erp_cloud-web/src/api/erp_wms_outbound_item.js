import request, { toPageData } from '@/utils/request'

// 出库预约明细接口：erp_wms_outbound_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsOutboundItemList(params) {
  return request({
    url: '/api/demo/erp_wms_outbound_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsOutboundItem(params) {
  return request({
    url: '/api/demo/erp_wms_outbound_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsOutboundItemDetail(id) {
  return request({
    url: `/api/demo/erp_wms_outbound_item/${id}`,
    method: 'get'
  })
}
export function createErpWmsOutboundItem(data) {
  return request({
    url: '/api/demo/erp_wms_outbound_item',
    method: 'post',
    data
  })
}
export function updateErpWmsOutboundItem(id, data) {
  return request({
    url: '/api/demo/erp_wms_outbound_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsOutboundItem(id) {
  return request({
    url: `/api/demo/erp_wms_outbound_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
