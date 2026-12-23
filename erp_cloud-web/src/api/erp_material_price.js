import request, { toPageData } from '@/utils/request'

// 物料标准价接口：erp_material_price（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMaterialPriceList(params) {
  return request({
    url: '/api/demo/erp_material_price/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMaterialPrice(params) {
  return request({
    url: '/api/demo/erp_material_price/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMaterialPriceDetail(id) {
  return request({
    url: `/api/demo/erp_material_price/${id}`,
    method: 'get'
  })
}
export function createErpMaterialPrice(data) {
  return request({
    url: '/api/demo/erp_material_price',
    method: 'post',
    data
  })
}
export function updateErpMaterialPrice(id, data) {
  return request({
    url: '/api/demo/erp_material_price',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMaterialPrice(id) {
  return request({
    url: `/api/demo/erp_material_price/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
