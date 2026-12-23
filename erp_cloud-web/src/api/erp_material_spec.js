import request, { toPageData } from '@/utils/request'

// 物料规格接口：erp_material_spec（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMaterialSpecList(params) {
  return request({
    url: '/api/demo/erp_material_spec/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMaterialSpec(params) {
  return request({
    url: '/api/demo/erp_material_spec/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMaterialSpecDetail(id) {
  return request({
    url: `/api/demo/erp_material_spec/${id}`,
    method: 'get'
  })
}
export function createErpMaterialSpec(data) {
  return request({
    url: '/api/demo/erp_material_spec',
    method: 'post',
    data
  })
}
export function updateErpMaterialSpec(id, data) {
  return request({
    url: '/api/demo/erp_material_spec',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMaterialSpec(id) {
  return request({
    url: `/api/demo/erp_material_spec/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
