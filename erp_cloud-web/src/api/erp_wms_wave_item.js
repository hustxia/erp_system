import request, { toPageData } from '@/utils/request'

// 波次明细接口：erp_wms_wave_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsWaveItemList(params) {
  return request({
    url: '/api/demo/erp_wms_wave_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsWaveItem(params) {
  return request({
    url: '/api/demo/erp_wms_wave_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsWaveItemDetail(id) {
  return request({
    url: `/api/demo/erp_wms_wave_item/${id}`,
    method: 'get'
  })
}
export function createErpWmsWaveItem(data) {
  return request({
    url: '/api/demo/erp_wms_wave_item',
    method: 'post',
    data
  })
}
export function updateErpWmsWaveItem(id, data) {
  return request({
    url: '/api/demo/erp_wms_wave_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsWaveItem(id) {
  return request({
    url: `/api/demo/erp_wms_wave_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
