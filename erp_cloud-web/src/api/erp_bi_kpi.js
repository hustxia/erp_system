import request, { toPageData } from '@/utils/request'

// KPI定义接口：erp_bi_kpi（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiKpiList(params) {
  return request({
    url: '/api/demo/erp_bi_kpi/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiKpiOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_kpi/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiKpi(params) {
  return request({
    url: '/api/demo/erp_bi_kpi/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiKpiDetail(id) {
  return request({
    url: `/api/demo/erp_bi_kpi/${id}`,
    method: 'get'
  })
}
export function createErpBiKpi(data) {
  return request({
    url: '/api/demo/erp_bi_kpi',
    method: 'post',
    data
  })
}
export function updateErpBiKpi(id, data) {
  return request({
    url: '/api/demo/erp_bi_kpi',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiKpi(id) {
  return request({
    url: `/api/demo/erp_bi_kpi/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
