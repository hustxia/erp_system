import request, { toPageData } from '@/utils/request'

// 保养明细接口：erp_em_maintenance_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmMaintenanceItemList(params) {
  return request({
    url: '/api/demo/erp_em_maintenance_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmMaintenanceItem(params) {
  return request({
    url: '/api/demo/erp_em_maintenance_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmMaintenanceItemDetail(id) {
  return request({
    url: `/api/demo/erp_em_maintenance_item/${id}`,
    method: 'get'
  })
}
export function createErpEmMaintenanceItem(data) {
  return request({
    url: '/api/demo/erp_em_maintenance_item',
    method: 'post',
    data
  })
}
export function updateErpEmMaintenanceItem(id, data) {
  return request({
    url: '/api/demo/erp_em_maintenance_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmMaintenanceItem(id) {
  return request({
    url: `/api/demo/erp_em_maintenance_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
