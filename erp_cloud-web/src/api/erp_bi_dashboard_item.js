import request, { toPageData } from '@/utils/request'

// 仪表盘组件接口：erp_bi_dashboard_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiDashboardItemList(params) {
  return request({
    url: '/api/demo/erp_bi_dashboard_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiDashboardItemOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_dashboard_item/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiDashboardItem(params) {
  return request({
    url: '/api/demo/erp_bi_dashboard_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiDashboardItemDetail(id) {
  return request({
    url: `/api/demo/erp_bi_dashboard_item/${id}`,
    method: 'get'
  })
}
export function createErpBiDashboardItem(data) {
  return request({
    url: '/api/demo/erp_bi_dashboard_item',
    method: 'post',
    data
  })
}
export function updateErpBiDashboardItem(id, data) {
  return request({
    url: '/api/demo/erp_bi_dashboard_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiDashboardItem(id) {
  return request({
    url: `/api/demo/erp_bi_dashboard_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
