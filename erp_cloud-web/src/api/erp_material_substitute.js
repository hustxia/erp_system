import request, { toPageData } from '@/utils/request'

// 替代物料接口：erp_material_substitute（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMaterialSubstituteList(params) {
  return request({
    url: '/api/demo/erp_material_substitute/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMaterialSubstitute(params) {
  return request({
    url: '/api/demo/erp_material_substitute/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMaterialSubstituteDetail(id) {
  return request({
    url: `/api/demo/erp_material_substitute/${id}`,
    method: 'get'
  })
}
export function createErpMaterialSubstitute(data) {
  return request({
    url: '/api/demo/erp_material_substitute',
    method: 'post',
    data
  })
}
export function updateErpMaterialSubstitute(id, data) {
  return request({
    url: '/api/demo/erp_material_substitute',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMaterialSubstitute(id) {
  return request({
    url: `/api/demo/erp_material_substitute/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
