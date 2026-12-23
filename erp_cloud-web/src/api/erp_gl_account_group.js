import request, { toPageData } from '@/utils/request'

// 科目组接口：erp_gl_account_group（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlAccountGroupList(params) {
  return request({
    url: '/api/demo/erp_gl_account_group/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlAccountGroup(params) {
  return request({
    url: '/api/demo/erp_gl_account_group/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlAccountGroupDetail(id) {
  return request({
    url: `/api/demo/erp_gl_account_group/${id}`,
    method: 'get'
  })
}
export function createErpGlAccountGroup(data) {
  return request({
    url: '/api/demo/erp_gl_account_group',
    method: 'post',
    data
  })
}
export function updateErpGlAccountGroup(id, data) {
  return request({
    url: '/api/demo/erp_gl_account_group',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlAccountGroup(id) {
  return request({
    url: `/api/demo/erp_gl_account_group/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
