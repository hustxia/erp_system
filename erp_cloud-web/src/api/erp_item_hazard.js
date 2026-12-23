import request, { toPageData } from '@/utils/request'

// 危险品属性接口：erp_item_hazard（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemHazardList(params) {
  return request({
    url: '/api/demo/erp_item_hazard/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemHazard(params) {
  return request({
    url: '/api/demo/erp_item_hazard/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemHazardDetail(id) {
  return request({
    url: `/api/demo/erp_item_hazard/${id}`,
    method: 'get'
  })
}
export function createErpItemHazard(data) {
  return request({
    url: '/api/demo/erp_item_hazard',
    method: 'post',
    data
  })
}
export function updateErpItemHazard(id, data) {
  return request({
    url: '/api/demo/erp_item_hazard',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemHazard(id) {
  return request({
    url: `/api/demo/erp_item_hazard/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
