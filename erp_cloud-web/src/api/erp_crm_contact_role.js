import request, { toPageData } from '@/utils/request'

// 联系人角色接口：erp_crm_contact_role（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmContactRoleList(params) {
  return request({
    url: '/api/demo/erp_crm_contact_role/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmContactRole(params) {
  return request({
    url: '/api/demo/erp_crm_contact_role/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmContactRoleDetail(id) {
  return request({
    url: `/api/demo/erp_crm_contact_role/${id}`,
    method: 'get'
  })
}
export function createErpCrmContactRole(data) {
  return request({
    url: '/api/demo/erp_crm_contact_role',
    method: 'post',
    data
  })
}
export function updateErpCrmContactRole(id, data) {
  return request({
    url: '/api/demo/erp_crm_contact_role',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmContactRole(id) {
  return request({
    url: `/api/demo/erp_crm_contact_role/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
