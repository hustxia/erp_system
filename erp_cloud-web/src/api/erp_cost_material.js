import request, { toPageData } from '@/utils/request'

// 材料成本接口：erp_cost_material（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostMaterialList(params) {
  return request({
    url: '/api/demo/erp_cost_material/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostMaterial(params) {
  return request({
    url: '/api/demo/erp_cost_material/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostMaterialDetail(id) {
  return request({
    url: `/api/demo/erp_cost_material/${id}`,
    method: 'get'
  })
}
export function createErpCostMaterial(data) {
  return request({
    url: '/api/demo/erp_cost_material',
    method: 'post',
    data
  })
}
export function updateErpCostMaterial(id, data) {
  return request({
    url: '/api/demo/erp_cost_material',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostMaterial(id) {
  return request({
    url: `/api/demo/erp_cost_material/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
