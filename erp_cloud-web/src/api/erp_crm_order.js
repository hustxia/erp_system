import request, { toPageData } from '@/utils/request'

// 客户订单接口：erp_crm_order（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmOrderList(params) {
  return request({
    url: '/api/demo/erp_crm_order/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmOrder(params) {
  return request({
    url: '/api/demo/erp_crm_order/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmOrderDetail(id) {
  return request({
    url: `/api/demo/erp_crm_order/${id}`,
    method: 'get'
  })
}
export function createErpCrmOrder(data) {
  return request({
    url: '/api/demo/erp_crm_order',
    method: 'post',
    data
  })
}
export function updateErpCrmOrder(id, data) {
  return request({
    url: '/api/demo/erp_crm_order',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmOrder(id) {
  return request({
    url: `/api/demo/erp_crm_order/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
