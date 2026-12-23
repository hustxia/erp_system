import request, { toPageData } from '@/utils/request'

// 导出记录接口：erp_bi_export（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiExportList(params) {
  return request({
    url: '/api/demo/erp_bi_export/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiExportOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_export/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiExport(params) {
  return request({
    url: '/api/demo/erp_bi_export/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiExportDetail(id) {
  return request({
    url: `/api/demo/erp_bi_export/${id}`,
    method: 'get'
  })
}
export function createErpBiExport(data) {
  return request({
    url: '/api/demo/erp_bi_export',
    method: 'post',
    data
  })
}
export function updateErpBiExport(id, data) {
  return request({
    url: '/api/demo/erp_bi_export',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiExport(id) {
  return request({
    url: `/api/demo/erp_bi_export/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
