import request, { toPageData } from '@/utils/request'

// 黑名单接口：erp_crm_blacklist（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmBlacklistList(params) {
  return request({
    url: '/api/demo/erp_crm_blacklist/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmBlacklist(params) {
  return request({
    url: '/api/demo/erp_crm_blacklist/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmBlacklistDetail(id) {
  return request({
    url: `/api/demo/erp_crm_blacklist/${id}`,
    method: 'get'
  })
}
export function createErpCrmBlacklist(data) {
  return request({
    url: '/api/demo/erp_crm_blacklist',
    method: 'post',
    data
  })
}
export function updateErpCrmBlacklist(id, data) {
  return request({
    url: '/api/demo/erp_crm_blacklist',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmBlacklist(id) {
  return request({
    url: `/api/demo/erp_crm_blacklist/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
