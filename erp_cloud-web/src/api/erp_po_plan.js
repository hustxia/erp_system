import request, { toPageData } from '@/utils/request'

// 采购计划接口：erp_po_plan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoPlanList(params) {
  return request({
    url: '/api/demo/erp_po_plan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoPlan(params) {
  return request({
    url: '/api/demo/erp_po_plan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoPlanDetail(id) {
  return request({
    url: `/api/demo/erp_po_plan/${id}`,
    method: 'get'
  })
}
export function createErpPoPlan(data) {
  return request({
    url: '/api/demo/erp_po_plan',
    method: 'post',
    data
  })
}
export function updateErpPoPlan(id, data) {
  return request({
    url: '/api/demo/erp_po_plan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoPlan(id) {
  return request({
    url: `/api/demo/erp_po_plan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
