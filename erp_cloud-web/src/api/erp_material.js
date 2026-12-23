import request, { toPageData } from '@/utils/request'

// 物料档案接口：erp_material（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMaterialList(params) {
  return request({
    url: '/api/demo/erp_material/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMaterial(params) {
  return request({
    url: '/api/demo/erp_material/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMaterialDetail(id) {
  return request({
    url: `/api/demo/erp_material/${id}`,
    method: 'get'
  })
}
export function createErpMaterial(data) {
  return request({
    url: '/api/demo/erp_material',
    method: 'post',
    data
  })
}
export function updateErpMaterial(id, data) {
  return request({
    url: '/api/demo/erp_material',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMaterial(id) {
  return request({
    url: `/api/demo/erp_material/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
