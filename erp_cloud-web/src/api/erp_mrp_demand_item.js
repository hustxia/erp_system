import request, { toPageData } from '@/utils/request'

// 需求明细接口：erp_mrp_demand_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpDemandItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_demand_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpDemandItem(params) {
  return request({
    url: '/api/demo/erp_mrp_demand_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpDemandItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_demand_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpDemandItem(data) {
  return request({
    url: '/api/demo/erp_mrp_demand_item',
    method: 'post',
    data
  })
}
export function updateErpMrpDemandItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_demand_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpDemandItem(id) {
  return request({
    url: `/api/demo/erp_mrp_demand_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
