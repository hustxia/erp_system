import request, { toPageData } from '@/utils/request'

// 续约管理接口：erp_crm_renewal（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmRenewalList(params) {
  return request({
    url: '/api/demo/erp_crm_renewal/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmRenewal(params) {
  return request({
    url: '/api/demo/erp_crm_renewal/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmRenewalDetail(id) {
  return request({
    url: `/api/demo/erp_crm_renewal/${id}`,
    method: 'get'
  })
}
export function createErpCrmRenewal(data) {
  return request({
    url: '/api/demo/erp_crm_renewal',
    method: 'post',
    data
  })
}
export function updateErpCrmRenewal(id, data) {
  return request({
    url: '/api/demo/erp_crm_renewal',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmRenewal(id) {
  return request({
    url: `/api/demo/erp_crm_renewal/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
