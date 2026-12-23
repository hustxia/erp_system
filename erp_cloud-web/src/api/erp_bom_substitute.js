import request, { toPageData } from '@/utils/request'

// BOM替代料接口：erp_bom_substitute（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomSubstituteList(params) {
  return request({
    url: '/api/demo/erp_bom_substitute/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomSubstitute(params) {
  return request({
    url: '/api/demo/erp_bom_substitute/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomSubstituteDetail(id) {
  return request({
    url: `/api/demo/erp_bom_substitute/${id}`,
    method: 'get'
  })
}
export function createErpBomSubstitute(data) {
  return request({
    url: '/api/demo/erp_bom_substitute',
    method: 'post',
    data
  })
}
export function updateErpBomSubstitute(id, data) {
  return request({
    url: '/api/demo/erp_bom_substitute',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomSubstitute(id) {
  return request({
    url: `/api/demo/erp_bom_substitute/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
