import request, { toPageData } from '@/utils/request'

// 客户导入接口：erp_crm_import（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmImportList(params) {
  return request({
    url: '/api/demo/erp_crm_import/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmImport(params) {
  return request({
    url: '/api/demo/erp_crm_import/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmImportDetail(id) {
  return request({
    url: `/api/demo/erp_crm_import/${id}`,
    method: 'get'
  })
}
export function createErpCrmImport(data) {
  return request({
    url: '/api/demo/erp_crm_import',
    method: 'post',
    data
  })
}
export function updateErpCrmImport(id, data) {
  return request({
    url: '/api/demo/erp_crm_import',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmImport(id) {
  return request({
    url: `/api/demo/erp_crm_import/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
