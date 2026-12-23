import request, { toPageData } from '@/utils/request'

// 组织架构图接口：erp_hr_org_chart（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrOrgChartList(params) {
  return request({
    url: '/api/demo/erp_hr_org_chart/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrOrgChart(params) {
  return request({
    url: '/api/demo/erp_hr_org_chart/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrOrgChartDetail(id) {
  return request({
    url: `/api/demo/erp_hr_org_chart/${id}`,
    method: 'get'
  })
}
export function createErpHrOrgChart(data) {
  return request({
    url: '/api/demo/erp_hr_org_chart',
    method: 'post',
    data
  })
}
export function updateErpHrOrgChart(id, data) {
  return request({
    url: '/api/demo/erp_hr_org_chart',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrOrgChart(id) {
  return request({
    url: `/api/demo/erp_hr_org_chart/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
