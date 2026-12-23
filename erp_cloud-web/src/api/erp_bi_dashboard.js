import request, { toPageData } from '@/utils/request'

// 仪表盘接口：erp_bi_dashboard（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiDashboardList(params) {
  return request({
    url: '/api/demo/erp_bi_dashboard/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiDashboardOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_dashboard/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiDashboard(params) {
  return request({
    url: '/api/demo/erp_bi_dashboard/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiDashboardDetail(id) {
  return request({
    url: `/api/demo/erp_bi_dashboard/${id}`,
    method: 'get'
  })
}
export function createErpBiDashboard(data) {
  return request({
    url: '/api/demo/erp_bi_dashboard',
    method: 'post',
    data
  })
}
export function updateErpBiDashboard(id, data) {
  return request({
    url: '/api/demo/erp_bi_dashboard',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiDashboard(id) {
  return request({
    url: `/api/demo/erp_bi_dashboard/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
