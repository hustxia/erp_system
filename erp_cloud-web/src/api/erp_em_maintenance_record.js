import request, { toPageData } from '@/utils/request'

// 保养记录接口：erp_em_maintenance_record（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmMaintenanceRecordList(params) {
  return request({
    url: '/api/demo/erp_em_maintenance_record/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmMaintenanceRecord(params) {
  return request({
    url: '/api/demo/erp_em_maintenance_record/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmMaintenanceRecordDetail(id) {
  return request({
    url: `/api/demo/erp_em_maintenance_record/${id}`,
    method: 'get'
  })
}
export function createErpEmMaintenanceRecord(data) {
  return request({
    url: '/api/demo/erp_em_maintenance_record',
    method: 'post',
    data
  })
}
export function updateErpEmMaintenanceRecord(id, data) {
  return request({
    url: '/api/demo/erp_em_maintenance_record',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmMaintenanceRecord(id) {
  return request({
    url: `/api/demo/erp_em_maintenance_record/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
