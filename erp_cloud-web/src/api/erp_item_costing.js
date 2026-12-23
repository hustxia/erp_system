import request, { toPageData } from '@/utils/request'

// 物料成本属性接口：erp_item_costing（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemCostingList(params) {
  return request({
    url: '/api/demo/erp_item_costing/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemCosting(params) {
  return request({
    url: '/api/demo/erp_item_costing/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemCostingDetail(id) {
  return request({
    url: `/api/demo/erp_item_costing/${id}`,
    method: 'get'
  })
}
export function createErpItemCosting(data) {
  return request({
    url: '/api/demo/erp_item_costing',
    method: 'post',
    data
  })
}
export function updateErpItemCosting(id, data) {
  return request({
    url: '/api/demo/erp_item_costing',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemCosting(id) {
  return request({
    url: `/api/demo/erp_item_costing/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
