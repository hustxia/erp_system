import request, { toPageData } from '@/utils/request'

// 轨迹事件接口：erp_wms_track_event（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsTrackEventList(params) {
  return request({
    url: '/api/demo/erp_wms_track_event/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsTrackEvent(params) {
  return request({
    url: '/api/demo/erp_wms_track_event/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsTrackEventDetail(id) {
  return request({
    url: `/api/demo/erp_wms_track_event/${id}`,
    method: 'get'
  })
}
export function createErpWmsTrackEvent(data) {
  return request({
    url: '/api/demo/erp_wms_track_event',
    method: 'post',
    data
  })
}
export function updateErpWmsTrackEvent(id, data) {
  return request({
    url: '/api/demo/erp_wms_track_event',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsTrackEvent(id) {
  return request({
    url: `/api/demo/erp_wms_track_event/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
