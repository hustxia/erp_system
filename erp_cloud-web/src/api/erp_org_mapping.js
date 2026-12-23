import request, { toPageData } from '@/utils/request'

// 组织映射接口：erp_org_mapping（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOrgMappingList(params) {
  return request({
    url: '/api/demo/erp_org_mapping/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOrgMapping(params) {
  return request({
    url: '/api/demo/erp_org_mapping/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOrgMappingDetail(id) {
  return request({
    url: `/api/demo/erp_org_mapping/${id}`,
    method: 'get'
  })
}
export function createErpOrgMapping(data) {
  return request({
    url: '/api/demo/erp_org_mapping',
    method: 'post',
    data
  })
}
export function updateErpOrgMapping(id, data) {
  return request({
    url: '/api/demo/erp_org_mapping',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOrgMapping(id) {
  return request({
    url: `/api/demo/erp_org_mapping/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
