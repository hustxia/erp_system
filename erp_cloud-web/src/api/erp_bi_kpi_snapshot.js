import request, { toPageData } from '@/utils/request'

// KPI快照接口：erp_bi_kpi_snapshot（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiKpiSnapshotList(params) {
  return request({
    url: '/api/demo/erp_bi_kpi_snapshot/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiKpiSnapshotOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_kpi_snapshot/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiKpiSnapshot(params) {
  return request({
    url: '/api/demo/erp_bi_kpi_snapshot/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiKpiSnapshotDetail(id) {
  return request({
    url: `/api/demo/erp_bi_kpi_snapshot/${id}`,
    method: 'get'
  })
}
export function createErpBiKpiSnapshot(data) {
  return request({
    url: '/api/demo/erp_bi_kpi_snapshot',
    method: 'post',
    data
  })
}
export function updateErpBiKpiSnapshot(id, data) {
  return request({
    url: '/api/demo/erp_bi_kpi_snapshot',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiKpiSnapshot(id) {
  return request({
    url: `/api/demo/erp_bi_kpi_snapshot/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
