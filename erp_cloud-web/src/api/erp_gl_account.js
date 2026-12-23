import request, { toPageData } from '@/utils/request'

// 会计科目接口：erp_gl_account（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlAccountList(params) {
  return request({
    url: '/api/demo/erp_gl_account/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlAccount(params) {
  return request({
    url: '/api/demo/erp_gl_account/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlAccountDetail(id) {
  return request({
    url: `/api/demo/erp_gl_account/${id}`,
    method: 'get'
  })
}
export function createErpGlAccount(data) {
  return request({
    url: '/api/demo/erp_gl_account',
    method: 'post',
    data
  })
}
export function updateErpGlAccount(id, data) {
  return request({
    url: '/api/demo/erp_gl_account',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlAccount(id) {
  return request({
    url: `/api/demo/erp_gl_account/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
