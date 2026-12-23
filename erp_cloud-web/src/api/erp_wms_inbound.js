import request, { toPageData } from '@/utils/request'

// 入库预约接口：erp_wms_inbound（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsInboundList(params) {
  return request({
    url: '/api/demo/erp_wms_inbound/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsInbound(params) {
  return request({
    url: '/api/demo/erp_wms_inbound/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsInboundDetail(id) {
  return request({
    url: `/api/demo/erp_wms_inbound/${id}`,
    method: 'get'
  })
}
export function createErpWmsInbound(data) {
  return request({
    url: '/api/demo/erp_wms_inbound',
    method: 'post',
    data
  })
}
export function updateErpWmsInbound(id, data) {
  return request({
    url: '/api/demo/erp_wms_inbound',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsInbound(id) {
  return request({
    url: `/api/demo/erp_wms_inbound/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
