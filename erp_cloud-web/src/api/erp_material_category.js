import request, { toPageData } from '@/utils/request'

// 物料分类接口：erp_material_category（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMaterialCategoryList(params) {
  return request({
    url: '/api/demo/erp_material_category/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMaterialCategory(params) {
  return request({
    url: '/api/demo/erp_material_category/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMaterialCategoryDetail(id) {
  return request({
    url: `/api/demo/erp_material_category/${id}`,
    method: 'get'
  })
}
export function createErpMaterialCategory(data) {
  return request({
    url: '/api/demo/erp_material_category',
    method: 'post',
    data
  })
}
export function updateErpMaterialCategory(id, data) {
  return request({
    url: '/api/demo/erp_material_category',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMaterialCategory(id) {
  return request({
    url: `/api/demo/erp_material_category/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
