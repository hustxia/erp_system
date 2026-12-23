import request, { toPageData } from '@/utils/request'

// 组织架构接口：erp_org（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOrgList(params) {
  return request({
    url: '/api/demo/erp_org/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOrg(params) {
  return request({
    url: '/api/demo/erp_org/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOrgDetail(id) {
  return request({
    url: `/api/demo/erp_org/${id}`,
    method: 'get'
  })
}
export function createErpOrg(data) {
  return request({
    url: '/api/demo/erp_org',
    method: 'post',
    data
  })
}
export function updateErpOrg(id, data) {
  return request({
    url: '/api/demo/erp_org',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOrg(id) {
  return request({
    url: `/api/demo/erp_org/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
