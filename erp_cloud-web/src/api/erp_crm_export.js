import request, { toPageData } from '@/utils/request'

// 客户导出接口：erp_crm_export（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmExportList(params) {
  return request({
    url: '/api/demo/erp_crm_export/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmExport(params) {
  return request({
    url: '/api/demo/erp_crm_export/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmExportDetail(id) {
  return request({
    url: `/api/demo/erp_crm_export/${id}`,
    method: 'get'
  })
}
export function createErpCrmExport(data) {
  return request({
    url: '/api/demo/erp_crm_export',
    method: 'post',
    data
  })
}
export function updateErpCrmExport(id, data) {
  return request({
    url: '/api/demo/erp_crm_export',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmExport(id) {
  return request({
    url: `/api/demo/erp_crm_export/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
