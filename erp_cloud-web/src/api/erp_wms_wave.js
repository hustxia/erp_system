import request, { toPageData } from '@/utils/request'

// 波次拣货接口：erp_wms_wave（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsWaveList(params) {
  return request({
    url: '/api/demo/erp_wms_wave/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsWave(params) {
  return request({
    url: '/api/demo/erp_wms_wave/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsWaveDetail(id) {
  return request({
    url: `/api/demo/erp_wms_wave/${id}`,
    method: 'get'
  })
}
export function createErpWmsWave(data) {
  return request({
    url: '/api/demo/erp_wms_wave',
    method: 'post',
    data
  })
}
export function updateErpWmsWave(id, data) {
  return request({
    url: '/api/demo/erp_wms_wave',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsWave(id) {
  return request({
    url: `/api/demo/erp_wms_wave/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
