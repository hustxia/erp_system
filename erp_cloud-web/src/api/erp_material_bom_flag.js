import request, { toPageData } from '@/utils/request'

// 物料BOM标识接口：erp_material_bom_flag（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMaterialBomFlagList(params) {
  return request({
    url: '/api/demo/erp_material_bom_flag/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMaterialBomFlag(params) {
  return request({
    url: '/api/demo/erp_material_bom_flag/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMaterialBomFlagDetail(id) {
  return request({
    url: `/api/demo/erp_material_bom_flag/${id}`,
    method: 'get'
  })
}
export function createErpMaterialBomFlag(data) {
  return request({
    url: '/api/demo/erp_material_bom_flag',
    method: 'post',
    data
  })
}
export function updateErpMaterialBomFlag(id, data) {
  return request({
    url: '/api/demo/erp_material_bom_flag',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMaterialBomFlag(id) {
  return request({
    url: `/api/demo/erp_material_bom_flag/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
