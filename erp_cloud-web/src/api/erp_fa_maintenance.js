import request, { toPageData } from '@/utils/request'

// 保养计划接口：erp_fa_maintenance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaMaintenanceList(params) {
  return request({
    url: '/api/demo/erp_fa_maintenance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaMaintenance(params) {
  return request({
    url: '/api/demo/erp_fa_maintenance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaMaintenanceDetail(id) {
  return request({
    url: `/api/demo/erp_fa_maintenance/${id}`,
    method: 'get'
  })
}
export function createErpFaMaintenance(data) {
  return request({
    url: '/api/demo/erp_fa_maintenance',
    method: 'post',
    data
  })
}
export function updateErpFaMaintenance(id, data) {
  return request({
    url: '/api/demo/erp_fa_maintenance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaMaintenance(id) {
  return request({
    url: `/api/demo/erp_fa_maintenance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
