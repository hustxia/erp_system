import request, { toPageData } from '@/utils/request'

// 委外成本接口：erp_cost_outsource（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCostOutsourceList(params) {
  return request({
    url: '/api/demo/erp_cost_outsource/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCostOutsource(params) {
  return request({
    url: '/api/demo/erp_cost_outsource/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCostOutsourceDetail(id) {
  return request({
    url: `/api/demo/erp_cost_outsource/${id}`,
    method: 'get'
  })
}
export function createErpCostOutsource(data) {
  return request({
    url: '/api/demo/erp_cost_outsource',
    method: 'post',
    data
  })
}
export function updateErpCostOutsource(id, data) {
  return request({
    url: '/api/demo/erp_cost_outsource',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCostOutsource(id) {
  return request({
    url: `/api/demo/erp_cost_outsource/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
