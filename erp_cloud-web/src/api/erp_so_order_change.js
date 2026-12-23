import request, { toPageData } from '@/utils/request'

// 订单变更接口：erp_so_order_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoOrderChangeList(params) {
  return request({
    url: '/api/demo/erp_so_order_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoOrderChange(params) {
  return request({
    url: '/api/demo/erp_so_order_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoOrderChangeDetail(id) {
  return request({
    url: `/api/demo/erp_so_order_change/${id}`,
    method: 'get'
  })
}
export function createErpSoOrderChange(data) {
  return request({
    url: '/api/demo/erp_so_order_change',
    method: 'post',
    data
  })
}
export function updateErpSoOrderChange(id, data) {
  return request({
    url: '/api/demo/erp_so_order_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoOrderChange(id) {
  return request({
    url: `/api/demo/erp_so_order_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
