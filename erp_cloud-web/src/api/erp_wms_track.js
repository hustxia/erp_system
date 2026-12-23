import request, { toPageData } from '@/utils/request'

// 物流轨迹接口：erp_wms_track（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsTrackList(params) {
  return request({
    url: '/api/demo/erp_wms_track/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsTrack(params) {
  return request({
    url: '/api/demo/erp_wms_track/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsTrackDetail(id) {
  return request({
    url: `/api/demo/erp_wms_track/${id}`,
    method: 'get'
  })
}
export function createErpWmsTrack(data) {
  return request({
    url: '/api/demo/erp_wms_track',
    method: 'post',
    data
  })
}
export function updateErpWmsTrack(id, data) {
  return request({
    url: '/api/demo/erp_wms_track',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsTrack(id) {
  return request({
    url: `/api/demo/erp_wms_track/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
