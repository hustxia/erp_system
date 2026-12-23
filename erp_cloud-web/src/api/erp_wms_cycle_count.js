import request, { toPageData } from '@/utils/request'

// 循环盘点接口：erp_wms_cycle_count（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsCycleCountList(params) {
  return request({
    url: '/api/demo/erp_wms_cycle_count/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsCycleCount(params) {
  return request({
    url: '/api/demo/erp_wms_cycle_count/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsCycleCountDetail(id) {
  return request({
    url: `/api/demo/erp_wms_cycle_count/${id}`,
    method: 'get'
  })
}
export function createErpWmsCycleCount(data) {
  return request({
    url: '/api/demo/erp_wms_cycle_count',
    method: 'post',
    data
  })
}
export function updateErpWmsCycleCount(id, data) {
  return request({
    url: '/api/demo/erp_wms_cycle_count',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsCycleCount(id) {
  return request({
    url: `/api/demo/erp_wms_cycle_count/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
