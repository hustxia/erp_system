import request, { toPageData } from '@/utils/request'

// 保养计划接口：erp_em_maintenance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmMaintenanceList(params) {
  return request({
    url: '/api/demo/erp_em_maintenance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmMaintenance(params) {
  return request({
    url: '/api/demo/erp_em_maintenance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmMaintenanceDetail(id) {
  return request({
    url: `/api/demo/erp_em_maintenance/${id}`,
    method: 'get'
  })
}
export function createErpEmMaintenance(data) {
  return request({
    url: '/api/demo/erp_em_maintenance',
    method: 'post',
    data
  })
}
export function updateErpEmMaintenance(id, data) {
  return request({
    url: '/api/demo/erp_em_maintenance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmMaintenance(id) {
  return request({
    url: `/api/demo/erp_em_maintenance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
