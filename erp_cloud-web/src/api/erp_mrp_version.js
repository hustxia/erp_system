import request, { toPageData } from '@/utils/request'

// 计划版本接口：erp_mrp_version（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpVersionList(params) {
  return request({
    url: '/api/demo/erp_mrp_version/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpVersion(params) {
  return request({
    url: '/api/demo/erp_mrp_version/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpVersionDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_version/${id}`,
    method: 'get'
  })
}
export function createErpMrpVersion(data) {
  return request({
    url: '/api/demo/erp_mrp_version',
    method: 'post',
    data
  })
}
export function updateErpMrpVersion(id, data) {
  return request({
    url: '/api/demo/erp_mrp_version',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpVersion(id) {
  return request({
    url: `/api/demo/erp_mrp_version/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
