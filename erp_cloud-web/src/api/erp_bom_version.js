import request, { toPageData } from '@/utils/request'

// BOM版本接口：erp_bom_version（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomVersionList(params) {
  return request({
    url: '/api/demo/erp_bom_version/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomVersion(params) {
  return request({
    url: '/api/demo/erp_bom_version/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomVersionDetail(id) {
  return request({
    url: `/api/demo/erp_bom_version/${id}`,
    method: 'get'
  })
}
export function createErpBomVersion(data) {
  return request({
    url: '/api/demo/erp_bom_version',
    method: 'post',
    data
  })
}
export function updateErpBomVersion(id, data) {
  return request({
    url: '/api/demo/erp_bom_version',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomVersion(id) {
  return request({
    url: `/api/demo/erp_bom_version/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
