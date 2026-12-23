import request, { toPageData } from '@/utils/request'

// RFID标签接口：erp_wms_rfid（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsRfidList(params) {
  return request({
    url: '/api/demo/erp_wms_rfid/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsRfid(params) {
  return request({
    url: '/api/demo/erp_wms_rfid/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsRfidDetail(id) {
  return request({
    url: `/api/demo/erp_wms_rfid/${id}`,
    method: 'get'
  })
}
export function createErpWmsRfid(data) {
  return request({
    url: '/api/demo/erp_wms_rfid',
    method: 'post',
    data
  })
}
export function updateErpWmsRfid(id, data) {
  return request({
    url: '/api/demo/erp_wms_rfid',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsRfid(id) {
  return request({
    url: `/api/demo/erp_wms_rfid/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
