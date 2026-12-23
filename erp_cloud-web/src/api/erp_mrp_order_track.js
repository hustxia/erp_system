import request, { toPageData } from '@/utils/request'

// 计划订单跟踪接口：erp_mrp_order_track（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpOrderTrackList(params) {
  return request({
    url: '/api/demo/erp_mrp_order_track/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpOrderTrack(params) {
  return request({
    url: '/api/demo/erp_mrp_order_track/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpOrderTrackDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_order_track/${id}`,
    method: 'get'
  })
}
export function createErpMrpOrderTrack(data) {
  return request({
    url: '/api/demo/erp_mrp_order_track',
    method: 'post',
    data
  })
}
export function updateErpMrpOrderTrack(id, data) {
  return request({
    url: '/api/demo/erp_mrp_order_track',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpOrderTrack(id) {
  return request({
    url: `/api/demo/erp_mrp_order_track/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
