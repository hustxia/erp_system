import request, { toPageData } from '@/utils/request'

// 计划导出接口：erp_mrp_export（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpExportList(params) {
  return request({
    url: '/api/demo/erp_mrp_export/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpExport(params) {
  return request({
    url: '/api/demo/erp_mrp_export/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpExportDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_export/${id}`,
    method: 'get'
  })
}
export function createErpMrpExport(data) {
  return request({
    url: '/api/demo/erp_mrp_export',
    method: 'post',
    data
  })
}
export function updateErpMrpExport(id, data) {
  return request({
    url: '/api/demo/erp_mrp_export',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpExport(id) {
  return request({
    url: `/api/demo/erp_mrp_export/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
