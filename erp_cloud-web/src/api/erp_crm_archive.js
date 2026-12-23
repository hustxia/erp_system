import request, { toPageData } from '@/utils/request'

// 客户归档接口：erp_crm_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmArchiveList(params) {
  return request({
    url: '/api/demo/erp_crm_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmArchive(params) {
  return request({
    url: '/api/demo/erp_crm_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_crm_archive/${id}`,
    method: 'get'
  })
}
export function createErpCrmArchive(data) {
  return request({
    url: '/api/demo/erp_crm_archive',
    method: 'post',
    data
  })
}
export function updateErpCrmArchive(id, data) {
  return request({
    url: '/api/demo/erp_crm_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmArchive(id) {
  return request({
    url: `/api/demo/erp_crm_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
