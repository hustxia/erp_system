import request, { toPageData } from '@/utils/request'

// 工时明细接口：erp_wo_labor_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoLaborItemList(params) {
  return request({
    url: '/api/demo/erp_wo_labor_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoLaborItem(params) {
  return request({
    url: '/api/demo/erp_wo_labor_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoLaborItemDetail(id) {
  return request({
    url: `/api/demo/erp_wo_labor_item/${id}`,
    method: 'get'
  })
}
export function createErpWoLaborItem(data) {
  return request({
    url: '/api/demo/erp_wo_labor_item',
    method: 'post',
    data
  })
}
export function updateErpWoLaborItem(id, data) {
  return request({
    url: '/api/demo/erp_wo_labor_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoLaborItem(id) {
  return request({
    url: `/api/demo/erp_wo_labor_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
