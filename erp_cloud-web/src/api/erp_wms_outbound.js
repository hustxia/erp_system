import request, { toPageData } from '@/utils/request'

// 出库预约接口：erp_wms_outbound（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsOutboundList(params) {
  return request({
    url: '/api/demo/erp_wms_outbound/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsOutbound(params) {
  return request({
    url: '/api/demo/erp_wms_outbound/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsOutboundDetail(id) {
  return request({
    url: `/api/demo/erp_wms_outbound/${id}`,
    method: 'get'
  })
}
export function createErpWmsOutbound(data) {
  return request({
    url: '/api/demo/erp_wms_outbound',
    method: 'post',
    data
  })
}
export function updateErpWmsOutbound(id, data) {
  return request({
    url: '/api/demo/erp_wms_outbound',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsOutbound(id) {
  return request({
    url: `/api/demo/erp_wms_outbound/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
