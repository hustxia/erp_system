import request, { toPageData } from '@/utils/request'

// 用料差异接口：erp_wo_material_diff（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoMaterialDiffList(params) {
  return request({
    url: '/api/demo/erp_wo_material_diff/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoMaterialDiff(params) {
  return request({
    url: '/api/demo/erp_wo_material_diff/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoMaterialDiffDetail(id) {
  return request({
    url: `/api/demo/erp_wo_material_diff/${id}`,
    method: 'get'
  })
}
export function createErpWoMaterialDiff(data) {
  return request({
    url: '/api/demo/erp_wo_material_diff',
    method: 'post',
    data
  })
}
export function updateErpWoMaterialDiff(id, data) {
  return request({
    url: '/api/demo/erp_wo_material_diff',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoMaterialDiff(id) {
  return request({
    url: `/api/demo/erp_wo_material_diff/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
