import request, { toPageData } from '@/utils/request'

// 仓储设备接口：erp_wms_device（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsDeviceList(params) {
  return request({
    url: '/api/demo/erp_wms_device/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsDevice(params) {
  return request({
    url: '/api/demo/erp_wms_device/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsDeviceDetail(id) {
  return request({
    url: `/api/demo/erp_wms_device/${id}`,
    method: 'get'
  })
}
export function createErpWmsDevice(data) {
  return request({
    url: '/api/demo/erp_wms_device',
    method: 'post',
    data
  })
}
export function updateErpWmsDevice(id, data) {
  return request({
    url: '/api/demo/erp_wms_device',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsDevice(id) {
  return request({
    url: `/api/demo/erp_wms_device/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
