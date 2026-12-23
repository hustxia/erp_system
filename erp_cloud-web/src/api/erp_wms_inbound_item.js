import request, { toPageData } from '@/utils/request'

// 入库预约明细接口：erp_wms_inbound_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsInboundItemList(params) {
  return request({
    url: '/api/demo/erp_wms_inbound_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsInboundItem(params) {
  return request({
    url: '/api/demo/erp_wms_inbound_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsInboundItemDetail(id) {
  return request({
    url: `/api/demo/erp_wms_inbound_item/${id}`,
    method: 'get'
  })
}
export function createErpWmsInboundItem(data) {
  return request({
    url: '/api/demo/erp_wms_inbound_item',
    method: 'post',
    data
  })
}
export function updateErpWmsInboundItem(id, data) {
  return request({
    url: '/api/demo/erp_wms_inbound_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsInboundItem(id) {
  return request({
    url: `/api/demo/erp_wms_inbound_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
