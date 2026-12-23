import request, { toPageData } from '@/utils/request'

// 计划明细接口：erp_po_plan_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoPlanItemList(params) {
  return request({
    url: '/api/demo/erp_po_plan_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoPlanItem(params) {
  return request({
    url: '/api/demo/erp_po_plan_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoPlanItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_plan_item/${id}`,
    method: 'get'
  })
}
export function createErpPoPlanItem(data) {
  return request({
    url: '/api/demo/erp_po_plan_item',
    method: 'post',
    data
  })
}
export function updateErpPoPlanItem(id, data) {
  return request({
    url: '/api/demo/erp_po_plan_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoPlanItem(id) {
  return request({
    url: `/api/demo/erp_po_plan_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
