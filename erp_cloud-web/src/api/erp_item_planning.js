import request, { toPageData } from '@/utils/request'

// 物料计划属性接口：erp_item_planning（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemPlanningList(params) {
  return request({
    url: '/api/demo/erp_item_planning/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemPlanning(params) {
  return request({
    url: '/api/demo/erp_item_planning/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemPlanningDetail(id) {
  return request({
    url: `/api/demo/erp_item_planning/${id}`,
    method: 'get'
  })
}
export function createErpItemPlanning(data) {
  return request({
    url: '/api/demo/erp_item_planning',
    method: 'post',
    data
  })
}
export function updateErpItemPlanning(id, data) {
  return request({
    url: '/api/demo/erp_item_planning',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemPlanning(id) {
  return request({
    url: `/api/demo/erp_item_planning/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
