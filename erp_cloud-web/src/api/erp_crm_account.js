import request, { toPageData } from '@/utils/request'

// 客户账户接口：erp_crm_account（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmAccountList(params) {
  return request({
    url: '/api/demo/erp_crm_account/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmAccount(params) {
  return request({
    url: '/api/demo/erp_crm_account/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmAccountDetail(id) {
  return request({
    url: `/api/demo/erp_crm_account/${id}`,
    method: 'get'
  })
}
export function createErpCrmAccount(data) {
  return request({
    url: '/api/demo/erp_crm_account',
    method: 'post',
    data
  })
}
export function updateErpCrmAccount(id, data) {
  return request({
    url: '/api/demo/erp_crm_account',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmAccount(id) {
  return request({
    url: `/api/demo/erp_crm_account/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
