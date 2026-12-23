import request, { toPageData } from '@/utils/request'

// 生产工单接口：erp_wo_order（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoOrderList(params) {
  return request({
    url: '/api/demo/erp_wo_order/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoOrder(params) {
  return request({
    url: '/api/demo/erp_wo_order/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoOrderDetail(id) {
  return request({
    url: `/api/demo/erp_wo_order/${id}`,
    method: 'get'
  })
}
export function createErpWoOrder(data) {
  return request({
    url: '/api/demo/erp_wo_order',
    method: 'post',
    data
  })
}
export function updateErpWoOrder(id, data) {
  return request({
    url: '/api/demo/erp_wo_order',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoOrder(id) {
  return request({
    url: `/api/demo/erp_wo_order/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
