import request, { toPageData } from '@/utils/request'

// 公司授权接口：erp_company_auth（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCompanyAuthList(params) {
  return request({
    url: '/api/demo/erp_company_auth/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCompanyAuth(params) {
  return request({
    url: '/api/demo/erp_company_auth/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCompanyAuthDetail(id) {
  return request({
    url: `/api/demo/erp_company_auth/${id}`,
    method: 'get'
  })
}
export function createErpCompanyAuth(data) {
  return request({
    url: '/api/demo/erp_company_auth',
    method: 'post',
    data
  })
}
export function updateErpCompanyAuth(id, data) {
  return request({
    url: '/api/demo/erp_company_auth',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCompanyAuth(id) {
  return request({
    url: `/api/demo/erp_company_auth/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
