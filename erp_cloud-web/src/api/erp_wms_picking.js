import request, { toPageData } from '@/utils/request'

// 拣货单接口：erp_wms_picking（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsPickingList(params) {
  return request({
    url: '/api/demo/erp_wms_picking/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsPicking(params) {
  return request({
    url: '/api/demo/erp_wms_picking/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsPickingDetail(id) {
  return request({
    url: `/api/demo/erp_wms_picking/${id}`,
    method: 'get'
  })
}
export function createErpWmsPicking(data) {
  return request({
    url: '/api/demo/erp_wms_picking',
    method: 'post',
    data
  })
}
export function updateErpWmsPicking(id, data) {
  return request({
    url: '/api/demo/erp_wms_picking',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsPicking(id) {
  return request({
    url: `/api/demo/erp_wms_picking/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
